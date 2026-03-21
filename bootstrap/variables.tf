variable "project_name" {
  description = "Project name"
  type        = string
}
variable "environment" {
  description = "Environment name (dev/stag/prod)"
  type        = string
}
variable "aws_region" {
  description = "AWS region for bootstrap resources"
  type        = string
  default     = "us-east-1"
}


