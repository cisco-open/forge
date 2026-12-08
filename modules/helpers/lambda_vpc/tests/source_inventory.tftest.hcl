run "lambda_vpc_source_inventory" {
  command = plan

  module {
    source = "../../../tests/tofu/module_contract"
  }

  variables {
    module_path = "."
    expected_literals = [
      "data \"aws_subnets\" \"configured\"",
      "data \"aws_security_groups\" \"configured\"",
      "resource \"aws_security_group\" \"lambda\"",
      "create_before_destroy = true",
      "source  = \"hashicorp/aws\"",
    ]
  }

  assert {
    condition     = length(output.missing_expected_literals) == 0
    error_message = "Module contract is missing expected literals: ${join(", ", output.missing_expected_literals)}"
  }
}
