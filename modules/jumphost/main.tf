

resource "aws_security_group" "jumphost_sg" {
  vpc_id = var.vpc_id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-jumphost-sg"
    Environment = var.environment
    Project     = var.project_name
  }
}
data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_instance" "jumphost" {
  ami           = data.aws_ssm_parameter.al2023_ami.value
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name
  iam_instance_profile = var.iam_instance_profile 
  vpc_security_group_ids = [aws_security_group.jumphost_sg.id]

  associate_public_ip_address = true

  # ✅ FIXED: Use templatefile instead of file()
  user_data_base64 = base64encode(templatefile(var.user_data_file, {
    cluster_name = var.cluster_name
    region       = var.aws_region
  }))

  # ✅ Optional but recommended
  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }
  tags = {
    Name        = "${var.project_name}-${var.environment}-jumphost"
    Environment = var.environment
    Project     = var.project_name
  }
}
