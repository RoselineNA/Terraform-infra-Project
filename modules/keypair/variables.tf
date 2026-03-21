variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
}

variable "key_name" {
  description = "Name of the SSH key pair"
  type        = string
}
variable "create_key_pair" {
  description = "Whether to create a new SSH key pair."
  type        = bool
  default     = true
  
}