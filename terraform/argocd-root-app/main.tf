resource "kubernetes_manifest" "argocd_root_app" {
  manifest = yamldecode(file("${path.module}/../../argocd/root-app.yaml"))
}