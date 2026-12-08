resource "aws_dynamodb_table" "lock_table" {
  #checkov:skip=CKV_AWS_119:DynamoDB customer-managed KMS encryption is deferred until global lock Lambda access is regression-tested.
  #checkov:skip=CKV_AWS_28:PITR is deferred until global lock table backup and restore requirements are validated.
  name         = "${var.prefix}-gh-actions-lock"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "lock_id"

  attribute {
    name = "lock_id"
    type = "S"
  }

  attribute {
    name = "workflow_run_id"
    type = "S"
  }

  attribute {
    name = "workflow_run_attempt"
    type = "S"
  }

  global_secondary_index {
    name            = "workflow_run_id_index"
    projection_type = "ALL"

    key_schema {
      attribute_name = "workflow_run_id"
      key_type       = "HASH"
    }
  }

  global_secondary_index {
    name            = "workflow_run_attempt_index"
    projection_type = "ALL"

    key_schema {
      attribute_name = "workflow_run_attempt"
      key_type       = "HASH"
    }
  }

  ttl {
    attribute_name = "timestamp"
    enabled        = true
  }

  tags     = var.tags
  tags_all = var.tags
}

data "aws_iam_policy_document" "dynamodb_policy_document" {
  statement {
    effect = "Allow"

    actions = [
      "dynamodb:GetItem",
      "dynamodb:PutItem",
      "dynamodb:Query",
      "dynamodb:DeleteItem"
    ]

    resources = [
      aws_dynamodb_table.lock_table.arn,
      "${aws_dynamodb_table.lock_table.arn}/*",
    ]
  }
}

resource "aws_iam_policy" "dynamodb_policy" {
  name        = "${var.prefix}-dynamodb-put-delete-policy"
  description = "Allow PutItem and DeleteItem actions on DynamoDB table"
  policy      = data.aws_iam_policy_document.dynamodb_policy_document.json

  tags     = var.tags
  tags_all = var.tags
}

## GitHub Clean Global Lock Lambda
module "clean_global_lock_lambda" {
  #checkov:skip=CKV_TF_1:Module source uses Renovate-managed version tags; commit SHA pinning is an accepted policy tradeoff.
  source  = "terraform-aws-modules/lambda/aws"
  version = "8.8.0"

  vpc_subnet_ids         = var.lambda_vpc_config == null ? null : var.lambda_vpc_config.subnet_ids
  vpc_security_group_ids = var.lambda_vpc_config == null ? null : var.lambda_vpc_config.security_group_ids

  function_name = "${var.prefix}-clean-global-lock"
  handler       = "github_clean_global_lock.lambda_handler"
  runtime       = "python3.12"
  timeout       = 900
  architectures = ["x86_64"]

  source_path = [{
    path = "${path.module}/lambda"
  }]

  layers = [
    "arn:aws:lambda:${data.aws_region.current.region}:770693421928:layer:Klayers-p312-cryptography:26",
    "arn:aws:lambda:${data.aws_region.current.region}:770693421928:layer:Klayers-p312-requests:26",
    "arn:aws:lambda:${data.aws_region.current.region}:770693421928:layer:Klayers-p312-PyJWT:4",
  ]

  logging_log_group                 = aws_cloudwatch_log_group.clean_global_lock_lambda.name
  use_existing_cloudwatch_log_group = true

  trigger_on_package_timestamp = false

  environment_variables = {
    DYNAMODB_TABLE              = "${var.prefix}-gh-actions-lock"
    SECRET_NAME_APP_ID          = var.github_app.id_ssm.arn
    SECRET_NAME_PRIVATE_KEY     = var.github_app.key_base64_ssm.arn
    SECRET_NAME_INSTALLATION_ID = var.github_app.installation_id_ssm.arn
    LOG_LEVEL                   = var.log_level
  }

  attach_policy_json = true

  policy_json = data.aws_iam_policy_document.clean_global_lock_lambda.json

  function_tags = var.tags
  role_tags     = var.tags
  tags          = var.tags

  depends_on = [aws_cloudwatch_log_group.clean_global_lock_lambda]
}

data "aws_iam_policy_document" "clean_global_lock_lambda" {
  source_policy_documents = [file("${path.module}/../../../helpers/lambda_vpc/eni_policy.json")]

  statement {
    effect = "Allow"

    actions = [
      "ssm:GetParameter",
      "ssm:GetParameters",
      "ssm:GetParameterHistory",
      "ssm:DescribeParameters",
    ]

    resources = [
      var.github_app.id_ssm.arn,
      var.github_app.key_base64_ssm.arn,
      var.github_app.installation_id_ssm.arn,
    ]
  }
  statement {
    effect = "Allow"

    actions = [
      "dynamodb:Scan",
      "dynamodb:DeleteItem"
    ]

    resources = [
      aws_dynamodb_table.lock_table.arn,
    ]
  }
}

resource "aws_cloudwatch_log_group" "clean_global_lock_lambda" {
  #checkov:skip=CKV_AWS_158:CloudWatch KMS encryption is deferred until this global-lock log delivery path is tested with customer-managed keys.
  name              = "/aws/lambda/${var.prefix}-clean-global-lock"
  retention_in_days = var.logging_retention_in_days
  tags              = var.tags
  tags_all          = var.tags
}


resource "aws_cloudwatch_event_rule" "clean_global_lock_lambda" {
  name                = "${var.prefix}-clean-global-lock"
  description         = "Trigger Lambda every 10 minutes"
  schedule_expression = "cron(*/10 * * * ? *)"

  tags     = var.tags
  tags_all = var.tags

  depends_on = [module.clean_global_lock_lambda]
}

resource "aws_cloudwatch_event_target" "clean_global_lock_lambda" {
  rule = aws_cloudwatch_event_rule.clean_global_lock_lambda.name
  arn  = module.clean_global_lock_lambda.lambda_function_arn

  depends_on = [module.clean_global_lock_lambda]
}

resource "aws_lambda_permission" "clean_global_lock_lambda" {
  action        = "lambda:InvokeFunction"
  function_name = "${var.prefix}-clean-global-lock"
  principal     = "events.amazonaws.com"
  statement_id  = "AllowExecutionFromCloudWatch"
  source_arn    = aws_cloudwatch_event_rule.clean_global_lock_lambda.arn

  depends_on = [module.clean_global_lock_lambda]
}
