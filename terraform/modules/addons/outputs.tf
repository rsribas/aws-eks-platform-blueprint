output "addon_names" {
  value = compact([
    aws_eks_addon.vpc_cni.addon_name,
    aws_eks_addon.coredns.addon_name,
    aws_eks_addon.kube_proxy.addon_name,
    try(aws_eks_addon.metrics_server[0].addon_name, null),
  ])
}
