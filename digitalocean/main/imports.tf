# Temporary import blocks for existing Porkbun resources.
# Remove this file after Commit 1 applies cleanly and state tracks all 71 imported resources.
locals {
  dns_record_imports = {
    "daybreak.dad/@/A/185.199.108.153"                    = "434872775_daybreak.dad_A"
    "daybreak.dad/@/A/185.199.109.153"                    = "434872781_daybreak.dad_A"
    "daybreak.dad/@/A/185.199.110.153"                    = "434872787_daybreak.dad_A"
    "daybreak.dad/@/A/185.199.111.153"                    = "434872790_daybreak.dad_A"
    "daybreak.dad/www/ALIAS"                              = "434872817_daybreak.dad_ALIAS"
    "exokomodo.com/@/A/185.199.108.153"                   = "377699686_exokomodo.com_A"
    "exokomodo.com/@/A/185.199.109.153"                   = "377699730_exokomodo.com_A"
    "exokomodo.com/@/A/185.199.110.153"                   = "377699743_exokomodo.com_A"
    "exokomodo.com/@/A/185.199.111.153"                   = "377699759_exokomodo.com_A"
    "exokomodo.com/drakon/CNAME"                          = "485556059_exokomodo.com_CNAME"
    "exokomodo.com/edu/CNAME"                             = "377703144_exokomodo.com_CNAME"
    "exokomodo.com/komodo-docs/CNAME"                     = "426886212_exokomodo.com_CNAME"
    "exokomodo.com/services.edu/CNAME"                    = "390727562_exokomodo.com_CNAME"
    "exokomodo.com/www/CNAME"                             = "377700494_exokomodo.com_CNAME"
    "exokomodo.com/@/TXT/clojars"                         = "532631970_exokomodo.com_TXT"
    "exokomodo.com/_github-pages-challenge-exokomodo/TXT" = "377725127_exokomodo.com_TXT"
    "jamesaorson.net/@/ALIAS"                             = "452908524_jamesaorson.net_ALIAS"
    "jamesaorson.net/*/CNAME"                             = "452908628_jamesaorson.net_CNAME"
    "jamesorson.net/@/ALIAS"                              = "452908719_jamesorson.net_ALIAS"
    "jamesorson.net/*/CNAME"                              = "452908694_jamesorson.net_CNAME"
    "openlxx.org/@/A"                                     = "607576431_openlxx.org_A"
    "openlxx.org/www/A"                                   = "607580182_openlxx.org_A"
    "openlxx.org/@/MX/fwd1.porkbun.com"                   = "607576488_openlxx.org_MX"
    "openlxx.org/@/MX/fwd2.porkbun.com"                   = "607576492_openlxx.org_MX"
    "openlxx.org/@/TXT/spf"                               = "607576495_openlxx.org_TXT"
    "openseptuagint.org/@/ALIAS"                          = "607576455_openseptuagint.org_ALIAS"
    "openseptuagint.org/www/ALIAS"                        = "607580242_openseptuagint.org_ALIAS"
    "poggers.lol/frontdoor/A"                             = "590629430_poggers.lol_A"
    "poggers.lol/rss/A"                                   = "570839069_poggers.lol_A"
    "poggers.lol/@/ALIAS"                                 = "451524268_poggers.lol_ALIAS"
    "poggers.lol/*/CNAME"                                 = "451524269_poggers.lol_CNAME"
    "poggers.lol/hci/CNAME"                               = "452896742_poggers.lol_CNAME"
    "poggers.lol/lol/CNAME"                               = "452896745_poggers.lol_CNAME"
    "poggers.lol/quark/CNAME"                             = "590740781_poggers.lol_CNAME"
    "poggers.lol/shed/CNAME"                              = "590741195_poggers.lol_CNAME"
    "poggers.lol/www/CNAME"                               = "452896746_poggers.lol_CNAME"
    "reformer.fyi/@/A"                                    = "421642967_reformer.fyi_A"
    "reformer.fyi/dev/CNAME"                              = "422101413_reformer.fyi_CNAME"
    "reformer.fyi/www/CNAME"                              = "415958670_reformer.fyi_CNAME"
    "saucetree.dev/@/A"                                   = "390769562_saucetree.dev_A"
    "saucetree.dev/www/CNAME"                             = "390769589_saucetree.dev_CNAME"
    "saucetree.dev/_acme-challenge/TXT"                   = "390773181_saucetree.dev_TXT"
    "schmeide.app/@/A/185.199.108.153"                    = "604043578_schmeide.app_A"
    "schmeide.app/@/A/185.199.109.153"                    = "604043603_schmeide.app_A"
    "schmeide.app/@/A/185.199.110.153"                    = "604043628_schmeide.app_A"
    "schmeide.app/@/A/185.199.111.153"                    = "604043651_schmeide.app_A"
    "schmeide.app/api/A"                                  = "604322078_schmeide.app_A"
    "schmeide.app/www/CNAME"                              = "604045408_schmeide.app_CNAME"
    "schmeide.com/@/A/185.199.108.153"                    = "604043435_schmeide.com_A"
    "schmeide.com/@/A/185.199.109.153"                    = "604043457_schmeide.com_A"
    "schmeide.com/@/A/185.199.110.153"                    = "604043476_schmeide.com_A"
    "schmeide.com/@/A/185.199.111.153"                    = "604043488_schmeide.com_A"
    "schmeide.com/www/CNAME"                              = "604045438_schmeide.com_CNAME"
    "schmeide.com/@/MX/fwd1.porkbun.com"                  = "604055549_schmeide.com_MX"
    "schmeide.com/@/MX/fwd2.porkbun.com"                  = "604055559_schmeide.com_MX"
    "schmeide.com/apps/NS/ns1-01.azure-dns.com"           = "604333574_schmeide.com_NS"
    "schmeide.com/apps/NS/ns2-01.azure-dns.net"           = "604333626_schmeide.com_NS"
    "schmeide.com/apps/NS/ns3-01.azure-dns.org"           = "604333641_schmeide.com_NS"
    "schmeide.com/apps/NS/ns4-01.azure-dns.info"          = "604333662_schmeide.com_NS"
    "schmeide.com/default._domainkey/TXT"                 = "604044263_schmeide.com_TXT"
    "schmeide.com/@/TXT/spf"                              = "604055562_schmeide.com_TXT"
    "schmeide.com/_acme-challenge/TXT/1"                  = "603978679_schmeide.com_TXT"
    "schmeide.com/_acme-challenge/TXT/2"                  = "603978681_schmeide.com_TXT"
    "schmeide.com/_dmarc/TXT"                             = "604044282_schmeide.com_TXT"
    "ursinia.net/@/A"                                     = "377343594_ursinia.net_A"
    "ursinia.net/@/A/185.199.109.153"                     = "461792412_ursinia.net_A"
    "ursinia.net/@/A/185.199.110.153"                     = "461792419_ursinia.net_A"
    "ursinia.net/@/A/185.199.111.153"                     = "461792424_ursinia.net_A"
    "ursinia.net/www/CNAME"                               = "461914315_ursinia.net_CNAME"
  }
}

import {
  for_each = local.dns_record_imports
  to       = porkbun_dns_record.this[each.key]
  id       = each.value
}

# DNSSEC
import {
  to = porkbun_dnssec_record.daybreak_dad
  id = "daybreak.dad_11446"
}

# URL forwarding
import {
  to = porkbun_url_forward.schmeide_com
  id = "33361256_schmeide.com"
}
