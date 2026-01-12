resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm" # Download source
  chart            = "argo-cd"                                # Package name
  namespace        = "argocd"
  create_namespace = true
  version          = "5.46.7"


  set {
    name  = "server.insecure"
    value = "true"
  }
}