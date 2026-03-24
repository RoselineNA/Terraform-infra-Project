output "eks_cluster_role_arn" {
  value = aws_iam_role.eks_cluster.arn
}
output "eks_node_role_arn" {
  value = aws_iam_role.eks_nodes.arn
}
output "jumphost_instance_profile_name" {
  value = aws_iam_instance_profile.jumphost.name
}
output "jumphost_role_arn" {
  value = aws_iam_role.jumphost.arn
}