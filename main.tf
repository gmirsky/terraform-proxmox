resource "proxmox_virtual_environment_download_file" "cloud_image" {
  for_each = var.create_vms ? local.required_nodes : toset([])

  content_type        = "iso"
  datastore_id        = var.cloud_image_datastore_id
  node_name           = each.value
  file_name           = var.cloud_image_file_name
  url                 = var.cloud_image_url
  overwrite           = true
  overwrite_unmanaged = true
}

resource "proxmox_virtual_environment_vm" "linux" {
  for_each = local.vm_map

  name            = each.value.vm_name
  vm_id           = each.value.vm_id
  node_name       = each.value.proxmox_node_name
  description     = each.value.vm_description
  tags            = var.proxmox_tags
  keyboard_layout = each.value.keyboard_layout
  scsi_hardware   = "virtio-scsi-single"
  on_boot         = true
  reboot          = each.value.reboot
  started         = true

  operating_system {
    type = each.value.operating_system_type
  }

  agent {
    enabled = true
  }

  cpu {
    architecture = each.value.architecture
    cores        = each.value.cores
    type         = each.value.host_type
  }

  memory {
    dedicated = each.value.memory
  }

  disk {
    datastore_id = var.datastore_id
    interface    = "scsi0"
    file_id      = proxmox_virtual_environment_download_file.cloud_image[each.value.proxmox_node_name].id
    size         = each.value.disk_in_gb
    iothread     = true
  }

  initialization {
    datastore_id = var.datastore_id

    user_account {
      username = var.username
      password = var.password
      keys     = [trimspace(file(var.ssh_public_key_file))]
    }

    ip_config {
      ipv4 {
        address = each.value.ipv4_address
        gateway = each.value.ipv4_gateway
      }
    }

    dns {
      servers = [each.value.ipv4_gateway]
    }
  }

  network_device {
    model   = "virtio"
    bridge  = each.value.network_device_bridge
    enabled = each.value.network_device_enabled
  }

  vga {
    type   = each.value.vga_type
    memory = each.value.vga_memory
  }

  serial_device {
    device = "socket"
  }
}
