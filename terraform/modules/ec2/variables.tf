variable "ami_id" {
  description = "AMI ID used to launch EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "public_subnet_id" {
  description = "ID of the public subnet"
  type        = string
}

variable "private_subnet_id" {
  description = "ID of the private subnet"
  type        = string
}

variable "public_sg_id" {
  description = "Security group ID for public EC2"
  type        = string
}

variable "private_sg_id" {
  description = "Security group ID for private EC2"
  type        = string
}

variable "iam_instance_profile" {
  description = "IAM instance profile for EC2"
  type        = string
}

variable "key_pair_name" {
  description = "Name of the EC2 Key Pair in AWS"
  type        = string
  default     = "CampusConnect-Key"
}

variable "public_key_path" {
  description = "Path to the SSH public key file (e.g., ~/.ssh/campus-aws-key.pub)"
  type        = string
  default     = ""
}

variable "public_key_content" {
  description = "SSH public key content string (alternative to public_key_path)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Common tags for EC2 instances"
  type        = map(string)
  default     = {}
}
