resource aws_key_pair my_key {
  key_name   = "terra-key"
  public_key = file ("terra-key.pub")
}

resource "aws_default_vpc" "default" {
}

resource "aws_security_group" "my_group" {
  name        = var.ec2_security_group_name
  description = "Allow SSH, HTTPS, and Flask traffic"
  vpc_id      = aws_default_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH access"
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTPS access"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP access"
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Flask application access"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }
}

resource "aws_instance" "my_instance" {
  ami              = var.ec2_ami_id
  instance_type    = var.ec2_instance_type
  key_name         = aws_key_pair.my_key.key_name
  security_groups  = [aws_security_group.my_group.name]
  associate_public_ip_address = true
  user_data         = file("install_nginx.sh")

  root_block_device {
    volume_size           = var.ec2_instance_size
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name = var.ec2_instance_name
  }

  depends_on = [
    aws_security_group.my_group,
    aws_key_pair.my_key,
  ]
}
