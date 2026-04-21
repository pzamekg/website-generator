module "kubernetes_ingress_controller" {
  source = "./modules/ingress_controller"
}

module "kubernetes_namespaces" {
  source = "./modules/namespaces"
}

module "kubernetes_secret" {
  source = "./modules/secret"
}

module "kubernetes_persistent_volume" {
  source = "./modules/persistent_volume"
}

module "kubernetes_deployment" {
  source = "./modules/deployment"
}

module "kubernetes_service" {
  source = "./modules/service"
}

module "kubernetes_ingress" {
  source = "./modules/ingress"
}

