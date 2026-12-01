locals {
  name_prefix = "${var.project}-${var.environment}"
}

resource "aws_dynamodb_table" "items" {
  name           = "${local.name_prefix}-items"
  billing_mode   = "PROVISIONED"
  read_capacity  = 2
  write_capacity = 1
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }
  lifecycle {
    prevent_destroy = false
  }
}

module "lambda" {
  source = "./modules/lambda"

  name        = "${local.name_prefix}-api"
  source_file = "${path.module}/src/app.py"
  table_arn   = aws_dynamodb_table.items.arn

  environment = {
    TABLE_NAME = aws_dynamodb_table.items.name
  }
}
