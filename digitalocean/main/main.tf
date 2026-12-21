locals {
  # DigitalOcean tags are flat strings restricted to [a-zA-Z0-9:_-] (no slashes or dots).
  tags = distinct(concat(
    [
      "managed-by:terraform",
      "repo:jamesaorson-iac",
      "stack:main",
    ],
    var.tags,
  ))
}

resource "digitalocean_ssh_key" "operator" {
  name       = "jamesaorson-iac-operator"
  public_key = var.operator_ssh_public_key
}

resource "digitalocean_project" "this" {
  name        = var.project_name
  description = "Personal DigitalOcean infrastructure managed by jamesaorson/iac."
  purpose     = "Service or API"
  environment = "Production"

  # DigitalOcean does not allow toggling is_default via the Projects API once a project
  # is marked as the account default.
  lifecycle {
    ignore_changes = [is_default]
  }
}

resource "digitalocean_project_resources" "this" {
  project   = digitalocean_project.this.id
  resources = module.droplet.project_resource_urns
}
