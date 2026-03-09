resource "google_service_account" "default" {
  account_id   = "devops-lab-123"
  display_name = "Custom SA for VM Instance"
}

resource "google_compute_instance" "default" {
  name         = "my-terrains-instance"
  machine_type = "e2-medium"
  zone         = "us-central1-a"

  tags = ["http-server", "https-server"]

  boot_disk {
    initialize_params {
      image = "projects/centos-cloud/global/images/family/centos-stream-10"
      }
    }
  

  network_interface {
    network = "default"

    access_config {}
  }

  service_account {
    email  = google_service_account.default.email
    scopes = ["cloud-platform"]
  }
}
