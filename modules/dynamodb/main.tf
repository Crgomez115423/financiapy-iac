resource "aws_dynamodb_table" "credit_evaluation" {

  name         = "credit-evaluation-result"

  billing_mode = "PAY_PER_REQUEST"

  hash_key     = "idSolicitud"

  attribute {

    name = "idSolicitud"

    type = "S"

  }

}