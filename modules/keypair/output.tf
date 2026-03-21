output "key_name" {
  value = var.create_key_pair ? aws_key_pair.finishline_public_key[0].key_name : var.key_name
}
output "private_key_path" {
  value = "${var.key_name}.pem"
}
output "public_key" {
  description = "Generated public key"
  value       = tls_private_key.rsa_4096.public_key_openssh
}