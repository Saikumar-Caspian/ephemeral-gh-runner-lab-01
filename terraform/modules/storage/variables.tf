variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "location" {
  description = "Bucket location"
  type        = string
  default     = "US"
}

variable "bucket_name" {
  description = "Primary bucket name"
  type        = string
}

variable "log_bucket_name" {
  description = "Access log bucket name"
  type        = string
}
