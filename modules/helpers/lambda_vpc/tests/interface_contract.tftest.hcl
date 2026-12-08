run "lambda_vpc_interface_contract" {
  command = plan

  module {
    source = "../../../tests/tofu/module_interface_contract"
  }

  variables {
    module_path              = "."
    expected_input_variables = ["config", "name", "tags"]
    expected_output_values   = ["configuration"]
    expected_interface_literals = [
      "vpc_id             = string",
      "subnet_ids         = set(string)",
      "security_group_ids = optional(list(string))",
    ]
  }

  assert {
    condition = (
      length(output.missing_input_variables) == 0
      && length(output.unexpected_input_variables) == 0
      && length(output.missing_output_values) == 0
      && length(output.unexpected_output_values) == 0
      && length(output.missing_interface_literals) == 0
    )
    error_message = "The module interface must expose the expected VPC inputs and attachment configuration."
  }
}
