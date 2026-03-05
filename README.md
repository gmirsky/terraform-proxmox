# terraform-proxmox

Terraform project that connects to a Proxmox cluster and provisions six Linux VMs (one per node: `pve1` to `pve6`) using the `bpg/proxmox` provider.

## What this project does

- Downloads the cloud image to the local datastore on each node (`pve1`..`pve6`).
- Provisions six VMs from the downloaded image (`vm1`..`vm6`) based on `vm` map input.
- Enforces exactly six VMs with one VM per required node.
- Configures cloud-init username/password/SSH key and static IPv4 settings.
- Applies provided Proxmox tags.

## Files

- `versions.tf`: Terraform + provider requirements.
- `provider.tf`: Proxmox provider connection settings.
- `variables.tf`: all project inputs and validation.
- `locals.tf`: helper locals and node set.
- `main.tf`: image download + VM resources.
- `outputs.tf`: useful outputs.
- `terraform.tfvars.example`: sample inputs.
- `tests/vm_inputs.tftest.hcl`: Terraform tests.

## Prerequisites

- Terraform `>= 1.6.0`
- Proxmox API reachable from the runner host
- Disk datastore (`datastore_id`) accessible on each node
- File-based datastore (`cloud_image_datastore_id`, e.g. `local`) accessible on each node for image downloads
- SSH key file at `ssh_public_key_file`

## Usage

1. Copy sample variables:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` values.

3. Initialize and validate:

   ```bash
   terraform init
   terraform validate
   ```

4. Review plan and apply:

   ```bash
   terraform plan
   terraform apply
   ```

## Tests

Run:

```bash
terraform test
```

Covers:

- valid six-node VM distribution
- rejection when node distribution is invalid

## Notes

- The user-provided node list included `pve3` twice; this project enforces the intended unique set: `pve1`, `pve2`, `pve3`, `pve4`, `pve5`, `pve6`.
- `cloud_image_datastore_id` must be a file-based storage; block-only storage (for example RBD) cannot be used with `proxmox_virtual_environment_download_file`.
- `terraform.tfvars` is ignored by default to protect credentials.
