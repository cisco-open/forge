mock_provider "aws" {
  mock_data "aws_subnets" {
    defaults = {
      ids = ["subnet-00000000000000001"]
    }
  }

  mock_data "aws_security_groups" {
    defaults = {
      ids = ["sg-00000000000000002"]
    }
  }

  mock_resource "aws_security_group" {
    defaults = {
      id = "sg-00000000000000001"
    }
  }
}

variables {
  name = "example"
  tags = {}
}

run "creates_https_egress_group" {
  command = apply

  variables {
    config = {
      vpc_id     = "vpc-00000000000000001"
      subnet_ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    }
  }

  override_data {
    target = data.aws_subnets.configured
    values = {
      ids = ["subnet-00000000000000001", "subnet-00000000000000002"]
    }
  }

  assert {
    condition     = output.configuration.subnet_ids == toset(var.config.subnet_ids) && output.configuration.security_group_ids == tolist(["sg-00000000000000001"])
    error_message = "The output must contain the supplied subnets and the generated security group."
  }

  assert {
    condition = (
      aws_security_group.lambda[0].vpc_id == var.config.vpc_id
      && length(aws_security_group.lambda[0].ingress) == 0
      && one(aws_security_group.lambda[0].egress).protocol == "tcp"
      && one(aws_security_group.lambda[0].egress).from_port == 443
      && one(aws_security_group.lambda[0].egress).to_port == 443
      && one(aws_security_group.lambda[0].egress).cidr_blocks == tolist(["0.0.0.0/0"])
    )
    error_message = "The generated group must allow outbound IPv4 HTTPS only."
  }
}

run "plans_security_group_before_id_is_assigned" {
  command = plan

  variables {
    config = {
      vpc_id     = "vpc-00000000000000001"
      subnet_ids = ["subnet-00000000000000001"]
    }
  }

  assert {
    condition     = length(output.configuration.security_group_ids) == 1
    error_message = "The Lambda VPC configuration must include one security group during planning, before AWS assigns its ID."
  }
}

run "uses_existing_security_groups" {
  command = plan

  variables {
    config = {
      vpc_id             = "vpc-00000000000000001"
      subnet_ids         = ["subnet-00000000000000001"]
      security_group_ids = ["sg-00000000000000002"]
    }
  }

  assert {
    condition     = length(aws_security_group.lambda) == 0 && output.configuration.security_group_ids == tolist(var.config.security_group_ids)
    error_message = "Caller-provided security groups must be used without creating another group."
  }
}

run "rejects_empty_subnets" {
  command = plan

  variables {
    config = {
      vpc_id     = "vpc-00000000000000001"
      subnet_ids = []
    }
  }

  expect_failures = [var.config]
}

run "rejects_empty_security_groups" {
  command = plan

  variables {
    config = {
      vpc_id             = "vpc-00000000000000001"
      subnet_ids         = ["subnet-00000000000000001"]
      security_group_ids = []
    }
  }

  expect_failures = [var.config]
}

run "rejects_a_subnet_outside_the_configured_vpc" {
  command = plan

  variables {
    config = {
      vpc_id             = "vpc-00000000000000001"
      subnet_ids         = ["subnet-00000000000000001", "subnet-00000000000000003"]
      security_group_ids = ["sg-00000000000000002"]
    }
  }

  expect_failures = [data.aws_subnets.configured]
}

run "rejects_a_wildcard_vpc_id" {
  command = plan

  variables {
    config = {
      vpc_id             = "vpc-*"
      subnet_ids         = ["subnet-00000000000000001"]
      security_group_ids = ["sg-00000000000000002"]
    }
  }

  expect_failures = [var.config]
}

run "rejects_a_security_group_outside_the_configured_vpc" {
  command = plan

  variables {
    config = {
      vpc_id             = "vpc-00000000000000001"
      subnet_ids         = ["subnet-00000000000000001"]
      security_group_ids = ["sg-00000000000000002", "sg-00000000000000003"]
    }
  }

  expect_failures = [data.aws_security_groups.configured]
}
