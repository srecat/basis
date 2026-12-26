# Extra-02: Docker Swarm Basics

## Цель
Поднять Swarm-кластер (3 ноды), запустить сервис с репликами, проверить масштабирование.

## Стенд
- admin (10.10.20.100) — manager (Leader)
- dmz (10.10.20.2) — worker
- lan (10.10.20.3) — worker

## Шаги
1. `docker swarm init --advertise-addr 10.10.20.100` на admin.
2. `docker swarm join --token <TOKEN> 10.10.20.100:2377` на dmz и lan.
3. `docker service create --name web --replicas 3 -p 8080:80 nginx:alpine`.
4. `docker service scale web=5` → `docker service scale web=3`.
5. `./verify.sh`.

## Проверка
- `docker node ls` — 3 ноды Ready.
- `docker service ls` — web 3/3.
- `curl http://localhost:8080` — nginx.
