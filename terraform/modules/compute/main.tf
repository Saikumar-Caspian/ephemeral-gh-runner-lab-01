resource "google_compute_instance" "vm" {
  name         = var.vm_name
  project      = var.project_id
  zone         = var.zone
  machine_type = "e2-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

metadata = {
  startup-script = templatefile("${path.module}/startup.sh", {
    BUCKET_NAME = var.bucket_name
  })
} 
  service_account {
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
}
