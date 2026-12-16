# Lab 39: Ansible Basics

## Цель
Установить Ansible на `admin`, настроить inventory и запустить первый playbook для управления всеми серверами.

## Архитектура
- **Control Node:** `admin` (10.10.10.100 / 10.10.20.100)
- **Managed Nodes:** `gate` (10.10.20.1), `dmz` (10.10.20.2), `lan` (10.10.20.3)
- **Транспорт:** SSH по ключу `ed25519`

## Что было сделано
1. Установлен Ansible на `admin`.
2. Создан `inventory.ini` со списком серверов и параметрами подключения.
3. Проверена связь через `ansible -i inventory.ini all -m ping` — все три сервера вернули `pong`.
4. Написан `site.yml`, который выполняет `uptime` и создаёт `/tmp/ansible_test.txt` на каждом сервере.
5. Плейбук успешно выполнен командой `ansible-playbook -i inventory.ini site.yml`.

## Как запустить
```bash
cd ~/basis/labs/39-ansible-basics
ansible -i inventory.ini all -m ping
ansible-playbook -i inventory.ini site.yml
Проверка
bash
./verify.sh
