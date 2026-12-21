module "karpenter" {
  source  = "terraform-aws-modules/eks/aws//modules/karpenter"
  version = "21.25.0"

  namespace    = "karpenter"
  cluster_name = var.cluster_name

  create_instance_profile = true

  enable_inline_policy = true

  tags = merge(local.all_security_tags, { "calico_dependency" = local._wait_for_calico })

  node_iam_role_additional_policies = {
    AmazonSSMManagedInstanceCore = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
    ECRPublicReadOnly            = "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicReadOnly"
  }
}

resource "null_resource" "karpenter" {
  depends_on = [
    module.eks,
    module.karpenter,
    # Keep the baseline nodes available while the Karpenter destroy hook runs.
    module.self_managed_node_group,
  ]

  triggers = {
    chart_version      = var.karpenter_chart_version
    service_account    = module.karpenter.service_account
    cluster_name       = module.eks.cluster_name
    cluster_endpoint   = module.eks.cluster_endpoint
    interruption_queue = module.karpenter.queue_name
    kube_context       = "${var.cluster_name}-${var.aws_profile}-${var.aws_region}"
  }

  # --- CREATE / UPDATE ---
  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]
    environment = {
      KARPENTER_CHART_VERSION = self.triggers.chart_version
    }
    command = <<EOF
set -euxo pipefail

echo "PATH=$PATH"
command -v helm || { echo "helm not found"; exit 1; }
command -v kubectl || { echo "kubectl not found"; exit 1; }

# Ensure namespace exists
kubectl --context ${self.triggers.kube_context}  apply -f - <<EOF2
apiVersion: v1
kind: Namespace
metadata:
  name: karpenter
EOF2

helm --kube-context ${self.triggers.kube_context} upgrade \
  --install karpenter oci://public.ecr.aws/karpenter/karpenter \
  --namespace karpenter \
  --version "$KARPENTER_CHART_VERSION" \
  --set serviceAccount.name=${self.triggers.service_account} \
  --set dnsPolicy=Default \
  --set settings.clusterName=${self.triggers.cluster_name} \
  --set settings.clusterEndpoint=${self.triggers.cluster_endpoint} \
  --set settings.interruptionQueue=${self.triggers.interruption_queue} \
  --set 'tolerations[0].key'=CriticalAddonsOnly \
  --set 'tolerations[0].operator'=Exists \
  --set 'tolerations[1].key'=karpenter.sh/controller \
  --set 'tolerations[1].operator'=Exists \
  --set 'tolerations[1].effect'=NoSchedule \
  --set webhook.enabled=false
EOF
  }

  # --- DESTROY ---
  provisioner "local-exec" {
    when        = destroy
    interpreter = ["/bin/bash", "-c"]
    command     = <<EOF
set -euxo pipefail

echo "PATH=$PATH"
command -v helm || { echo "helm not found"; exit 1; }
command -v kubectl || { echo "kubectl not found"; exit 1; }

kube_context='${self.triggers.kube_context}'
expected_cluster_name='${self.triggers.cluster_name}'
expected_cluster_endpoint='${self.triggers.cluster_endpoint}'
actual_cluster_endpoint=$(kubectl config view \
  --raw \
  --minify \
  --context "$kube_context" \
  -o jsonpath='{.clusters[0].cluster.server}')

if [[ "$actual_cluster_endpoint" != "$expected_cluster_endpoint" ]]; then
  echo "Refusing Karpenter cleanup: context '$kube_context' does not resolve to expected cluster '$expected_cluster_name'." >&2
  echo "Expected endpoint: $expected_cluster_endpoint" >&2
  echo "Actual endpoint:   $actual_cluster_endpoint" >&2
  exit 1
fi

echo "Verified kube context '$kube_context' targets cluster '$expected_cluster_name'."
echo "Deleting Karpenter NodePools and waiting for their NodeClaims to terminate..."
kubectl --context "$kube_context" delete nodepools.karpenter.sh --all \
  --cascade=foreground \
  --wait=true \
  --timeout=30m

# Delete any orphaned NodeClaims that do not have a NodePool owner reference.
# Waiting for their finalizers keeps the controller alive until the backing EC2
# instances have terminated.
kubectl --context "$kube_context" delete nodeclaims.karpenter.sh --all \
  --cascade=foreground \
  --wait=true \
  --timeout=30m

remaining_nodeclaims=$(kubectl --context "$kube_context" get nodeclaims.karpenter.sh -o name)
if [[ -n "$remaining_nodeclaims" ]]; then
  echo "Karpenter NodeClaims still exist after cleanup:" >&2
  echo "$remaining_nodeclaims" >&2
  exit 1
fi

echo "Deleting Karpenter EC2NodeClasses..."
kubectl --context "$kube_context" delete ec2nodeclasses.karpenter.k8s.aws --all \
  --cascade=foreground \
  --wait=true \
  --timeout=15m

remaining_nodeclasses=$(kubectl --context "$kube_context" get ec2nodeclasses.karpenter.k8s.aws -o name)
if [[ -n "$remaining_nodeclasses" ]]; then
  echo "Karpenter EC2NodeClasses still exist after cleanup:" >&2
  echo "$remaining_nodeclasses" >&2
  exit 1
fi

echo "Karpenter nodes and node classes are gone; uninstalling the controller..."
if helm --kube-context "$kube_context" status karpenter -n karpenter >/dev/null 2>&1; then
  helm --kube-context "$kube_context" uninstall karpenter -n karpenter
else
  echo "Karpenter Helm release is already absent."
fi

kubectl --context "$kube_context" delete namespace karpenter \
  --ignore-not-found=true \
  --wait=true \
  --timeout=10m
EOF
  }
}

locals {
  ec2_node_class_manifest = templatefile("${path.module}/templates/ec2_node_class.yaml.tpl", {
    ami_id                    = data.aws_ami.eks_default.image_id
    role_arn                  = module.karpenter.node_iam_role_arn
    subnet_ids                = var.subnet_ids
    primary_security_group_id = module.eks.cluster_primary_security_group_id
    security_group_id         = module.eks.cluster_security_group_id
    tags                      = local.all_security_tags
    disk_size                 = var.cluster_volume.size
    disk_type                 = var.cluster_volume.type
    disk_iops                 = var.cluster_volume.iops
    disk_throughput           = var.cluster_volume.throughput
    cluster_name              = var.cluster_name
  })

  node_pool_manifest = templatefile("${path.module}/templates/node_pool.yaml.tpl", {
    instance_families    = var.karpenter_node_pool.instance_families
    architectures        = var.karpenter_node_pool.architectures
    operating_systems    = var.karpenter_node_pool.operating_systems
    capacity_types       = var.karpenter_node_pool.capacity_types
    cpu_limit            = var.karpenter_node_pool.cpu_limit
    consolidation_policy = var.karpenter_node_pool.consolidation_policy
    consolidate_after    = var.karpenter_node_pool.consolidate_after
  })
}

resource "null_resource" "apply_ec2_node_class" {
  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]
    # AMI updates are mutable. Deleting the class can block on the termination
    # finalizer while existing NodeClaims still reference it.
    command = <<EOF
set -euo pipefail
kubectl --context "${var.cluster_name}-${var.aws_profile}-${var.aws_region}" --request-timeout=60s apply -f - <<'MANIFEST'
${local.ec2_node_class_manifest}
MANIFEST
EOF
  }

  triggers = {
    ami_id                    = data.aws_ami.eks_default.image_id
    role_arn                  = module.karpenter.node_iam_role_arn
    primary_security_group_id = module.eks.cluster_primary_security_group_id
    security_group_id         = module.eks.cluster_security_group_id
    template_file_hash        = filesha256("${path.module}/templates/ec2_node_class.yaml.tpl")
  }

  depends_on = [
    null_resource.karpenter,
  ]
}

resource "null_resource" "apply_node_pool" {
  provisioner "local-exec" {
    command = <<EOF
echo "${local.node_pool_manifest}" | kubectl --context ${var.cluster_name}-${var.aws_profile}-${var.aws_region} apply -f -
EOF
  }

  triggers = {
    manifest_hash = sha256(local.node_pool_manifest)
  }

  depends_on = [
    null_resource.apply_ec2_node_class
  ]
}
