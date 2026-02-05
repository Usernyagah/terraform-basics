terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
      version = "7.18.0"
    }
  }
}

provider "google" {
  project     = "dark-passage-449910-v7"
  region      = "us-central1"
}

resource "google_storage_bucket" "auto-expire" {
  name          = "dark-passage-449910-v7"
  location      = "US"
  force_destroy = true

 lifecycle_rule {
    condition {
      age = 1
    }
    action {
      type = "AbortIncompleteMultipartUpload"
    }
  }
}