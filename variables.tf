variable "aws_region" {
  description = "AWS region for the EKS cluster"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "devops-learning-eks"
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version supported in your selected region"
  type        = string
  default     = "1.31"
}
