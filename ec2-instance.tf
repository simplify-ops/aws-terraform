terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0" # optional but recommended for production
    }
  }

  # Adding Backend configuration for state management and locking
  backend "s3" {
    bucket         = "my-terraform-state-bucket"
    key            = "ec2-instance/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "default"
}

resource "aws_instance" "example" {
  ami           = "ami-068c0051b15cdb816" # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type = "t2.micro"

  tags = {
    Name = "Ec2TestInstance"
  }
}

# Input variables for flexibility
variable "instance_type" {
  description = "Type of EC2 instance"
  type        = string
  default     = "t2.micro"
}
variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-068c0051b15cdb816"
}
variable "region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}
variable "tags" {
  description = "Tags to apply to the EC2 instance"
  type        = map(string)
  default = {
    Name = "Ec2TestInstance"
  }
}


# Blocks for outputs to retrieve instance information
output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.example.id
}
output "instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.example.public_ip
}
output "instance_public_dns" {
  description = "The public DNS of the EC2 instance"
  value       = aws_instance.example.public_dns
}
output "instance_ami" {
  description = "The AMI ID of the EC2 instance"
  value       = aws_instance.example.ami
}
output "instance_type" {
  description = "The type of the EC2 instance"
  value       = aws_instance.example.instance_type
}
output "instance_tags" {
  description = "The tags assigned to the EC2 instance"
  value       = aws_instance.example.tags
}
output "instance_availability_zone" {
  description = "The availability zone of the EC2 instance"
  value       = aws_instance.example.availability_zone
}
output "instance_private_ip" {
  description = "The private IP address of the EC2 instance"
  value       = aws_instance.example.private_ip
}
output "instance_state" {
  description = "The current state of the EC2 instance"
  value       = aws_instance.example.state
}
output "instance_vpc_security_groups" {
  description = "The VPC security groups associated with the EC2 instance"
  value       = aws_instance.example.vpc_security_group_ids
}
output "instance_subnet_id" {
  description = "The subnet ID of the EC2 instance"
  value       = aws_instance.example.subnet_id
}
output "instance_key_name" {
  description = "The key name used for the EC2 instance"
  value       = aws_instance.example.key_name
}
output "instance_monitoring" {
  description = "Indicates whether detailed monitoring is enabled for the EC2 instance"
  value       = aws_instance.example.monitoring
}
output "instance_root_block_device" {
  description = "Information about the root block device of the EC2 instance"
  value       = aws_instance.example.root_block_device
}
output "instance_ebs_block_device" {
  description = "Information about the EBS block devices attached to the EC2 instance"
  value       = aws_instance.example.ebs_block_device
}
output "instance_network_interface" {
  description = "Information about the network interfaces of the EC2 instance"
  value       = aws_instance.example.network_interface
}

output "instance_credit_specification" {
  description = "The credit specification of the EC2 instance"
  value       = aws_instance.example.credit_specification
}


# Local values for better readability
locals {
  instance_name = aws_instance.example.tags["Name"]
}
# Using local value in output
output "local_instance_name" {
  description = "The name tag of the EC2 instance from local value"
  value       = local.instance_name
}

# Data source to fetch latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["amazon"]
}


# Modules can be added here for better organization in larger projects
# Example module usage (commented out for now)
# module "ec2_instance" {
