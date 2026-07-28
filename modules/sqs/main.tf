resource "aws_sqs_queue" "credit_dlq" {

  name =
    "credit-request-dlq"

}

resource "aws_sqs_queue" "credit_queue" {

  name =
    "credit-request-queue"

  redrive_policy = jsonencode({

    deadLetterTargetArn =
      aws_sqs_queue.credit_dlq.arn

    maxReceiveCount = 3

  })

}