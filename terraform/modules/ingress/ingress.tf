resource "kubernetes_ingress_v1" "local_ingress" {
  metadata {
    name = "local-ingress"
    namespace = "dev"
  }

  spec {
    ingress_class_name = "nginx"

    rule {
      host = "myapp.test"

      http {
        path {
          path      = "/"
          path_type = "Prefix"

          backend {
            service {
              name = "frontend-service"

              port {
                number = 80
              }
            }
          }
        }
        path {
          path      = "/api"
          path_type = "Prefix"

          backend {
            service {
              name = "backend-service"

              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
}