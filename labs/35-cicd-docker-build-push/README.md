# Lab 35: CI/CD Docker Build & Push

## Цель
Автоматическая сборка Docker-образа и пуш в Docker Hub при каждом коммите.

## Что было сделано
1. В GitHub Secrets добавлены DOCKER_USERNAME и DOCKER_PASSWORD.
2. В workflow добавлен job `docker-build`.
3. Настроена сборка из `labs/26-dockerfile` и пуш в Docker Hub.
