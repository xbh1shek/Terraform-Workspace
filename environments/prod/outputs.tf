output "eks_cluster_name" {
  description = "EKS cluster name."
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "Private EKS API endpoint."
  value       = module.eks.cluster_endpoint
}

output "vpc_id" {
  description = "Environment VPC ID."
  value       = module.vpc.vpc_id
}

output "s3_bucket_name" {
  description = "Environment application bucket name."
  value       = module.s3.bucket_name
}

output "database_endpoint" {
  description = "Private RDS endpoint."
  value       = module.rds.endpoint
}

output "utility_instance_id" {
  description = "Optional EC2 utility instance ID, or null when disabled."
  value       = module.ec2.instance_id
}