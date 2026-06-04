provider "aws" {
  region = var.ec2_aws_region

  # Use standard AWS credential sources:
  # - AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY
  # - AWS_PROFILE
  # - shared credentials file (~/.aws/credentials)
  # - EC2 instance role / environment role
}