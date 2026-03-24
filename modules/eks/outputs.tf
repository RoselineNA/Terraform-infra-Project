output "eks_cluster_id" {
  value = aws_eks_cluster.cluster.id
}

output "eks_cluster_endpoint" {
  value = aws_eks_cluster.cluster.endpoint
}

output "eks_cluster_certificate_authority" {
  value = aws_eks_cluster.cluster.certificate_authority[0].data
}

output "node_group_names" {
  value = [for ng in values(aws_eks_node_group.node_groups) : ng.node_group_name]
}
output "cluster_name" {
  value = aws_eks_cluster.cluster.name
}