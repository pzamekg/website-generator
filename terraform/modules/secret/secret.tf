resource "kubernetes_manifest" "my_app_secret" {
  manifest = yamldecode(file("/tmp/project/sealed-secret.yaml"))
}