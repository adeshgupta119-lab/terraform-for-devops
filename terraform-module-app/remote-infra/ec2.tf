resource aws_key_pair my_key {
  key_name   = "${var.environment}-infra-app-key"
  public_key = file("terra-key.pub")

  tags = {
    Environment = var.environment
  }
}


resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_group" {
  name        = "${var.environment}-infra-app-sg"
  description = "Allow SSH, HTTPS, and Flask traffic"
  vpc_id      = aws_default_vpc.default.id

  tags = {
    Name        = "${var.environment}-infra-app-sg"
    Environment = var.environment
  }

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

   count           = var.instance_count


     depends_on = [
    aws_security_group.my_group, aws_key_pair.my_key,
  ]

  ami              = var.ec2_ami_id
  instance_type    = var.instance_type
  key_name         = aws_key_pair.my_key.key_name
  security_groups  = [aws_security_group.my_group.name]
  associate_public_ip_address = true
  user_data         = file("${path.module}/install_nginx.sh")

  root_block_device {
    volume_size           = var.environment == "prod" ? 20 : 10
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name = "${var.environment}-infra-app-instance"
    environment = var.environment
  }
}
