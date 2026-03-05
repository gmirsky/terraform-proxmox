provider "proxmox" {
  endpoint = trimsuffix(var.proxmox_endpoint, "/")
  username = var.proxmox_username
  password = var.proxmox_password
  insecure = var.proxmox_tls_insecure
}
