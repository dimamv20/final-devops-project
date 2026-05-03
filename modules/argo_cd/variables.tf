variable "namespace" {
  type    = string
  default = "argocd"
}

variable "repo_url" {
  type = string
}

variable "app_path" {
  type = string
}

variable "app_name" {
  type = string
}