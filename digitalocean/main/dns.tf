# Porkbun DNS records and domain settings managed as infrastructure-as-code via jianyuan/porkbun.
#
# Porkbun's 4 built-in apex *.porkbun.com NS records per domain are omitted.
# Porkbun email forwarding rules (schmeide.com, openlxx.org) are intentionally omitted because
# this repository is public and forwarding targets are private email addresses.
#
# Enable "API Access" per domain in Porkbun Domain Management before planning or applying.
locals {
  dns_records = {
    # autobutler.ai (0 custom records)

    # daybreak.dad (5 records)
    "daybreak.dad/@/A/185.199.108.153" = {
      domain  = "daybreak.dad"
      type    = "A"
      content = "185.199.108.153"
      ttl     = 600
    }
    "daybreak.dad/@/A/185.199.109.153" = {
      domain  = "daybreak.dad"
      type    = "A"
      content = "185.199.109.153"
      ttl     = 600
    }
    "daybreak.dad/@/A/185.199.110.153" = {
      domain  = "daybreak.dad"
      type    = "A"
      content = "185.199.110.153"
      ttl     = 600
    }
    "daybreak.dad/@/A/185.199.111.153" = {
      domain  = "daybreak.dad"
      type    = "A"
      content = "185.199.111.153"
      ttl     = 600
    }
    "daybreak.dad/www/ALIAS" = {
      domain    = "daybreak.dad"
      subdomain = "www"
      type      = "ALIAS"
      content   = "jamesaorson.github.io"
      ttl       = 600
    }

    # jamesaorson.net (2 records)
    "jamesaorson.net/@/ALIAS" = {
      domain  = "jamesaorson.net"
      type    = "ALIAS"
      content = "papa.ursinia.net"
      ttl     = 600
    }
    "jamesaorson.net/*/CNAME" = {
      domain    = "jamesaorson.net"
      subdomain = "*"
      type      = "CNAME"
      content   = "papa.ursinia.net"
      ttl       = 600
    }

    # jamesorson.net (2 records)
    "jamesorson.net/@/ALIAS" = {
      domain  = "jamesorson.net"
      type    = "ALIAS"
      content = "papa.ursinia.net"
      ttl     = 600
    }
    "jamesorson.net/*/CNAME" = {
      domain    = "jamesorson.net"
      subdomain = "*"
      type      = "CNAME"
      content   = "papa.ursinia.net"
      ttl       = 600
    }

    # openlxx.org (5 records)
    "openlxx.org/@/A" = {
      domain  = "openlxx.org"
      type    = "A"
      content = "138.197.233.101"
      ttl     = 600
    }
    "openlxx.org/www/A" = {
      domain    = "openlxx.org"
      subdomain = "www"
      type      = "A"
      content   = "138.197.233.101"
      ttl       = 600
    }
    "openlxx.org/@/MX/fwd1.porkbun.com" = {
      domain   = "openlxx.org"
      type     = "MX"
      content  = "fwd1.porkbun.com"
      priority = 10
      ttl      = 600
    }
    "openlxx.org/@/MX/fwd2.porkbun.com" = {
      domain   = "openlxx.org"
      type     = "MX"
      content  = "fwd2.porkbun.com"
      priority = 20
      ttl      = 600
    }
    "openlxx.org/@/TXT/spf" = {
      domain  = "openlxx.org"
      type    = "TXT"
      content = "v=spf1 include:_spf.porkbun.com ~all"
      ttl     = 600
    }

    # openseptuagint.org (2 records)
    "openseptuagint.org/@/ALIAS" = {
      domain  = "openseptuagint.org"
      type    = "ALIAS"
      content = "openlxx.org"
      ttl     = 600
    }
    "openseptuagint.org/www/ALIAS" = {
      domain    = "openseptuagint.org"
      subdomain = "www"
      type      = "ALIAS"
      content   = "www.openlxx.org"
      ttl       = 600
    }

    # poggers.lol (9 records)
    "poggers.lol/frontdoor/A" = {
      domain    = "poggers.lol"
      subdomain = "frontdoor"
      type      = "A"
      content   = "184.23.50.166"
      ttl       = 600
    }
    "poggers.lol/rss/A" = {
      domain    = "poggers.lol"
      subdomain = "rss"
      type      = "A"
      content   = "146.190.0.81"
      ttl       = 600
    }
    "poggers.lol/@/ALIAS" = {
      domain  = "poggers.lol"
      type    = "ALIAS"
      content = "94950.BODIS.COM"
      ttl     = 600
    }
    "poggers.lol/*/CNAME" = {
      domain    = "poggers.lol"
      subdomain = "*"
      type      = "CNAME"
      content   = "94950.BODIS.COM"
      ttl       = 600
    }
    "poggers.lol/hci/CNAME" = {
      domain    = "poggers.lol"
      subdomain = "hci"
      type      = "CNAME"
      content   = "exokomodo.github.io"
      ttl       = 600
    }
    "poggers.lol/lol/CNAME" = {
      domain    = "poggers.lol"
      subdomain = "lol"
      type      = "CNAME"
      content   = "jamesaorson.github.io"
      ttl       = 600
    }
    "poggers.lol/quark/CNAME" = {
      domain    = "poggers.lol"
      subdomain = "quark"
      type      = "CNAME"
      content   = "frontdoor.poggers.lol"
      ttl       = 600
    }
    "poggers.lol/shed/CNAME" = {
      domain    = "poggers.lol"
      subdomain = "shed"
      type      = "CNAME"
      content   = "frontdoor.poggers.lol"
      ttl       = 600
    }
    "poggers.lol/www/CNAME" = {
      domain    = "poggers.lol"
      subdomain = "www"
      type      = "CNAME"
      content   = "exokomodo.github.io"
      ttl       = 600
    }

    # reformer.fyi (3 records)
    "reformer.fyi/@/A" = {
      domain  = "reformer.fyi"
      type    = "A"
      content = "209.38.172.39"
      ttl     = 600
    }
    "reformer.fyi/dev/CNAME" = {
      domain    = "reformer.fyi"
      subdomain = "dev"
      type      = "CNAME"
      content   = "reformer-backend-uigfz.ondigitalocean.app"
      ttl       = 600
    }
    "reformer.fyi/www/CNAME" = {
      domain    = "reformer.fyi"
      subdomain = "www"
      type      = "CNAME"
      content   = "reformer.fyi"
      ttl       = 600
    }

    # saucetree.dev (3 records)
    "saucetree.dev/@/A" = {
      domain  = "saucetree.dev"
      type    = "A"
      content = "209.38.173.226"
      ttl     = 600
    }
    "saucetree.dev/www/CNAME" = {
      domain    = "saucetree.dev"
      subdomain = "www"
      type      = "CNAME"
      content   = "saucetree.dev"
      ttl       = 600
    }
    "saucetree.dev/_acme-challenge/TXT" = {
      domain    = "saucetree.dev"
      subdomain = "_acme-challenge"
      type      = "TXT"
      content   = "rWeAqjjWF3ry9ZSqKHi45fDL0bBFDZu9m5pz3KzSmYY"
      ttl       = 600
    }

    # schmeide.app (6 records)
    "schmeide.app/@/A/185.199.108.153" = {
      domain  = "schmeide.app"
      type    = "A"
      content = "185.199.108.153"
      ttl     = 600
    }
    "schmeide.app/@/A/185.199.109.153" = {
      domain  = "schmeide.app"
      type    = "A"
      content = "185.199.109.153"
      ttl     = 600
    }
    "schmeide.app/@/A/185.199.110.153" = {
      domain  = "schmeide.app"
      type    = "A"
      content = "185.199.110.153"
      ttl     = 600
    }
    "schmeide.app/@/A/185.199.111.153" = {
      domain  = "schmeide.app"
      type    = "A"
      content = "185.199.111.153"
      ttl     = 600
    }
    "schmeide.app/api/A" = {
      domain    = "schmeide.app"
      subdomain = "api"
      type      = "A"
      content   = "74.249.191.146"
      ttl       = 600
    }
    "schmeide.app/www/CNAME" = {
      domain    = "schmeide.app"
      subdomain = "www"
      type      = "CNAME"
      content   = "schmeide.github.io"
      ttl       = 600
    }

    # schmeide.com (16 records)
    "schmeide.com/@/A/185.199.108.153" = {
      domain  = "schmeide.com"
      type    = "A"
      content = "185.199.108.153"
      ttl     = 600
    }
    "schmeide.com/@/A/185.199.109.153" = {
      domain  = "schmeide.com"
      type    = "A"
      content = "185.199.109.153"
      ttl     = 600
    }
    "schmeide.com/@/A/185.199.110.153" = {
      domain  = "schmeide.com"
      type    = "A"
      content = "185.199.110.153"
      ttl     = 600
    }
    "schmeide.com/@/A/185.199.111.153" = {
      domain  = "schmeide.com"
      type    = "A"
      content = "185.199.111.153"
      ttl     = 600
    }
    "schmeide.com/www/CNAME" = {
      domain    = "schmeide.com"
      subdomain = "www"
      type      = "CNAME"
      content   = "schmeide.github.io"
      ttl       = 600
    }
    "schmeide.com/@/MX/fwd1.porkbun.com" = {
      domain   = "schmeide.com"
      type     = "MX"
      content  = "fwd1.porkbun.com"
      priority = 10
      ttl      = 600
    }
    "schmeide.com/@/MX/fwd2.porkbun.com" = {
      domain   = "schmeide.com"
      type     = "MX"
      content  = "fwd2.porkbun.com"
      priority = 20
      ttl      = 600
    }
    "schmeide.com/apps/NS/ns1-01.azure-dns.com" = {
      domain    = "schmeide.com"
      subdomain = "apps"
      type      = "NS"
      content   = "ns1-01.azure-dns.com"
      ttl       = 600
    }
    "schmeide.com/apps/NS/ns2-01.azure-dns.net" = {
      domain    = "schmeide.com"
      subdomain = "apps"
      type      = "NS"
      content   = "ns2-01.azure-dns.net"
      ttl       = 600
    }
    "schmeide.com/apps/NS/ns3-01.azure-dns.org" = {
      domain    = "schmeide.com"
      subdomain = "apps"
      type      = "NS"
      content   = "ns3-01.azure-dns.org"
      ttl       = 600
    }
    "schmeide.com/apps/NS/ns4-01.azure-dns.info" = {
      domain    = "schmeide.com"
      subdomain = "apps"
      type      = "NS"
      content   = "ns4-01.azure-dns.info"
      ttl       = 600
    }
    "schmeide.com/default._domainkey/TXT" = {
      domain    = "schmeide.com"
      subdomain = "default._domainkey"
      type      = "TXT"
      content   = "v=DKIM1; k=rsa; p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCs8x6YaDC9wwKsy839egS8vwH9jkPZ4fwioxZKs2IoQQvAOch1RrJB/yEKYqMQvZPMLafJv3ZXFKxbXb6xdINjWtgIN7XwDQDo+ijEay7QC5OooD5wfBqfa8c81beJisP0InazYlsLRM0y49wq4xiOfrB0EboJjyFV0jk7RVg9LQIDAQAB"
      ttl       = 300
    }
    "schmeide.com/@/TXT/spf" = {
      domain  = "schmeide.com"
      type    = "TXT"
      content = "v=spf1 include:_spf.porkbun.com ~all"
      ttl     = 600
    }
    "schmeide.com/_acme-challenge/TXT/1" = {
      domain    = "schmeide.com"
      subdomain = "_acme-challenge"
      type      = "TXT"
      content   = "oq5mi_dkE-_7kngKUKfAsm20gjkJ-wEQjZYgtQfUfTY"
      ttl       = 600
    }
    "schmeide.com/_acme-challenge/TXT/2" = {
      domain    = "schmeide.com"
      subdomain = "_acme-challenge"
      type      = "TXT"
      content   = "tEJ_-2BisoZ6nxq3tkBSnb6kBFrlUIUNPog-AHtOFgo"
      ttl       = 600
    }
    "schmeide.com/_dmarc/TXT" = {
      domain    = "schmeide.com"
      subdomain = "_dmarc"
      type      = "TXT"
      content   = "v=DMARC1; p=quarantine; rua=mailto:25f8c5e6@mxtoolbox.dmarc-report.com; ruf=mailto:25f8c5e6@forensics.dmarc-report.com; fo=1"
      ttl       = 300
    }

    # ursinia.net (2 records)
    "ursinia.net/@/A" = {
      domain  = "ursinia.net"
      type    = "A"
      content = module.droplet.public_ip_address
      ttl     = 600
    }
    "ursinia.net/www/CNAME" = {
      domain    = "ursinia.net"
      subdomain = "www"
      type      = "CNAME"
      content   = "ursinia.net"
      ttl       = 600
    }
  }
}

resource "porkbun_dns_record" "this" {
  for_each = merge(local.dns_records, var.porkbun_dns_records)

  domain    = each.value.domain
  subdomain = try(each.value.subdomain, null)
  type      = each.value.type
  content   = each.value.content
  ttl       = try(each.value.ttl, null)
  priority  = try(each.value.priority, null)
  notes     = try(each.value.notes, null)
}

# exokomodo.com DNS is no longer managed here. Forget its records from state without destroying
# the live ones. `removed` rejects instance keys, so move them to their own address first.
# These blocks can be deleted once applied.
moved {
  from = porkbun_dns_record.this["exokomodo.com/@/A/185.199.108.153"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/@/A/185.199.108.153"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/@/A/185.199.109.153"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/@/A/185.199.109.153"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/@/A/185.199.110.153"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/@/A/185.199.110.153"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/@/A/185.199.111.153"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/@/A/185.199.111.153"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/drakon/CNAME"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/drakon/CNAME"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/edu/CNAME"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/edu/CNAME"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/komodo-docs/CNAME"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/komodo-docs/CNAME"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/services.edu/CNAME"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/services.edu/CNAME"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/www/CNAME"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/www/CNAME"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/@/TXT/clojars"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/@/TXT/clojars"]
}

moved {
  from = porkbun_dns_record.this["exokomodo.com/_github-pages-challenge-exokomodo/TXT"]
  to   = porkbun_dns_record.exokomodo_com["exokomodo.com/_github-pages-challenge-exokomodo/TXT"]
}

removed {
  from = porkbun_dns_record.exokomodo_com

  lifecycle {
    destroy = false
  }
}

resource "porkbun_domain_nameservers" "daybreak_dad" {
  domain = "daybreak.dad"
  nameservers = [
    "ns-cloud-b1.googledomains.com",
    "ns-cloud-b2.googledomains.com",
    "ns-cloud-b3.googledomains.com",
    "ns-cloud-b4.googledomains.com",
  ]
}

# Porkbun cleared daybreak.dad's stale DS 11446 when updateNs ran, and its old
# Google Domains nameservers return REFUSED. Forget from state without recreating.
removed {
  from = porkbun_dnssec_record.daybreak_dad

  lifecycle {
    destroy = false
  }
}

resource "porkbun_url_forward" "schmeide_com" {
  domain        = "schmeide.com"
  location      = "http://schmeide-com.l.ink"
  type          = "temporary"
  redirect_type = "302"
  include_path  = false
  wildcard      = true
}
