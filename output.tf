output "ssh_command" {
  description = "SSH command to connect to the VM"
  value       = "gcloud compute ssh --zone \"${google_compute_instance.default.zone}\" \"${google_compute_instance.default.name}\" --ssh-key-file ~/.ssh/google_compute_engine"
}

