variable "name" {
  description = "Name tag for the instance and security group."
  type        = string
}

variable "subnet_id" {
  description = "Subnet to place the instance in."
  type        = string
}

variable "vpc_id" {
  description = "VPC for the security group."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "app_port" {
  description = "TCP port opened to ingress_cidrs."
  type        = number
  default     = 8080
}

variable "ingress_cidrs" {
  description = "CIDRs allowed to reach app_port. Empty means the port is not exposed."
  type        = list(string)
  default     = []
}
