# Servers

## Table of contents
[[_TOC_]]

## archive.archlinux.org

### Services
  - archive (archive.archlinux.org)

## lists.archlinux.org

### Services

  - mailman

## archlinux.org

### Services
  - archweb (Arch's site)

## aur.archlinux.org

### Services
  - aurweb

## bastion.archlinux.org

### Services
  - SSH bastion/jump host for accessing resources which need static incoming IP. The server has a floating IPv4 assigned in Hetzner - see [vault_umea](../misc/vaults/vault_umea.yml). Once a tunnel is setup using `ssh -D1080 root@bastion.archlinux.org` see [FoxyProxy Docs](https://foxyproxy.github.io/browser-extension/src/content/help.html) on how to setup for required domain. Traffic to allow-listed destinations is routed with the floating IP as source address via `additional_routes` in its host_vars.

## bbs.archlinux.org

### Services
  - bbs

## phrik.archlinux.org

### Services
   - phrik (irc bot) users in the phrik group defined in
     the hosts vars and re-used the archusers role. Users
     in the phrik group are allowed to restar the irc bot.

## state.archlinux.org

### Services
  - postgres server for terraform state

## quassel.archlinux.org

### Services
  - quassel core

## matrix.archlinux.org

### Services
  - Matrix homeserver (Synapse)
  - Matrix ↔ IRC bridge

## homedir.archlinux.org

### Services
  - ~/user/ webhost

## accounts.archlinux.org

This server is _special_. It runs keycloak and is central to our unified Arch Linux account management world.
It has an Ansible playbook for the keycloak service but that only installs the package and starts it but it's configured via a secondary Terraform file only for keycloak `keycloak.tf`.
The reason for doing it this way is that Terraform support for Keycloak is much superior and it's declarative too which is great for making sure that no old config remains in the case of config changes.

So to set up this server from scratch, run:

  - `cd tf-stage1`
  - `terraform apply`
  - `cd ../tf-stage2`
  - `terraform import keycloak_realm.master master`
  - `terraform apply`

### Services
  - keycloak

## mirror.pkgbuild.com

### Services
  - Regular mirror, that also serves as a backend for the [Fastly CDN mirror](https://fastly.mirror.pkgbuild.com).

## reproducible.archlinux.org

[Rebuilderd docs](./docs/rebuilderd.md)

### Services
  - Runs a master [rebuilderd](https://reproducible.archlinux.org) instance
    with these workers:
    - repro4.pkgbuild.com (Proxmox VM with 24vCores and 128G RAM - 4 workers)
    - repro5.pkgbuild.com (Scaleway Elastic Metal EM-I220-NVMe - 4 workers)
  - Runs an [arch-img-repro](https://reproducible.archlinux.org/images) instance

## secure-runner1.archlinux.org

### Services
  - GitLab runner

## runner2.archlinux.org

### Services
  - GitLab runner

## mail.archlinux.org

### Services
  - postfix (mail server)
  - rspamd
  - dovecot (imap)

## monitoring.archlinux.org

  Prometheus, Loki and Grafana server which collects performance/metrics and logs from our services and runs alertmanager.

### Services
  - Alertmanager
  - [Grafana](https://monitoring.archlinux.org) and [docs/grafana.md](./docs/grafana.md)
  - Prometheus

## mumble.archlinux.org

### Services
  - Mumble

## dashboards.archlinux.org

Prometheus, and Grafana server which receives selected performance/metrics from monitoring.archlinux.org and make them public accessible.

### Services
  - [Grafana](https://dashboards.archlinux.org) and [docs/grafana.md](./docs/grafana.md)
  - Prometheus

## redirect.archlinux.org

### Services
  - Redirects (nginx redirects)
  - Authoritative DNS server (PowerDNS) for ACME DNS challenges
  - ping

## repos.archlinux.org

### Services
  - repos/sync (repos.archlinux.org)
  - sources (sources.archlinux.org)

## security.archlinux.org

### Services
  - security tracker

## wiki.archlinux.org

### Services
  - archwiki

## md.archlinux.org

  Online collborative markdwown editor for Arch Linux Staff.

### Services
  - [hedgedoc](https://hedgedoc.org/)

## Archive Mirrors

The [Arch Linux Archive](https://archive.archlinux.org) is mirrored to the following dedicated servers to help aid global availability.

### Servers

  - https://umea.archive.pkgbuild.com

## gitlab.archlinux.org

### Services
  - GitLab

## bumpbuddy.archlinux.org

### Services
  - [bumpbuddy](https://gitlab.archlinux.org/archlinux/bumpbuddy)

## buildbtw.archlinux.org

### Services
  - buildbtw production

## buildbtw.archlinux.builders

### Services
  - buildbtw staging

## buildbtw.archlinux.review

### Services
  - buildbtw review apps
## codesearch.archlinux.org

### Services
  - [zoekt](https://codesearch.archlinux.org) code search over Arch Linux package sources

## finance.archlinux.org

### Services
  - finance dashboards
