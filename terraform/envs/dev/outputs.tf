output "primary_bucket_name" {
  description = "Primary GCS bucket used for VM logs"
  value       = module.storage.primary_bucket_name
}

output "log_bucket_name" {
  description = "Access log bucket for GCS"
  value       = module.storage.log_bucket_name
}

output "vm_name" {
  description = "Compute VM name"
  value       = module.compute.vm_name
}
