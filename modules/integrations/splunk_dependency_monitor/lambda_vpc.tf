variable "lambda_vpc_config" {
  description = "Optional VPC attachment for the Lambda functions. Subnets and security groups must belong to the specified VPC. When no security groups are supplied, a security group with IPv4 HTTPS egress is created."
  type = object({
    vpc_id             = string
    subnet_ids         = set(string)
    security_group_ids = optional(list(string))
  })
  default = null
}

module "lambda_vpc" {
  count  = var.lambda_vpc_config == null ? 0 : 1
  source = "../../helpers/lambda_vpc"

  config = var.lambda_vpc_config
  name   = local.dependency_monitor_function_name
  tags   = local.all_security_tags
}

locals {
  lambda_vpc = one(module.lambda_vpc[*].configuration)
}
