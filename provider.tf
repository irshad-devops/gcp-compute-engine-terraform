terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0"
    }
  }
}

provider "google" {
  project     = "devops-lab-123"
  region      = "us-central1"
  zone        = "us-central1-a"
  credentials = file("devops-lab-123-10f44132dc0c.json")
}

