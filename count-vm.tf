resource "yandex_compute_instance" "web" {
  count = var.web_vm_count

  depends_on = [yandex_compute_instance.db]

  name        = "${var.web_vm_name}-${count.index + 1}"
  hostname    = "${var.web_vm_name}-${count.index + 1}"
  platform_id = var.vm_platform_id
  zone        = var.default_zone

  resources {
    cores         = var.web_vm_cpu
    memory        = var.web_vm_ram
    core_fraction = var.vm_core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = var.vm_disk_type
      size     = var.web_vm_disk_volume
    }
  }

  scheduling_policy {
    preemptible = var.vm_preemptible
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = var.vm_nat
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = local.vm_metadata

  allow_stopping_for_update = true
}
