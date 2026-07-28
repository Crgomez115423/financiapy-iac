module "s3" {

  source = "../../modules/s3"

  project_name =
    var.project_name

}

module "sqs" {

  source = "../../modules/sqs"

}

module "dynamodb" {

  source = "../../modules/dynamodb"

}