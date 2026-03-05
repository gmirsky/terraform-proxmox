locals {
  required_nodes = toset(["pve1", "pve2", "pve3", "pve4", "pve5", "pve6"])
  vm_map         = var.create_vms ? var.vm : {}
}
