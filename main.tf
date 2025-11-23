terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.70.0"
    }
  }
}

######### Terraform Provider #########

provider "aws" {
  region                      = "eu-central-1"
  access_key                  = "devopshobbies"
  secret_key                  = "devopshobbies"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    dynamodb = "http://localhost:4566"
    sns      = "http://localhost:4566"
    sqs      = "http://localhost:4566"
  }
}

######### DynamoDB #########

# resource "aws_dynamodb_table" "devopshobbies_dev_devops_consumer_events" {
resource "aws_dynamodb_table" "consumer_events" {
  # name           = "devopshobbies-dev-devops-consumer-events"
  name           = "justdice-dev-devops-consumer-events"
  read_capacity  = 20
  write_capacity = 20
  hash_key       = "Id"

  attribute {
    name = "Id"
    type = "S"
  }
}

######### SNS Topic #########

resource "aws_sns_topic" "sns_topic" {
  # name = "devopshobbies-devops-producer-events"
  name = "justdice-dev-devops-producer-events" 

}

######### SQS Queue #########

resource "aws_sqs_queue" "queue" {
  # name = "devopshobbies-devops-consumer-events"
  name = "justdice-dev-devops-consumer-events"  

}

######### SNS Subscription #########

resource "aws_sns_topic_subscription" "private_http_subscription" {
  topic_arn              = aws_sns_topic.sns_topic.arn
  protocol               = "sqs"
  endpoint               = aws_sqs_queue.queue.arn
  endpoint_auto_confirms = true
}
