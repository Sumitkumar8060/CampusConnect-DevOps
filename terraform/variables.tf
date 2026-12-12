variable "aws_region" {
  description = "AWS region where CampusConnect infrastructure will be deployed"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for CampusConnect VPC"
  type        = string
}

variable "my_ip" {
  description = "Your public IP address in CIDR format"
  type        = string
  default     = null
}

variable "ssh_allowed_cidr" {
  description = "Public IP address in CIDR format allowed to access EC2 through SSH (e.g., 203.0.113.10/32)"
  type        = string
  default     = null
}

variable "key_pair_name" {
  description = "Name of the EC2 Key Pair to create in AWS"
  type        = string
  default     = "campus-aws-key"
}

variable "public_key_path" {
  description = "Path to the SSH public key file (e.g., ~/.ssh/campus-aws-key.pub)"
  type        = string
  default     = "~/.ssh/campus-aws-key.pub"
}

variable "public_key_content" {
  description = "SSH public key content string (alternative to public_key_path)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Common tags for AWS resources"
  type        = map(string)
  default = {
    Project   = "CampusConnect"
    ManagedBy = "Terraform"
  }
}

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "master_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
}
