variable "project_id" {
  type        = string
  description = "GCP project ID"
}

variable "zone" {
  type        = string
  description = "GCP zone"
}

variable "vm_name" {
  type        = string
  description = "VM instance name"
}

variable "bucket_name" {
  type        = string
  description = "GCS bucket to upload logs"
}
