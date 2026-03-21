resource "tls_private_key" "rsa_4096" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "finishline_public_key" {
  count = var.create_key_pair ? 1 : 0
  key_name   = var.key_name
  public_key = tls_private_key.rsa_4096.public_key_openssh

  tags = {
    Name        = var.key_name
    Environment = var.environment
    Project     = var.project_name
  }
}

resource "local_file" "finishline_private_key" {
  content         = tls_private_key.rsa_4096.private_key_pem
  filename        = pathexpand("~/.ssh/${var.key_name}.pem")
  file_permission = "0400"
}