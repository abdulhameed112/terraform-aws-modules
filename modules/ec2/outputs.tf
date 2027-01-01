output "instance_id" {
  description = "ID of the application instance."
  value       = aws_instance.app.id
}

output "security_group_id" {
  description = "ID of the instance security group."
  value       = aws_security_group.app.id
}
