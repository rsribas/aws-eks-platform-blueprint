terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

# Managed EKS add-ons — keep the blueprint small and explicit.
# Workload charts (ALB controller, external-dns, etc.) should be GitOps'd later.

resource "aws_eks_addon" "vpc_cni" {
  cluster_name = var.cluster_name
  addon_name   = "vpc-cni"
  tags         = var.tags
}

resource "aws_eks_addon" "coredns" {
  cluster_name = var.cluster_name
  addon_name   = "coredns"
  tags         = var.tags
}

resource "aws_eks_addon" "kube_proxy" {
  cluster_name = var.cluster_name
  addon_name   = "kube-proxy"
  tags         = var.tags
}

resource "aws_eks_addon" "metrics_server" {
  count        = var.enable_metrics_server ? 1 : 0
  cluster_name = var.cluster_name
  addon_name   = "metrics-server"
  tags         = var.tags
}
