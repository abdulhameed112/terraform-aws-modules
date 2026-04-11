variable "name" {} variable "cidr" {}
resource "aws_vpc" "this" { cidr_block=var.cidr enable_dns_hostnames=true tags={Name=var.name} }
resource "aws_subnet" "public" { vpc_id=aws_vpc.this.id cidr_block=cidrsubnet(var.cidr,8,1) map_public_ip_on_launch=true }
output "vpc_id" {value=aws_vpc.this.id}
output "public_subnet_id" {value=aws_subnet.public.id}
