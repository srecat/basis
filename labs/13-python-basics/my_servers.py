# 1. Список серверов
servers = ["dmz", "lan", "gate", "admin"]
print(f"Все серверы: {servers}")

# 2. Словарь с информацией о сервере
server = {
    "name": "admin",
    "ip": "10.10.10.100",
    "role": "control node"
}

# Выводим данные из словаря
print(f"Главный сервер: {server['name']}")
print(f"Его IP: {server['ip']}")
print(f"Его роль: {server['role']}")

# 3. Цикл for для перебора списка
print("\nПеребираем серверы в цикле:")
for srv in servers:
    print(f"Server: {srv}")