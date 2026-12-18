variable "cluster_name" {
  type        = string
  description = "Target EKS cluster name"
}

variable "enable_metrics_server" {
  type        = bool
  description = "Install the metrics-server EKS add-on"
  default     = true
}

variable "tags" {
  type    = map(string)
  default = {}
}
