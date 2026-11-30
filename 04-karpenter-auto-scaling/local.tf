locals {
  karpenter_node_role_name        = data.terraform_remote_state.cluster.outputs.karpenter_node_role_name
  eks_cluster_node_group_name = data.terraform_remote_state.cluster.outputs.eks_cluster_node_group_name
  eks_cluster_certificate    = data.terraform_remote_state.cluster.outputs.eks_cluster_certificate
  eks_cluster_endpoint       = data.terraform_remote_state.cluster.outputs.eks_cluster_endpoint
  eks_cluster_security_group = data.terraform_remote_state.cluster.outputs.Kubernetes_cluster_security_group
  eks_cluster_name           = data.terraform_remote_state.cluster.outputs.Kubernetes_cluster_name
  eks_oidc_provider          = data.terraform_remote_state.cluster.outputs.Kubernetes_oidc_provider_arn
  eks_oidc_url               = replace(data.terraform_remote_state.cluster.outputs.Kubernetes_oidc_provider_url, "https://", "")
}
