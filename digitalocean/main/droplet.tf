module "droplet" {
  source = "../../modules/droplet"

  name                 = var.droplet_name
  region               = var.region
  droplet_size         = var.droplet_size
  admin_username       = var.droplet_admin_username
  ssh_key_fingerprints = [digitalocean_ssh_key.operator.fingerprint]
  allowed_ssh_cidrs    = var.allowed_ssh_cidrs
  tags                 = local.tags
}
