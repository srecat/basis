# Lab 44: Terraform Basics

## Цель
Установить Terraform и написать первый конфиг.

## Что было сделано
1. Terraform установлен через snap (v1.17.3).
2. Провайдер `hashicorp/local` скачан вручную с зеркала Yandex Cloud и положен в `~/.terraform.d/plugins/.../linux_amd64`.
3. Создан `main.tf` с ресурсом `local_file`.
4. Выполнены `terraform init -plugin-dir`, `plan`, `apply`.
5. Проверено: `hello.txt` создан.
6. `terraform destroy` удалил файл.
