# Lambda VPC configuration

The helper validates the supplied subnet and security group IDs against the
configured VPC. It can create an outbound HTTPS security group when callers
omit the security group IDs.

The Lambda modules include `eni_policy.json` in their execution roles so the
Lambda service retains permission to clean up network interfaces after
detachment. Calls from the function execution environment are excluded by the
`lambda:SourceFunctionArn` condition.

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
| [aws_security_groups.configured](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/security_groups) | data source |
| [aws_subnets.configured](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/subnets) | data source |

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
