resource "kubernetes_persistent_volume_v1" "my-pv" {
  metadata {
    name = "website-volume"
  }
  spec {
    capacity = {
      storage = "5Gi"
    }
    access_modes = ["ReadWriteMany"]
    persistent_volume_source {
      nfs{
        server = "192.168.50.10"
        path   = "/srv/nfs/website-outputs"
      }
    }
    persistent_volume_reclaim_policy = "Retain"
  }
}