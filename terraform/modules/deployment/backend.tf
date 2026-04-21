resource "kubernetes_deployment_v1" "backend" {
  metadata {
    name = "app-core"
    labels = {
      app = "web-generator-backend"
    }
    namespace = "dev"
  }

  spec {
    replicas = 3

    selector {
      match_labels = {
        app = "web-generator-backend"
      }
    }

    template {
      metadata {
        labels = {
          app = "web-generator-backend"
        }
      }

      spec {
        volume {
          name = "website-outputs"
          persistent_volume_claim {
            claim_name = "website-claim"
          }
        }
        container {
          image = "web-generator:latest"
          name  = "web-generator-backend"
          image_pull_policy = "Never"
          port {
            container_port = 80
          }
          volume_mount {
            name = "website-outputs"
            mount_path = "/app/outputs"
          }
          env {
            name = "GOOGLE_API_KEY"
            value_from {
              secret_key_ref {
                name = "gcp-api-key"
                key = "password"
              }
            }
          }
        }
      }
    }
  }
}