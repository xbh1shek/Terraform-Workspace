variable "identifier" {
  description = "Unique RDS DB instance identifier."
  type        = string
}

variable "instance_class" {
  description = "RDS instance class."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for the DB subnet group."
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID for the database security group."
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR allowed to connect to PostgreSQL."
  type        = string
}

variable "multi_az" {
  description = "Whether to deploy the DB instance across multiple AZs."
  type        = bool
  default     = false
}

variable "backup_retention_days" {
  description = "Automated backup retention in days."
  type        = number
  default     = 7
}

variable "deletion_protection" {
  description = "Whether to protect the DB instance from deletion."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to RDS resources."
  type        = map(string)
  default     = {}
}