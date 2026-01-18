output "primary_bucket_name" {
  value = google_storage_bucket.primary_bucket.name
}

output "log_bucket_name" {
  value = google_storage_bucket.log_bucket.name
}
