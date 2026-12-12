variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "Public IP address in CIDR format allowed to access EC2 through SSH (e.g., 203.0.113.10/32)"
  type        = string
}

variable "tags" {
  description = "Common tags for security group resources"
  type        = map(string)
  default     = {}
}

