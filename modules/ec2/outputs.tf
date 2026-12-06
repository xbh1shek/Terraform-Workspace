output "instance_id" {
  description = "ID of the optional utility instance, or null when disabled."
  value       = try(aws_instance.this[0].id, null)
}