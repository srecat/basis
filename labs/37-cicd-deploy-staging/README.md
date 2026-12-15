# Lab 37: CD Deploy to Staging

## Цель
Настроить автоматический деплой Docker-образов на сервер `dmz` через SSH.

## Что было сделано
1. Сгенерирован SSH-ключ для GitHub Actions.
2. Публичный ключ добавлен на `dmz`.
3. В GitHub Secrets добавлены SSH_PRIVATE_KEY, SSH_HOST, SSH_USER.
4. В workflow добавлен job `deploy-staging`.
