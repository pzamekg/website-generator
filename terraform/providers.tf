
provider "kubernetes" {
  config_path = "/tmp/project/kubeconfig"
}

provider "helm" {
  kubernetes = {
    config_path = "/tmp/project/kubeconfig"
  }
}