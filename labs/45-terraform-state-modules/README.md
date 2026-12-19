# Lab 45: Terraform State & Modules

## Цель
Научиться работать с state и модулями в Terraform.

## Что было сделано
1. Создан модуль `modules/hello` с переменными и ресурсом `local_file`.
2. Создан корневой `main.tf`, который подключает модуль.
3. Выполнены `terraform init`, `plan`, `apply`.
4. Проверено: `terraform state list` показывает ресурс модуля.
5. Выполнен `terraform destroy`.

## Важно
- State (`terraform.tfstate`) — это память Terraform. Не удалять вручную.
- Модули позволяют переиспользовать код.
