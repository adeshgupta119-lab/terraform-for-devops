output ec2_instance_public_ip {
  description = "The public IP address of the EC2 instance."
  value       = aws_instance.my_instance.public_ip
}

output ec2_instance_private_ip {
  description = "The private IP address of the EC2 instance."
  value       = aws_instance.my_instance.private_ip
}

output ec2_instance_dns_name {
  description = "The public DNS name of the EC2 instance."
  value       = aws_instance.my_instance.public_dns
}