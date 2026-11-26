###cloud vars
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

variable "vm_image_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "Image family for yandex_compute_image"
}

variable "vm_platform_id" {
  type        = string
  default     = "standard-v1"
  description = "Compute platform id"
}

variable "vm_core_fraction" {
  type        = number
  default     = 20
  description = "Guaranteed vCPU share, percent"
}

variable "vm_preemptible" {
  type        = bool
  default     = true
  description = "Preemptible VMs to save the grant"
}

variable "vm_nat" {
  type        = bool
  default     = true
  description = "Assign a public IP"
}

variable "vm_disk_type" {
  type        = string
  default     = "network-hdd"
  description = "Boot and secondary disk type"
}

variable "vm_user" {
  type        = string
  default     = "ubuntu"
  description = "SSH user in instance metadata"
}

variable "ssh_public_key_path" {
  type        = string
  default     = "~/.ssh/id_rsa.pub"
  description = "Public SSH key injected into instance metadata"
}

variable "web_vm_count" {
  type        = number
  default     = 2
  description = "Number of identical web VMs created with count"
}

variable "web_vm_name" {
  type        = string
  default     = "web"
  description = "Name prefix. Instances are named web-1, web-2, ..."
}

variable "web_vm_cpu" {
  type    = number
  default = 2
}

variable "web_vm_ram" {
  type    = number
  default = 2
}

variable "web_vm_disk_volume" {
  type        = number
  default     = 5
  description = "Boot disk size, GB. ubuntu-2004-lts minimum is 5 GB"
}

variable "storage_vm_name" {
  type    = string
  default = "storage"
}

variable "storage_vm_cpu" {
  type    = number
  default = 2
}

variable "storage_vm_ram" {
  type    = number
  default = 2
}

variable "storage_vm_disk_volume" {
  type    = number
  default = 5
}

variable "storage_secondary_disk_count" {
  type    = number
  default = 3
}

variable "storage_secondary_disk_size" {
  type        = number
  default     = 1
  description = "Secondary disk size, GB"
}

variable "ansible_inventory_file" {
  type    = string
  default = "hosts.ini"
}
