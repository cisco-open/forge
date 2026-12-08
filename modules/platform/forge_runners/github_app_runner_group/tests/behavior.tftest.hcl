mock_provider "aws" {
  mock_data "aws_partition" {
    defaults = {
      partition = "aws"
    }
  }

  mock_data "aws_region" {
    defaults = {
      region = "us-east-1"
      name   = "us-east-1"
    }
  }

  mock_data "aws_iam_policy_document" {
    defaults = {
      json = "{\"Version\":\"2012-10-17\",\"Statement\":[]}"
    }
  }

  mock_resource "aws_iam_role" {
    defaults = {
      arn = "arn:aws:iam::123456789012:role/test-runner-group"
    }
  }

  mock_resource "aws_lambda_function" {
    defaults = {
      arn = "arn:aws:lambda:us-east-1:123456789012:function:test-register-github-app-runner-group"
    }
  }

  mock_resource "aws_cloudwatch_event_rule" {
    defaults = {
      arn = "arn:aws:events:us-east-1:123456789012:rule/test-register-github-app-runner-group"
    }
  }
}

variables {
  prefix               = "test"
  ghes_org             = "example"
  runner_group_name    = "test"
  repository_selection = "selected"

  github_app = {
    key_base64_ssm      = { arn = "arn:aws:ssm:us-east-1:123456789012:parameter/test-key" }
    id_ssm              = { arn = "arn:aws:ssm:us-east-1:123456789012:parameter/test-app" }
    installation_id_ssm = { arn = "arn:aws:ssm:us-east-1:123456789012:parameter/test-installation" }
  }
}

# Seed the log group so the Lambda module can read its partition during the next plan.
run "creates_log_group" {
  command = apply

  plan_options {
    target = [aws_cloudwatch_log_group.register_github_app_runner_group_lambda]
  }
}

run "attaches_lambda_to_vpc" {
  command = apply

  variables {
    lambda_vpc_config = {
      subnet_ids         = ["subnet-00000000000000001"]
      security_group_ids = ["sg-00000000000000001"]
    }
  }

  assert {
    condition = (
      one(jsondecode(one(data.aws_iam_policy_document.register_github_app_runner_group_lambda.source_policy_documents)).Statement).Condition.Null["lambda:SourceFunctionArn"] == "true"
    )
    error_message = "The ENI policy must grant permissions only outside the function execution environment."
  }
}

run "retains_eni_permissions_when_detaching_from_vpc" {
  command = plan

  variables {
    lambda_vpc_config = null
  }

  assert {
    condition = contains(
      one(jsondecode(one(data.aws_iam_policy_document.register_github_app_runner_group_lambda.source_policy_documents)).Statement).Action,
      "ec2:DeleteNetworkInterface",
    )
    error_message = "The execution role must retain permission to clean up ENIs after VPC detachment."
  }
}
