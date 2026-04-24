# Terraform Hetzner Nginx HTTPS Lab

Hands-on cloud infrastructure project focused on Terraform, Linux, networking and HTTPS deployment.

![Terraform](https://img.shields.io/badge/IaC-Terraform-blue)
![Cloud](https://img.shields.io/badge/Cloud-Hetzner-orange)
![HTTPS](https://img.shields.io/badge/TLS-Lets_Encrypt-green)

## Overview

This project showcases a complete end-to-end infrastructure lab where I provisioned, secured, and exposed a cloud-hosted Ubuntu web server using Infrastructure as Code principles.

The environment was built on Hetzner Cloud using Terraform, secured with provider-side firewall rules, integrated with Aruba DNS, configured with Nginx, and published securely over HTTPS using Let's Encrypt.

This lab was designed to simulate a realistic small-company staging environment and strengthen practical DevOps / Infrastructure Engineering skills.

---

## Live Environment

Production-style staging environment:

[https://lab.cervelliesplosi.com](https://lab.cervelliesplosi.com)

---

## Core Technologies

- Terraform
- Hetzner Cloud
- Ubuntu 24.04 LTS
- Nginx
- Aruba DNS
- Let's Encrypt / Certbot
- Linux / SSH
- Cloud Firewall Management

---

## Project Goals

- Build infrastructure entirely through code
- Understand Terraform state / plan / apply workflow
- Secure ingress traffic with firewall rules
- Publish service through a custom domain
- Configure HTTPS with automated certificate renewal
- Validate infrastructure across networking, DNS and application layers
- Troubleshoot real-world deployment issues
- Gain practical experience across infrastructure, networking and security layers

---

## Architecture

```text
Local Laptop
   │
   ├── Terraform CLI
   │        │
   │        ▼
   │   Hetzner Cloud API
   │        │
   │        ▼
   │   Ubuntu 24.04 Server
   │        ├── Cloud Firewall
   │        │     ├── TCP 22 (SSH)
   │        │     ├── TCP 80 (HTTP)
   │        │     └── TCP 443 (HTTPS)
   │        │
   │        ├── Nginx Web Server
   │        └── TLS Certificate
   │
   ▼
Aruba DNS
   │
   └── lab.cervelliesplosi.com
```
**Public HTTPS Access:** `lab.cervelliesplosi.com`

---

## What I Implemented

### 1. Provisioned Cloud Infrastructure with Terraform

Provisioned → Secured → Published → Validated

Created a new Ubuntu server on Hetzner Cloud entirely through code.

Terraform workflow used:

- terraform init
- terraform validate
- terraform plan
- terraform apply

Example resource:

```hcl
resource "hcloud_server" "lab" {
  name        = "ce-lab-terraform"
  image       = "ubuntu-24.04"
  server_type = "cpx22"
  location    = "fsn1"
  ssh_keys    = ["terraform-lab"]
}
```
---

### 2. Implemented Provider-Side Firewall Security

Created and attached a cloud firewall using Terraform.

Allowed only required inbound ports:

- 22 → SSH
- 80 → HTTP
- 443 → HTTPS

This mirrors production perimeter security practices.

---

### 3. Secure Remote Administration

Connected using SSH key authentication.

```bash
ssh root@lab.cervelliesplosi.com
```
---

### 4. DNS Integration

Configured Aruba DNS records for a dedicated staging subdomain:

`lab.cervelliesplosi.com`

Implemented:

- A record (IPv4)
- AAAA record (IPv6)

This kept the lab fully separated from the production website.

---

### 5. Web Server Deployment

Installed and configured Nginx on Ubuntu.

Validation steps included:

- systemctl status nginx
- curl localhost
- curl http://lab.cervelliesplosi.com

Deployed a custom landing page.

---

### 6. HTTPS Enablement

Configured TLS with Certbot and Let's Encrypt.

```bash
certbot --nginx -d lab.cervelliesplosi.com
```

Delivered:

- Valid public SSL certificate
- Automatic certificate renewal
- Secure HTTPS endpoint

---

### 7. Real Troubleshooting Experience

During implementation I diagnosed and resolved practical issues such as:

- Terraform resource naming mismatches
- DNS propagation delays
- IPv4 / IPv6 resolution behaviour
- Browser vs CLI connectivity differences
- Firewall validation
- Service listener checks
- TLS deployment workflow

---

## Screenshots

### Terraform Apply

![Terraform Apply](screenshots/terraform-apply.png)

### Hetzner Cloud Resources

![Hetzner Panel](screenshots/hetzner-panel.png)

### Live HTTPS Site

![Live HTTPS Site](screenshots/live-site.png)

### Browser TLS Lock

![TLS Lock Icon](screenshots/https-lock.png)

---

## Key Learnings

- Practical Infrastructure as Code workflow
- Terraform state management and repeatable deployments
- Cloud firewall management
- DNS operations and troubleshooting
- Linux service deployment
- TLS automation
- End-to-end infrastructure validation

---

## Why This Project Matters

This project demonstrates practical capability across multiple infrastructure layers rather than isolated theoretical study.

It shows the ability to provision, secure, troubleshoot and publish a real cloud-hosted service using modern tooling.

This reflects the type of hands-on ownership often required in small engineering teams.

---

## Next Roadmap Labs

- Terraform + Ansible configuration management
- Dockerized application deployment
- CI/CD with GitHub Actions
- Monitoring / Logging integration

---

## Author

Gabriele Ventura 
London, UK

LinkedIn: [Profile](https://www.linkedin.com/in/gabriele-ventura-6b549829b)
GitHub Repo: [terraform-hetzner-nginx-https-lab](https://github.com/gabrieleventura/terraform-hetzner-nginx-https-lab)
