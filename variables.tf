variable "proxmox_endpoint" {
  type        = string
  description = "Proxmox API endpoint, for example https://192.168.1.201:8006/."
}

variable "proxmox_username" {
  type        = string
  description = "Proxmox username, for example root@pam."
}

variable "proxmox_password" {
  type        = string
  description = "Proxmox password."
  sensitive   = true
}

variable "proxmox_tls_insecure" {
  type        = bool
  description = "Allow insecure TLS for Proxmox API connection."
  default     = true
}

variable "datastore_id" {
  type        = string
  description = "Datastore where VM disks are stored (can be block storage like RBD)."
}

variable "cloud_image_datastore_id" {
  type        = string
  description = "File-based datastore used to download cloud images (for example local or local-zfs with file content support)."
  default     = "local"
}

variable "cloud_image_file_name" {
  type        = string
  description = "Cloud image filename to store in each node local datastore."
}

variable "cloud_image_url" {
  type        = string
  description = "Cloud image URL to download to each Proxmox node."
}

variable "username" {
  type        = string
  description = "Cloud-init username for each VM."
}

variable "password" {
  type        = string
  description = "Cloud-init password for each VM."
  sensitive   = true
}

variable "ssh_public_key_file" {
  type        = string
  description = "Path to SSH public key file for cloud-init."
}

variable "proxmox_tags" {
  type        = list(string)
  description = "Proxmox tags applied to each VM."
  default     = []
}

variable "create_vms" {
  type        = bool
  description = "Set false for validation/testing runs that should skip VM creation."
  default     = true
}

variable "vm" {
  description = "VM definitions keyed by logical name. Exactly six VMs must target pve1..pve6."
  type = map(object({
    vm_name                = string
    vm_id                  = number
    proxmox_node_name      = string
    vm_description         = string
    ipv4_address           = string
    ipv4_gateway           = string
    architecture           = string
    cores                  = number
    host_type              = string
    memory                 = number
    keyboard_layout        = string
    vga_memory             = number
    vga_type               = string
    network_device_bridge  = string
    network_device_enabled = bool
    operating_system_type  = string
    reboot                 = bool
    disk_in_gb             = number
  }))

  validation {
    condition = (
      length(var.vm) == 6
      && length(setsubtract(toset(["pve1", "pve2", "pve3", "pve4", "pve5", "pve6"]), toset([for v in values(var.vm) : v.proxmox_node_name]))) == 0
      && length(setsubtract(toset([for v in values(var.vm) : v.proxmox_node_name]), toset(["pve1", "pve2", "pve3", "pve4", "pve5", "pve6"]))) == 0
    )
    error_message = "The vm map must define exactly six VMs and distribute one VM to each node: pve1, pve2, pve3, pve4, pve5, pve6."
  }
}
