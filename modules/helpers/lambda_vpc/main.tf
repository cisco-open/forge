variable "config" {
  description = "VPC, private subnets, and optional existing security groups for Lambda."
  type = object({
    vpc_id             = string
    subnet_ids         = set(string)
    security_group_ids = optional(list(string))
  })
  nullable = false

  validation {
    condition     = can(regex("^vpc-([0-9a-f]{8}|[0-9a-f]{17})$", var.config.vpc_id))
    error_message = "Lambda VPC configuration requires a concrete VPC ID."
  }

  validation {
    condition     = length(var.config.subnet_ids) >= 1 && length(var.config.subnet_ids) <= 16
    error_message = "Lambda VPC configuration requires between one and sixteen subnets."
  }

  validation {
    condition     = var.config.security_group_ids == null ? true : length(var.config.security_group_ids) >= 1 && length(var.config.security_group_ids) <= 5
    error_message = "Supply between one and five security groups, or omit security_group_ids to create one."
  }
}

variable "name" {
  description = "Name prefix for the generated Lambda security group."
  type        = string
}

variable "tags" {
  description = "Tags for the generated Lambda security group."
  type        = map(string)
}

data "aws_subnets" "configured" {
  filter {
    name   = "vpc-id"
    values = [var.config.vpc_id]
  }

  filter {
    name   = "subnet-id"
    values = var.config.subnet_ids
  }

  lifecycle {
    postcondition {
      condition     = toset(self.ids) == var.config.subnet_ids
      error_message = "All configured Lambda subnets must belong to vpc_id."
    }
  }
}

data "aws_security_groups" "configured" {
  count = var.config.security_group_ids == null ? 0 : 1

  filter {
    name   = "vpc-id"
    values = [var.config.vpc_id]
  }

  filter {
    name   = "group-id"
    values = var.config.security_group_ids
  }

  lifecycle {
    postcondition {
      condition     = toset(self.ids) == toset(var.config.security_group_ids)
      error_message = "All configured Lambda security groups must belong to vpc_id."
    }
  }
}

resource "aws_security_group" "lambda" {
  #checkov:skip=CKV2_AWS_5:The group is passed through the module output to Lambda VPC configurations.
  count       = var.config.security_group_ids == null ? 1 : 0
  name_prefix = "${var.name}-lambda-egress-"
  description = "Outbound HTTPS for Lambda functions"
  vpc_id      = var.config.vpc_id
  tags        = var.tags

  egress {
    description = "HTTPS to external APIs"
    protocol    = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    create_before_destroy = true
  }

  timeouts {
    # Lambda can take up to 20 minutes to release Hyperplane network interfaces.
    delete = "30m"
  }

  depends_on = [data.aws_subnets.configured]
}

output "configuration" {
  description = "Subnet and security group IDs for the Lambda functions."
  value = {
    subnet_ids         = var.config.subnet_ids
    security_group_ids = var.config.security_group_ids == null ? aws_security_group.lambda[*].id : var.config.security_group_ids
  }

  depends_on = [data.aws_subnets.configured, data.aws_security_groups.configured]
}
