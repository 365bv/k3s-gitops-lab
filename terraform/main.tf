terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.6.2"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.12.1"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock" 
}

provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
    insecure = true
  }
}