output "jumphost_id" {
  value = aws_instance.jumphost.id
}

output "jumphost_public_ip" {
  value = aws_instance.jumphost.public_ip
}

output "jumphost_security_group" {
  value = aws_security_group.jumphost_sg.id
}
output "security_group_id" {
  description = "Security group ID for the jumphost"
  value       = aws_security_group.jumphost_sg.id
}