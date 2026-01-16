resource "digitalocean_project" "takween_dev" {
  name        = "takween-dev"
  purpose     = "Class project / Educational purposes"
  environment = "Development"

  resources = [
    digitalocean_app.dev_backend.urn
  ]
}

