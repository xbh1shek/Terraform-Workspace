variable "enabled" {
  description = "Whether to create the optional private utility instance."
  type        = bool
  default     = false
}

variable "name_prefix" {
  description = "Prefix used for EC2 resource names."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the instance security group."
  type        = string
}

variable "private_subnet_id" {
  description = "Private subnet ID for the instance."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the optional utility instance."
  type        = string
  default     = "t3.micro"
}

variable "tags" {
  description = "Tags applied to EC2 resources."
  type        = map(string)
  default     = {}
}