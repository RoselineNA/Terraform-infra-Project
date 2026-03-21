variable "project_name" {
    description = "The name of the project to which the resources belong."
    type        = string
    }
variable "environment" {
    description = "The environment for which to deploy resources (e.g., dev, staging, prod)."
    type        = string
    }
 
variable "vpc_cidr" {
    description = "The CIDR block for the VPC."
    type        = string
    } 
variable "public_cidrs" {
    description = "A list of CIDR blocks for the public subnets."
    type        = list(string)
    }
variable "private_cidrs" {
    description = "A list of CIDR blocks for the private subnets."
    type        = list(string)
} 

variable "availability_zones" {
    description = "A list of availability zones to use for the subnets."
    type        = list(string)
    }
variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}