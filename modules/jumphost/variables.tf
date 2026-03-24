variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "key_name" {
  description = "Name of the SSH key pair to use for the Jumphost"
  type        = string  
}
variable "my_ip" {
  type = string
}

variable "user_data_file" {
  type = string
}

variable "ami_id" {
  description = "Optional AMI ID for jumphost; leave blank to auto-select Amazon Linux 2023"
  type        = string
  default     = ""
}
variable "iam_instance_profile" {
  description = "IAM instance profile attached to the jumphost"
  type        = string
}
variable "cluster_name" {
  type = string
}
variable "aws_region" {
  type = string
}