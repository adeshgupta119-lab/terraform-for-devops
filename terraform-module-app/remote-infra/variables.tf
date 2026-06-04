variable environment {
  type        = string
  description = "infra environment"
}

variable bucket_name {
  type        = string
  description = "this is my bucket"
}

variable dynamodb_name {
  type        = string
  default     = ""
  description = "this is my dynamodb table"
}


variable instance_count {
  type        = number
  description = "number of instances to create"
}

variable instance_type {
  type        = string
  description = "instance type to use for EC2 instances"
}

variable ec2_ami_id {
  type        = string
  description = "AMI ID to use for EC2 instances"
}

variable hash_key {
  type        = string
  default     = ""
  description = "this is my hash key for dynamodb table"
}
