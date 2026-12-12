variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs where interface endpoints will be created"
  type        = list(string)
}

variable "endpoint_sg_id" {
  description = "Security group ID attached to SSM endpoints"
  type        = string
}

variable "tags" {
  description = "Common tags for VPC endpoints"
  type        = map(string)
  default     = {}
}