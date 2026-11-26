# Домашнее задание: управляющие конструкции Terraform

Terraform `~> 1.12.0` (проверено на 1.12.2). Провайдер `yandex-cloud/yandex`.

Аутентификация через ключ сервисного аккаунта `~/.authorized_key.json`. `cloud_id` и `folder_id` задаются в `personal.auto.tfvars` (файл в репозиторий не входит, образец — `personal.auto.tfvars_example`). Все ВМ прерываемые.

## Задание 1

Из стартового проекта подняты сеть `develop`, подсеть в `ru-central1-a` и группа безопасности `example_dynamic`. Входящие и исходящие правила собраны блоками `dynamic` из переменных `security_group_ingress` и `security_group_egress`.

Входящие правила: TCP 22, 80 и 443 с `0.0.0.0/0`.

![Входящие правила группы безопасности example_dynamic](screenshots/security-group-ingress.png)

## Задание 2

`count-vm.tf` создаёт две одинаковые ВМ `web-1` и `web-2` через `count`. Имя считается как `web-${count.index + 1}`, поэтому первая машина не называется `web-0`. Группа безопасности из задания 1 назначается в `network_interface.security_group_ids`.

`for_each-vm.tf` создаёт ВМ баз данных `main` и `replica` из одной переменной `each_vm` типа `list(object)`. У машин разные `cpu`, `ram` и `disk_volume`: у `main` 4 ядра, 4 ГБ ОЗУ и диск 10 ГБ, у `replica` 2 ядра, 2 ГБ ОЗУ и диск 6 ГБ.

Веб-машины создаются после баз данных: у `yandex_compute_instance.web` указан `depends_on = [yandex_compute_instance.db]`.

Публичный ключ читается в `locals.tf` функцией `file` из `~/.ssh/id_rsa.pub` и попадает в `metadata` вместе с `serial-port-enable`, как во втором задании.

## Задание 3

`disk_vm.tf` создаёт три пустых диска по 1 ГБ ресурсом `yandex_compute_disk` и `count`. ВМ `storage` описана одним ресурсом, без `count` и `for_each`. Дополнительные диски подключаются блоком `dynamic "secondary_disk"` с `for_each` по именам дисков.

## Задание 4

`ansible.tf` записывает инвентарь `hosts.ini` через `templatefile` и шаблон `hosts.tftpl`. В шаблон передаются веб-машины, базы данных и `storage`. Цикл в шаблоне не зависит от числа машин в группе.

В каждой строке есть внешний адрес (`nat_ip_address`) и `fqdn`. `hostname` задан у всех ВМ, поэтому FQDN имеет вид `<hostname>.ru-central1.internal`.

```
[webservers]
web-1 ansible_host=89.169.136.50 fqdn=web-1.ru-central1.internal
web-2 ansible_host=89.169.143.236 fqdn=web-2.ru-central1.internal
[databases]
main ansible_host=84.201.157.0 fqdn=main.ru-central1.internal
replica ansible_host=89.169.134.253 fqdn=replica.ru-central1.internal
[storage]
storage ansible_host=89.169.136.42 fqdn=storage.ru-central1.internal
```

![Инвентарь Ansible hosts.ini](screenshots/ansible-inventory.png)
