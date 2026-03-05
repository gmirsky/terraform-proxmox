mock_provider "proxmox" {}

run "vm_inputs_are_valid" {
  command = plan

  variables {
    create_vms            = false
    proxmox_endpoint      = "https://proxmox.local:8006/"
    proxmox_username      = "root@pam"
    proxmox_password      = "dummy"
    datastore_id          = "cpool1"
    cloud_image_file_name = "rocky_10_latest_generic_cloud.img"
    cloud_image_url       = "https://example.com/rocky.qcow2"
    username              = "gmirsky"
    password              = "dummy"
    ssh_public_key_file   = "/tmp/nonexistent.pub"
    proxmox_tags          = ["linux", "rocky10"]

    vm = {
      vm1 = {
        vm_name                = "vm1"
        vm_id                  = 401
        proxmox_node_name      = "pve1"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.211/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm2 = {
        vm_name                = "vm2"
        vm_id                  = 402
        proxmox_node_name      = "pve2"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.212/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm3 = {
        vm_name                = "vm3"
        vm_id                  = 403
        proxmox_node_name      = "pve3"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.213/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm4 = {
        vm_name                = "vm4"
        vm_id                  = 404
        proxmox_node_name      = "pve4"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.214/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm5 = {
        vm_name                = "vm5"
        vm_id                  = 405
        proxmox_node_name      = "pve5"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.215/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm6 = {
        vm_name                = "vm6"
        vm_id                  = 406
        proxmox_node_name      = "pve6"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.216/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
    }
  }

  assert {
    condition     = output.vm_count == 6
    error_message = "Expected vm_count output to be 6"
  }

  assert {
    condition = (
      length(output.target_nodes) == 6
      && alltrue([
        for n in ["pve1", "pve2", "pve3", "pve4", "pve5", "pve6"] : contains(output.target_nodes, n)
      ])
    )
    error_message = "Expected target_nodes to include pve1..pve6"
  }
}

run "reject_invalid_node_distribution" {
  command = plan

  variables {
    create_vms            = false
    proxmox_endpoint      = "https://proxmox.local:8006/"
    proxmox_username      = "root@pam"
    proxmox_password      = "dummy"
    datastore_id          = "cpool1"
    cloud_image_file_name = "rocky_10_latest_generic_cloud.img"
    cloud_image_url       = "https://example.com/rocky.qcow2"
    username              = "gmirsky"
    password              = "dummy"
    ssh_public_key_file   = "/tmp/nonexistent.pub"
    proxmox_tags          = ["linux", "rocky10"]

    vm = {
      vm1 = {
        vm_name                = "vm1"
        vm_id                  = 401
        proxmox_node_name      = "pve1"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.211/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm2 = {
        vm_name                = "vm2"
        vm_id                  = 402
        proxmox_node_name      = "pve1"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.212/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm3 = {
        vm_name                = "vm3"
        vm_id                  = 403
        proxmox_node_name      = "pve3"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.213/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm4 = {
        vm_name                = "vm4"
        vm_id                  = 404
        proxmox_node_name      = "pve4"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.214/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm5 = {
        vm_name                = "vm5"
        vm_id                  = 405
        proxmox_node_name      = "pve5"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.215/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
      vm6 = {
        vm_name                = "vm6"
        vm_id                  = 406
        proxmox_node_name      = "pve6"
        vm_description         = "Rocky 10 Linux VM"
        ipv4_address           = "192.168.1.216/24"
        ipv4_gateway           = "192.168.1.1"
        architecture           = "x86_64"
        cores                  = 6
        host_type              = "x86-64-v2-AES"
        memory                 = 8192
        keyboard_layout        = "en-us"
        vga_memory             = 16
        vga_type               = "virtio"
        network_device_bridge  = "vmbr0"
        network_device_enabled = true
        operating_system_type  = "l26"
        reboot                 = false
        disk_in_gb             = 75
      }
    }
  }

  expect_failures = [var.vm]
}
