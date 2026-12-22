variable "region" {
  description = "Default DigitalOcean region slug for all resources."
  type        = string
  default     = "nyc3"
}

variable "project_name" {
  description = "Name of the DigitalOcean Project grouping this stack's resources."
  type        = string
  default     = "jamesaorson"
}

variable "tags" {
  description = "Extra DigitalOcean tags appended to the defaults in main.tf (only letters, digits, colons, hyphens, and underscores)."
  type        = list(string)
  default     = []
}

variable "operator_ssh_public_key" {
  description = "SSH public key registered with DigitalOcean and injected into the Droplet. Public half only."
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDrE5b5Jyy69Dgr6geWgVqNb2uth52j/E2LwmA5ZhcwP jamesaorson@digitalocean"
}

variable "droplet_name" {
  description = "Hostname and resource prefix for the main Droplet."
  type        = string
  default     = "ursinia"
}

variable "droplet_size" {
  description = "DigitalOcean Droplet size slug."
  type        = string
  default     = "s-1vcpu-2gb"
}

variable "droplet_admin_username" {
  description = "Non-root sudo username provisioned by cloud-init on the Droplet."
  type        = string
  default     = "jamesaorson"
}

variable "allowed_ssh_cidrs" {
  description = "Source CIDR blocks permitted to reach TCP port 22 on the Droplet."
  type        = list(string)
  default     = ["0.0.0.0/0", "::/0"]
}

variable "porkbun_dns_records" {
  description = "Map of Porkbun DNS records keyed by a stable identifier. Records can also be declared directly as porkbun_dns_record resources in dns.tf."
  type = map(object({
    domain    = string
    subdomain = optional(string)
    type      = string
    content   = string
    ttl       = optional(number)
    priority  = optional(number)
    notes     = optional(string)
  }))
  default = {}
}
