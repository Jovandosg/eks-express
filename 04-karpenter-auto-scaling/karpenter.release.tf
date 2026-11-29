resource "helm_release" "example" {
  name                = "karpenter"
  repository          = "oci://public.ecr.aws/karpenter"
  chart               = "karpenter"
  version             = "1.15.3"
  namespace           = "kube-system"
  repository_password = data.aws_ecrpublic_authorization_token.token.password
  repository_username = data.aws_ecrpublic_authorization_token.token.user_name

  values = [
    templatefile("${path.module}/helm/values.yml", {
      NODEGROUP = local.eks_cluster_node_group_name
    })
  ]

  set = [
    {
      name  = "settings.clusterName"
      value = local.eks_cluster_name
    },
    {
      name  = "serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
      value = aws_iam_role.karpenter_controller.arn
    },
    {
      name  = "controller.resources.requests.cpu"
      value = "1"
    },
    {
      name  = "controller.resources.limits.cpu"
      value = "1"
    },
    {
      name  = "controller.resources.requests.memory"
      value = "1Gi"
    },
    {
      name  = "controller.resources.limits.memory"
      value = "1Gi"
    }
  ]

  depends_on = [
    terraform_data.karpenter_crds,
    aws_iam_role_policy_attachment.karpenter_controller
  ]
}
