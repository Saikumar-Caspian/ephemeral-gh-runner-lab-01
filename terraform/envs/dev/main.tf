# Root module
# Modules will be wired in the next phase
module "storage" {
  source = "../../modules/storage"

  project_id      = var.project_id
  location        = "US"
  bucket_name     = "ephemeral-gh-runner-logs-${var.project_id}"
  log_bucket_name = "ephemeral-gh-runner-logs-access-${var.project_id}"
}
module "compute" {
  source = "../../modules/compute"

  project_id  = var.project_id
  zone        = var.zone
  vm_name     = "log-uploader-vm-v3"
  bucket_name = module.storage.primary_bucket_name
}
