variable "name" {
  description = "Name prefix for VPC resources."
  type        = string
}

variable "cidr" {
  description = "VPC CIDR block. The public subnet is cidrsubnet(cidr, 8, 1)."
  type        = string
}

variable "az" {
  description = "Availability zone for the public subnet. Defaults to the first available AZ."
  type        = string
  default     = null
}
