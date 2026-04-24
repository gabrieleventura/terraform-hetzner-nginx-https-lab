terraform {
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.45"
    }
  }
}

provider "hcloud" {
  token = var.hcloud_token
}

variable "hcloud_token" {
  type      = string
  sensitive = true
}

resource "hcloud_server" "lab" {
  name        = "ce-lab-terraform"
  image       = "ubuntu-24.04"
  server_type = "cpx22"
  location    = "fsn1"
  ssh_keys    = ["terraform-lab"]

  labels = {
    env  = "lab"
    role = "web"
  }
}

resource "hcloud_firewall" "lab_fw" {
  name = "ce-lab-firewall"

  rule {
    direction = "in"
    protocol  = "tcp"
    port      = "22"
    source_ips = [
      "0.0.0.0/0",
      "::/0"
    ]
  }

  rule {
    direction = "in"
    protocol  = "tcp"
    port      = "80"
    source_ips = [
      "0.0.0.0/0",
      "::/0"
    ]
  }

  rule {
    direction = "in"
    protocol  = "tcp"
    port      = "443"
    source_ips = [
      "0.0.0.0/0",
      "::/0"
    ]
  }
}

resource "hcloud_firewall_attachment" "lab_fw_attach" {
  firewall_id = hcloud_firewall.lab_fw.id
  server_ids  = [hcloud_server.lab.id]
}

output "server_ip" {
  value = hcloud_server.lab.ipv4_address
}
