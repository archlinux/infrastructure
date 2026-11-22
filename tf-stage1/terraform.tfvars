dns_zones = ["archlinux.org", "pkgbuild.com"]
servers = [
  {
    provider = "scaleway"
    zone     = "pl-waw-3"
    fqdn     = "warsaw.mirror.pkgbuild.com"
    type     = "EM-A116X-SSD"
    http3    = true
  }
]
