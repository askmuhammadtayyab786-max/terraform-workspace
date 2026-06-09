terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Variables
variable "ami_id" {
  description = "Amazon Linux 2 AMI"
  type        = string
  default     = "ami-0152204c1a187337c"
}

variable "instance_type" {
  type = map(string)
  default = {
    testing    = "t3.small"
    dev        = "t3.small"
    production = "t3.micro"
  }
}

variable "storage_size" {
  type = map(number)
  default = {
    testing    = 8
    dev        = 10
    production = 20
  }
}

variable "instance_name" {
  type = map(string)
  default = {
    testing    = "testing-server"
    dev        = "dev-server"
    production = "production-server"
  }
}

# Outputs
output "instance_id" {
  value = aws_instance.server.id
}

output "instance_public_ip" {
  value = aws_instance.server.public_ip
}

output "instance_type" {
  value = aws_instance.server.instance_type
}

output "storage_size" {
  value = aws_instance.server.root_block_device[0].volume_size
}

output "environment" {
  value = terraform.workspace
}