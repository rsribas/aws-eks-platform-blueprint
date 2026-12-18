variable "name" {
  type        = string
  description = "EKS cluster name"
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version for the control plane"
  default     = "1.31"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for worker nodes"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Public subnet IDs (included in cluster VPC config for public ELBs)"
  default     = []
}

variable "endpoint_public_access" {
  type        = bool
  description = "Expose the Kubernetes API publicly (lab convenience)"
  default     = true
}

variable "cluster_log_types" {
  type        = list(string)
  description = "Control plane log types to enable"
  default     = ["api", "audit", "authenticator"]
}

variable "node_instance_types" {
  type        = list(string)
  description = "Instance types for the managed node group"
  default     = ["t3.medium"]
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "node_min_size" {
  type    = number
  default = 1
}

variable "node_max_size" {
  type    = number
  default = 4
}

variable "tags" {
  type    = map(string)
  default = {}
}
