terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.41.0"
    }
  }

  backend "s3" {
    bucket         = "state-file-bucket-adesh"
    key            = "terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "state-file-table-adesh"
  }
}

