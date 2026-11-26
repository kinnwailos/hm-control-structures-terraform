locals {
  ssh_public_key = trimspace(file(pathexpand(var.ssh_public_key_path)))

  vm_metadata = {
    serial-port-enable = "1"
    ssh-keys           = "${var.vm_user}:${local.ssh_public_key}"
  }
}
