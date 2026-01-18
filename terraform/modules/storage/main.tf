resource "google_storage_bucket" "log_bucket" {
  name          = var.log_bucket_name
  project       = var.project_id
  location      = var.location
  force_destroy = true

  uniform_bucket_level_access = true
}

resource "google_storage_bucket" "primary_bucket" {
  name          = var.bucket_name
  project       = var.project_id
  location      = var.location
  force_destroy = true

  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  logging {
    log_bucket = google_storage_bucket.log_bucket.name
    log_object_prefix = "access-logs"
  }
}
