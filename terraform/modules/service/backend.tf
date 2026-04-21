resource "kubernetes_service_v1" "backend_service" {
  metadata {
    name = "backend-service"
    namespace = "dev"
  }
  spec {
    selector = {
      app = "web-generator-backend"
    }
    session_affinity = "ClientIP"
    port {
      port        = 80
      target_port = 80
    }

    type = "ClusterIP"
  }
}