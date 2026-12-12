variable "vpc_cidr" {
  description = "CIDR block for the CampusConnect VPC"
  type        = string
}

variable "tags" {
  description = "Common tags for AWS resources"
  type        = map(string)
}