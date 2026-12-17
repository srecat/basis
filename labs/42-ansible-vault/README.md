# Lab 42: Ansible Vault

## Цель
Научиться безопасно хранить секреты в Git через `ansible-vault`.

## Что было сделано
1. Создан `secrets.yml` с секретами (db_password, api_key).
2. Файл зашифрован через `ansible-vault encrypt`.
3. Написан `site.yml`, который использует `vars_files` и подставляет секреты.
4. Плейбук запущен с `--ask-vault-pass`.
5. Проверено: зашифрованный файл начинается с `$ANSIBLE_VAULT`.
6. На серверах создан `/tmp/vault_test.txt`.
