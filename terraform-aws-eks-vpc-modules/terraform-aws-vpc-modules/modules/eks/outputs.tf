output "cluster_id" {
  value       = aws_eks_cluster.this.id
  description = "EKS cluster ID"
}

output "cluster_name" {
  value       = aws_eks_cluster.this.name
  description = "EKS cluster name"
}

output "cluster_endpoint" {
  value       = aws_eks_cluster.this.endpoint
  description = "EKS API server endpoint"
}

output "cluster_certificate_authority_data" {
  value       = aws_eks_cluster.this.certificate_authority[0].data
  description = "Base64 encoded certificate authority data for the cluster"
}

output "cluster_security_group_id" {
  value       = aws_security_group.cluster.id
  description = "Security group ID attached to the EKS cluster"
}

output "cluster_primary_security_group_id" {
  value       = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  description = "Cluster security group automatically created by EKS"
}

output "oidc_provider_arn" {
  value       = try(aws_iam_openid_connect_provider.this[0].arn, null)
  description = "ARN of the IAM OIDC provider (for IRSA), null if disabled"
}

output "oidc_issuer_url" {
  value       = aws_eks_cluster.this.identity[0].oidc[0].issuer
  description = "OIDC issuer URL of the cluster"
}

output "node_group_id" {
  value       = aws_eks_node_group.this.id
  description = "EKS managed node group ID"
}

output "node_group_role_arn" {
  value       = aws_iam_role.node.arn
  description = "IAM role ARN used by worker nodes"
}

output "cluster_iam_role_arn" {
  value       = aws_iam_role.cluster.arn
  description = "IAM role ARN used by the EKS cluster"
}
