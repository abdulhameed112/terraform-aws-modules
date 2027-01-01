variable "region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Name prefix applied to every resource."
  type        = string
  default     = "demo"
}

variable "cidr" {
  description = "VPC CIDR. The instance security group allows the app port only from this range."
  type        = string
  default     = "10.0.0.0/16"
}
