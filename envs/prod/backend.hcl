bucket         = "tf-state-prod"
key            = "prod/terraform.tfstate"
region         = "us-east-1"
dynamodb_table = "tf-locks"
encrypt        = true
