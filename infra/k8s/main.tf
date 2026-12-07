terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
  }
}

# Talks to the cluster exactly like kubectl:
# same kubeconfig file, same context
provider "kubernetes" {
  config_path    = "~/.kube/course-config"
  config_context = "kind-course"
}

resource "kubernetes_namespace_v1" "final" {
  metadata {
    name = "final"
  }
}