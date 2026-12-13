# Lab 27: Docker Volumes & Networks

## Цель
Настроить связку Веб-сервер (Nginx) + База данных (PostgreSQL) с использованием Volumes и Networks.

## Что было сделано
1. Создан `docker-compose.yml` с двумя сервисами.
2. Настроена изолированная сеть `backend-net`.
3. Настроен Volume `db_data` для сохранения данных Postgres.
4. Проверен Healthcheck базы данных.
