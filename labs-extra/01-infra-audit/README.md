# Extra-01: Infrastructure Audit

## Цель
Провести инвентаризацию инфраструктуры: хосты, порты, сервисы, Docker-контейнеры, пользователи, мониторинг. Зафиксировать в `infra-inventory.md` и схеме Mermaid.

## Что проверяем
- Хосты и IP (10.10.20.0/24)
- Открытые порты (nmap -sV)
- Службы systemd (systemctl list-units)
- Docker-контейнеры (docker ps -a)
- Пользователи с sudo
- Мониторинг (Prometheus targets)

## Запуск
```bash
cd labs-extra/01-infra-audit
./audit.sh
./verify.sh
infra-inventory.md — инвентарь

expected/output.txt — лог проверки
