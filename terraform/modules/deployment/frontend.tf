resource "kubernetes_deployment_v1" "frontend" {
  metadata {
    name = "frontend"
    labels = {
      app = "web-generator-frontend"
    }
    namespace = "dev"
  }

  spec {
    replicas = 3

    selector {
      match_labels = {
        app = "web-generator-frontend"
      }
    }

    template {
      metadata {
        labels = {
          app = "web-generator-frontend"
        }
      }

      spec {
        container {
          image = "my-frontend:latest"
          name  = "web-generator-frontend"
          image_pull_policy = "Never"
          port {
            container_port = 80
          }
        }
      }
    }
  }
}