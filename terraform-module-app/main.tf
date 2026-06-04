# dev infrastructure module

module dev-infra-app {
  source = "./remote-infra"
  
    environment      = "dev"
    bucket_name      = "iinfra-app-bucket"
    dynamodb_name    = "infra-app-dynamodb-table"
    hash_key         = "studentID"
    instance_count   = 1
    instance_type    = "t3.micro"
    ec2_ami_id       = "ami-0c55b159cbfafe1f0"

}

module prd-infra-app {
  source = "./remote-infra"
  
    environment      = "prd"
    bucket_name      = "iinfra-app-bucket"
    dynamodb_name    = "infra-app-dynamodb-table"
    hash_key         = "studentID"
    instance_count   = 1
    instance_type    = "t3.micro"
    ec2_ami_id       = "ami-0c55b159cbfafe1f0"

}

module stg-infra-app {
  source = "./remote-infra"
  
    environment      = "stg"
    bucket_name      = "iinfra-app-bucket"
    dynamodb_name    = "infra-app-dynamodb-table"
    hash_key         = "studentID"
    instance_count   = 1
    instance_type    = "t3.micro"
    ec2_ami_id       = "ami-0c55b159cbfafe1f0"

}