//Terraform and Aws Provider


terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "4.61.0"
    }
  }

  # Remote state (fill in your bucket/table before running `terraform init`)
  backend "s3" {
    bucket         = "1tfproject1"                //the name of the s3bucket i created
    key            = "project1/terraform.tfstate" //this tells terraform that in the S3 bucket, store the state file at the path: project1/terraform.tfstate
    region         = "us-east-1"
    dynamodb_table = "terraform-lock-table" //the name of the dynamodb table I created
    encrypt        = true
  }
}

provider "aws" {
  region = "us-east-1"
}
