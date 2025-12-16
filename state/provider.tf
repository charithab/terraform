terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.98.0"
    }
  }
  backend "s3" {
    bucket = "charitha-state-demo"  // the name of the bucket we created
    key = "charitha-state-demo-key"  // state file will be stored with this name
    region = "us-east-1"
   // dynamodb_table = "charitha-state-demo" // the name of table we created in dynamodb
   encrypt = true
   use_lockfile = true // s3 no need to depend on dynamo, there is native locking
  }
}

provider "aws" {
  # Configuration options
}

