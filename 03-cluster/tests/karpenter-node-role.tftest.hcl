mock_provider "aws" {}

run "karpenter_node_role_name" {
  command = plan

  plan_options {
    target = [aws_iam_role.eks_cluster_node_group]
  }

  assert {
    condition     = output.karpenter_node_role_name == var.eks_cluster.node_group.role_name
    error_message = "The Karpenter node role output must be the node group IAM role name."
  }
}
