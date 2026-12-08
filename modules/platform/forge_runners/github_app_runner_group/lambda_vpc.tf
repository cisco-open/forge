variable "lambda_vpc_config" {
  description = "Optional subnet and security group IDs for the Lambda VPC attachment."
  type = object({
    subnet_ids         = set(string)
    security_group_ids = list(string)
  })
  default = null
}
