resource "kubernetes_persistent_volume_claim_v1" "my-pvc" {
  metadata {
    name = "website-claim"
    namespace = "dev"
  }
  spec {
    access_modes = ["ReadWriteMany"]
    resources {
      requests = {
        storage = "5Gi"
      }
    }
    volume_name = "website-volume"
  }
}