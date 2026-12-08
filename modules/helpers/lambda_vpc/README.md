<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.11 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.75.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_security_group.lambda](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_config"></a> [config](#input\_config) | VPC, private subnets, and optional existing security groups for Lambda. | <pre>object({<br/>    vpc_id             = string<br/>    subnet_ids         = set(string)<br/>    security_group_ids = optional(list(string))<br/>  })</pre> | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name prefix for the generated Lambda security group. | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags for the generated Lambda security group. | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_configuration"></a> [configuration](#output\_configuration) | Subnet and security group IDs for the Lambda functions. |
<!-- END_TF_DOCS -->
