variable "name" {
  type        = string
  description = "Name prefix for VPC resources"
}

variable "cidr" {
  type        = string
  description = "VPC CIDR block"
  default     = "10.40.0.0/16"
}

variable "az_count" {
  type        = number
  description = "Number of AZs to use"
  default     = 2
}

variable "enable_nat_gateway" {
  type        = bool
  description = "Create a single NAT Gateway for private subnet egress"
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Common tags"
  default     = {}
}
