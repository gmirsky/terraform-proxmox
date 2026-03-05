output "vm_count" {
  description = "Number of VM definitions supplied."
  value       = length(var.vm)
}

output "target_nodes" {
  description = "Sorted unique list of target Proxmox nodes in vm definitions."
  value       = sort(distinct([for v in values(var.vm) : v.proxmox_node_name]))
}

output "downloaded_image_nodes" {
  description = "Nodes where cloud image is downloaded."
  value       = sort(keys(proxmox_virtual_environment_download_file.cloud_image))
}

output "provisioned_vm_ids" {
  description = "VM IDs created by this configuration."
  value       = [for vm in proxmox_virtual_environment_vm.linux : vm.vm_id]
}
