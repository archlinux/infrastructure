terraform {
  required_providers {
    external = {
      source = "hashicorp/external"
    }
    hcloud = {
      source = "hetznercloud/hcloud"
    }
    minio = {
      source = "aminueza/minio"
    }
    scaleway = {
      source = "scaleway/scaleway"
    }
  }
  required_version = ">= 1.14"
}
