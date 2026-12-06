variable "cluster_name" {
  description = "Name of the EKS cluster."
  type        = string
}

variable "environment" {
  description = "Environment label applied to EKS nodes."
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS control plane and node group."
  type        = string
}

variable "cluster_role_arn" {
  description = "ARN of the EKS control-plane IAM role."
  type        = string
}

variable "node_role_arn" {
  description = "ARN of the EKS worker-node IAM role."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for EKS control plane and worker nodes."
  type        = list(string)
}

variable "node_instance_types" {
  description = "EC2 instance types used by the managed node group."
  type        = list(string)
}

variable "node_min_size" {
  description = "Minimum managed node group size."
  type        = number
}

variable "node_desired_size" {
  description = "Desired managed node group size."
  type        = number
}

variable "node_max_size" {
  description = "Maximum managed node group size."
  type        = number
}

variable "tags" {
  description = "Tags applied to EKS resources."
  type        = map(string)
  default     = {}
}