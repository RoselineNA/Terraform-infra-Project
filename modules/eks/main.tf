resource "aws_eks_cluster" "cluster" {
  name     = var.cluster_name
  role_arn = var.cluster_role_arn 
  version  = var.k8s_version

  vpc_config {
    subnet_ids             = var.private_subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = false
  }
# ✅ ADDED (important for access control)
  access_config {
    authentication_mode                         = "API_AND_CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = true
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-eks"
    Environment = var.environment
    Project     = var.project_name
  }
}

#### Allow jumphost to access EKS cluster ###
resource "aws_security_group_rule" "allow_vpc_to_eks" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"

  security_group_id = aws_eks_cluster.cluster.vpc_config[0].cluster_security_group_id

  source_security_group_id = var.jumphost_sg_id

  description = "Allow all VPC traffic to EKS control plane"
}

resource "aws_eks_node_group" "node_groups" {
  for_each = var.node_groups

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
  ami_type       = each.value.ami_type
  capacity_type  = each.value.capacity_type

# ✅ ADDED (prevents race condition)
  depends_on = [aws_eks_cluster.cluster]

  # ✅ CORRECT POSITION
  tags = {
    Name        = "${var.project_name}-${var.environment}-${each.key}-ng"
    Environment = var.environment
    Project     = var.project_name
    "kubernetes.io/cluster/${var.cluster_name}" = "owned"
  }
}
#####OIDC Provider for EKS ####
data "tls_certificate" "eks" {
  url = aws_eks_cluster.cluster.identity[0].oidc[0].issuer
}

resource "aws_iam_openid_connect_provider" "eks" {
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.eks.certificates[0].sha1_fingerprint]
  url             = aws_eks_cluster.cluster.identity[0].oidc[0].issuer
}

####EKS Access Entry (jumphost access) ####
resource "aws_eks_access_entry" "jumphost" {
  cluster_name  = aws_eks_cluster.cluster.name
  principal_arn = var.jumphost_role_arn
  type          = "STANDARD"
}

##### Grant ClusterAdmin Permissions#######
resource "aws_eks_access_policy_association" "jumphost_admin" {
  cluster_name  = aws_eks_cluster.cluster.name
  principal_arn = var.jumphost_role_arn
  policy_arn    = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }
   depends_on = [aws_eks_access_entry.jumphost]
}
