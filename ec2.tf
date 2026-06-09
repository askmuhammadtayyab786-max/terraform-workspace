# VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name        = "vpc-${terraform.workspace}"
    Environment = terraform.workspace
  }
}

# Subnet
resource "aws_subnet" "main" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name        = "subnet-${terraform.workspace}"
    Environment = terraform.workspace
  }
}

# Security Group
resource "aws_security_group" "main" {
  name   = "mysg-${terraform.workspace}"
  vpc_id = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "mysg-${terraform.workspace}"
    Environment = terraform.workspace
  }
}

# EC2 Instance
resource "aws_instance" "server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type[terraform.workspace]
  subnet_id              = aws_subnet.main.id
  vpc_security_group_ids = [aws_security_group.main.id]

  root_block_device {
    volume_size = var.storage_size[terraform.workspace]
    volume_type = "gp2"
  }

  tags = {
    Name        = var.instance_name[terraform.workspace]
    Environment = terraform.workspace
    ManagedBy   = "Terraform"
  }

  depends_on = [
    aws_vpc.main,
    aws_subnet.main,
    aws_security_group.main
  ]
}