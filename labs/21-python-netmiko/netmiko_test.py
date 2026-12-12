from netmiko import ConnectHandler
import time

# Настройки для подключения к MikroTik
# (Замени 10.10.10.1 на IP твоего MikroTik, а логин/пароль — на свои)
mikrotik = {
    'device_type': 'mikrotik_routeros',
    'host': '10.10.10.1',
    'username': 'admin',      # или root, или твой логин
    'password': 'твой_пароль', # вставь свой пароль
    'port': 22,
    'timeout': 5,
}

print("=== Подключение к MikroTik через Netmiko ===")

try:
    # Устанавливаем соединение
    net_connect = ConnectHandler(**mikrotik)
    
    # Получаем приветственное сообщение
    prompt = net_connect.find_prompt()
    print(f"✅ Успешно подключились! Приглашение: {prompt}")
    
    # Выполняем команду (например, смотрим IP-адреса интерфейсов)
    print("\nВыполняем команду '/ip address print':")
    output = net_connect.send_command('/ip address print')
    print(output)
    
    # Выполняем команду (смотрим маршруты)
    print("\nВыполняем команду '/ip route print':")
    output = net_connect.send_command('/ip route print')
    print(output)
    
    # Закрываем соединение
    net_connect.disconnect()
    print("\n✅ Соединение закрыто.")
    
except Exception as e:
    print(f"❌ Ошибка: {e}")