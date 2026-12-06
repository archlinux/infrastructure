dns_zones = ["archlinux.org", "pkgbuild.com"]
servers = [
  {
    provider = "scaleway"
    zone     = "pl-waw-3"
    fqdn     = "warsaw.mirror.pkgbuild.com"
    type     = "EM-A116X-SSD"
    http3    = true
  },
  {
    provider = "scaleway"
    zone     = "pl-waw-3"
    fqdn     = "repro5.pkgbuild.com"
    type     = "EM-I220E-NVME"

    public_bandwidth_1gbps = false
  }
]
