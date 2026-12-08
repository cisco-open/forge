variable "config" {
  description = "VPC, private subnets, and optional existing security groups for Lambda."
  type = object({
    vpc_id             = string
    subnet_ids         = set(string)
    security_group_ids = optional(set(string))
  })
  nullable = false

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
}

output "configuration" {
  description = "Subnet and security group IDs for the Lambda functions."
  value = {
    subnet_ids         = var.config.subnet_ids
    security_group_ids = var.config.security_group_ids == null ? toset(aws_security_group.lambda[*].id) : var.config.security_group_ids
  }
}
