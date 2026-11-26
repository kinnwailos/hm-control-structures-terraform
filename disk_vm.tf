resource "yandex_compute_disk" "storage" {
  count = var.storage_secondary_disk_count

  name = "${var.storage_vm_name}-disk-${count.index + 1}"
  type = var.vm_disk_type
  size = var.storage_secondary_disk_size
  zone = var.default_zone
}

resource "yandex_compute_instance" "storage" {
  name        = var.storage_vm_name
  hostname    = var.storage_vm_name
  platform_id = var.vm_platform_id
  zone        = var.default_zone

  resources {
    cores         = var.storage_vm_cpu
    memory        = var.storage_vm_ram
    core_fraction = var.vm_core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = var.vm_disk_type
      size     = var.storage_vm_disk_volume
    }
  }

  dynamic "secondary_disk" {
    for_each = { for disk in yandex_compute_disk.storage : disk.name => disk.id }
    content {
      disk_id = secondary_disk.value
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
