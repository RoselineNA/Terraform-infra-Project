variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "k8s_version" {
  type    = string
  default = "1.29"
}

variable "cluster_role_arn" {
  type = string
}
variable "key_name" {
  description = "SSH key name for EKS worker nodes"
  type        = string  
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "endpoint_public_access" {
  type    = bool
  default = false
}

variable "allowed_cidrs" {
  type    = list(string)
  default = []
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "instance_types" {
  type    = list(string)
  default = ["t3.medium"]
}
variable "node_role_arn" {
  description = "IAM Role ARN for EKS worker nodes"
  type        = string
}

variable "jumphost_sg_id" {
  description = "Security group ID of the jumphost"
  type        = string
}

variable "vpc_cidr" {
  type = string
}

variable "node_groups" {
  type = map(object({
    desired_size   = number
    min_size       = number
    max_size       = number
    instance_types = list(string)
    ami_type       = string
    capacity_type  = string
  }))
}

variable "jumphost_role_arn" {
  description = "IAM role for jumphost access"
  type        = string
}