# Porkbun DNS records managed as infrastructure-as-code via jianyuan/porkbun.
#
# Enable "API Access" per domain in Porkbun Domain Management before planning or applying.
# Existing records can be imported with:
#   terraform import 'porkbun_dns_record.<name>' <record_id>_<domain>_<type>
#
# Add records either through var.porkbun_dns_records or as individual porkbun_dns_record
# resources below (for example, pointing an A record at module.droplet.public_ip_address).
resource "porkbun_dns_record" "this" {
  for_each = var.porkbun_dns_records

  domain    = each.value.domain
  subdomain = each.value.subdomain
  type      = each.value.type
  content   = each.value.content
  ttl       = each.value.ttl
  priority  = each.value.priority
  notes     = each.value.notes
}
