resource "kubernetes_service_v1" "frontend_service" {
  metadata {
    name = "frontend-service"
    namespace = "dev"
  }
  spec {
    selector = {
      app = "web-generator-frontend"
    }
    session_affinity = "ClientIP"
    port {
      port        = 80
      target_port = 80
    }

    type = "ClusterIP"
  }
}