variable ec2_instance_type {
  description = "The type of EC2 instance to use for the web server."
  type        = string
  default     = "t3.micro"
}

variable ec2_default_instance_size {
  description = "The size of the root EBS volume for the EC2 instance (in GB)."
  type        = number
  default     = 8
}

variable ec2_ami_id {
  description = "The AMI ID to use for the EC2 instance."
  type        = string
  default     = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 AMI (HVM), SSD Volume Type
}


variable ec2_aws_region {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "us-east-2"
}

variable ec2_security_group_name {
  description = "The name of the security group to create for the EC2 instance."
  type        = string
  default     = "my-security-group"
}

variable ec2_instance_name {
  description = "The name tag to assign to the EC2 instance."
  type        = string
  default     = "MyEC2Instance"
}

  variable "environment" {
    description = "The environment for this deployment (e.g., dev, staging, prod)."
    type        = string
    default     = "dev"
  }
