variable "name" {} variable "subnet_id" {} variable "vpc_id" {}
data "aws_ami" "al2023" { most_recent=true owners=["amazon"] filter {name="name" values=["al2023-ami-*-x86_64"]} }
resource "aws_security_group" "app" { vpc_id=var.vpc_id
 ingress {from_port=8080 to_port=8080 protocol="tcp" cidr_blocks=["0.0.0.0/0"]}
 egress {from_port=0 to_port=0 protocol="-1" cidr_blocks=["0.0.0.0/0"]} }
resource "aws_instance" "app" { ami=data.aws_ami.al2023.id instance_type="t3.micro" subnet_id=var.subnet_id vpc_security_group_ids=[aws_security_group.app.id] tags={Name=var.name} }
output "instance_id" {value=aws_instance.app.id}
