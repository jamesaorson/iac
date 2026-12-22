# iac

Personal DigitalOcean and Porkbun DNS infrastructure managed with Terraform.

See [AGENTS.md](AGENTS.md) for coding standards, Makefile rules, and CI conventions.

## Layout

```text
digitalocean/main/   root module provisioning the main Droplet and project
modules/droplet/     reusable Droplet module (VPC, Reserved IP, Cloud Firewall, cloud-init)
bootstrap/           private DigitalOcean Spaces state bucket script and recovery docs
.github/workflows/   check, plan, apply, and CodeQL (actions) workflows
```

## What is deployed

`digitalocean/main/` provisions:

- Dedicated operator SSH key (`~/.ssh/id_jamesaorson_do.pub`)
- DigitalOcean Project (`jamesaorson`)
- Ubuntu 24.04 x64 Droplet (`ursinia`, `s-1vcpu-2gb`, `nyc3`) with monitoring enabled
- Dedicated VPC (`10.200.0.0/20`)
- Static Reserved IP (`prevent_destroy = true`)
- Cloud Firewall allowing inbound TCP `22` (SSH), `80` (HTTP), and `443` (HTTPS), plus explicit outbound TCP/UDP/ICMP
- Porkbun DNS management via `jianyuan/porkbun` (`digitalocean/main/dns.tf`)

Cloud-init creates the non-root sudo user `jamesaorson`, copies the authorized SSH key, disables SSH
password authentication and interactive auth, sets `PermitRootLogin prohibit-password`, and installs
`unattended-upgrades`.

## Getting started

Prerequisites:

```bash
brew install terraform tflint jq make node
npm ci
```

On macOS use `gmake` instead of `make` (macOS ships GNU Make 3.81, and the Makefile requires 3.82+
for `.ONESHELL:`).

### 1. Configure local credentials

Copy `.env.template` to `.env` (gitignored) and populate your DigitalOcean and Porkbun credentials:

```bash
cp .env.template .env
```

See `.env.template` for links and recommended custom PAT scopes. For Porkbun, also enable **API Access**
per domain in Porkbun Domain Management.

### 2. Bootstrap the remote state Space (once)

```bash
gmake bootstrap
gmake bootstrap/doctor
```

See [bootstrap/README.md](bootstrap/README.md) for details and state recovery instructions.

### 3. Plan and verify locally

```bash
gmake init
gmake plan
gmake plan/show
gmake check
```

### 4. Apply through CI

Push or merge to `main`. `.github/workflows/apply.yml` plans and applies in a single job using the
`production` environment secrets (`DIGITALOCEAN_TOKEN`, `SPACES_ACCESS_KEY_ID`,
`SPACES_SECRET_ACCESS_KEY`, `PORKBUN_API_KEY`, and `PORKBUN_SECRET_KEY`).

## Connecting to the Droplet

After `apply.yml` completes, print the outputs and SSH in with the dedicated key:

```bash
gmake init
gmake output
ssh -i ~/.ssh/id_jamesaorson_do jamesaorson@<droplet_public_ip>
```
