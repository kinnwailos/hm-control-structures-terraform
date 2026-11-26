resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/hosts.tftpl", {
    webservers = yandex_compute_instance.web
    databases  = [for vm in var.each_vm : yandex_compute_instance.db[vm.vm_name]]
    storage    = [yandex_compute_instance.storage]
  })

  filename = "${path.module}/${var.ansible_inventory_file}"
}
