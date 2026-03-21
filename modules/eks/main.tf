resource "aws_eks_cluster" "cluster" {
  name     = var.cluster_name
  role_arn = var.cluster_role_arn 
  version  = var.k8s_version

  vpc_config {
    subnet_ids             = var.private_subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = false
    public_access_cidrs     = var.allowed_cidrs
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-eks"
    Environment = var.environment
    Project     = var.project_name
  }
}

#### Allow jumphost to access EKS cluster ###
resource "aws_security_group_rule" "jumphost_to_eks" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"

  # EKS-managed security group (auto-created)
  security_group_id = aws_eks_cluster.cluster.vpc_config[0].cluster_security_group_id

  # Jumphost security group (passed from root module)
  source_security_group_id = var.jumphost_sg_id

  description = "Allow jumphost to access EKS control plane"
}

resource "aws_eks_node_group" "node_groups" {
  for_each        = var.node_groups
  cluster_name    = aws_eks_cluster.cluster.name
  node_group_name = "${var.project_name}-${var.environment}-${each.key}-ng"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.private_subnet_ids

  scaling_config {
    desired_size = each.value.desired_size
    min_size     = each.value.min_size
    max_size     = each.value.max_size
  }

  instance_types = each.value.instance_types
  ami_type       = "BOTTLEROCKET_x86_64"
  capacity_type  = each.value.capacity_type


  tags = {
    Name        = "${var.project_name}-${var.environment}-${each.key}-ng"
    Environment = var.environment
    Project     = var.project_name
  }
}