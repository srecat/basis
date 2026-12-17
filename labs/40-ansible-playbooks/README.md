# Lab 40: Ansible Playbooks

## Цель
Написать плейбук, который устанавливает и запускает Nginx на всех серверах (`gate`, `dmz`, `lan`).

## Что было сделано
1. Создан `inventory.ini` со списком серверов.
2. Написан `nginx-playbook.yml` с задачами: update apt, install nginx, start/enable service.
3. Настроен `sudo` без пароля для пользователя `cat` на всех серверах (`/etc/sudoers.d/cat`).
4. Плейбук успешно выполнен.
5. Проверено через `systemctl is-active nginx`.
