

variable "vpc_id" {
  description = "ID of the existing VPC"
  type        = string
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
}

variable "availability_zone_count" {
  description = "Number of Availability Zones"
  type        = number
  default     = 1

  validation {
    condition     = var.availability_zone_count >= 1 && var.availability_zone_count <= 3
    error_message = "Availability zone count must be between 1 and 3."
  }
}
variable "public_subnet_count" {
  description = "Number of public subnets"
  type        = number
  default     = 1
}

variable "private_subnet_count" {
  description = "Number of private subnets"
  type        = number
  default     = 2
}


variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)

  default = [
    "10.0.1.0/24"
    , "10.0.3.0/24"
  ]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)

  default = [
    "10.0.2.0/24",
    "10.0.4.0/24"
  ]
}