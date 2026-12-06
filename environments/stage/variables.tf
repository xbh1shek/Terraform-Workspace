variable "project_name" {
  description = "Short lowercase project identifier used in resource names."
  type        = string
  default     = "platform"
}

variable "environment" {
  description = "Environment name for this root module."
  type        = string

  validation {
    condition     = contains(["test", "stage", "prod"], var.environment)
    error_message = "Environment must be test, stage, or prod."
  }
}

variable "aws_region" {
  description = "AWS region for this environment."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "Non-overlapping VPC CIDR for this environment."
  type        = string
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version supported in the selected region."
  type        = string
}

variable "node_instance_types" {
  description = "EC2 instance types for EKS worker nodes."
  type        = list(string)
}

variable "node_min_size" {
  description = "Minimum EKS node count."
  type        = number
}

variable "node_desired_size" {
  description = "Desired EKS node count."
  type        = number
}

variable "node_max_size" {
  description = "Maximum EKS node count."
  type        = number
}

variable "single_nat_gateway" {
  description = "Use one NAT gateway to reduce environment cost."
  type        = bool
}

variable "utility_instance_enabled" {
  description = "Create the optional private SSM-managed EC2 utility instance."
  type        = bool
  default     = false
}

variable "utility_instance_type" {
  description = "Instance type used when the utility instance is enabled."
  type        = string
  default     = "t3.micro"
}

variable "database_instance_class" {
  description = "RDS PostgreSQL instance class."
  type        = string
}

variable "database_multi_az" {
  description = "Deploy RDS PostgreSQL in multiple Availability Zones."
  type        = bool
}

variable "database_backup_retention_days" {
  description = "RDS automated backup retention period."
  type        = number
}

variable "database_deletion_protection" {
  description = "Protect RDS from accidental deletion."
  type        = bool
}