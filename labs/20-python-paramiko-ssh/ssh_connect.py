import paramiko
import time

# Настройки подключения
SERVERS = [
    {"host": "10.10.20.1", "user": "cat", "name": "gate"},
    {"host": "10.10.20.2", "user": "cat", "name": "dmz"},
    {"host": "10.10.20.3", "user": "cat", "name": "lan"},
]

# Команда, которую мы будем выполнять
COMMAND = "uptime && df -h /"

def check_server(host, username, server_name):
    print(f"\n=== Подключаемся к {server_name} ({host}) ===")
    
    # Создаем SSH-клиент
    client = paramiko.SSHClient()
    
    # Автоматически добавляем ключ хоста (чтобы не спрашивал про fingerprint)
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    
    try:
        # Подключаемся (используем ключ, который лежит в ~/.ssh/id_ed25519)
        client.connect(
            hostname=host,
            username=username,
            key_filename="/home/cat/.ssh/id_ed25519",
            timeout=5
        )
        
        print(f"✅ Успешно подключились к {server_name}")
        
        # Выполняем команду
        stdin, stdout, stderr = client.exec_command(COMMAND)
        
        # Читаем результат
        output = stdout.read().decode()
        errors = stderr.read().decode()
        
        if output:
            print(f"Результат команды на {server_name}:")
            print(output)
        
        if errors:
            print(f"Ошибки на {server_name}:")
            print(errors)
            
    except paramiko.AuthenticationException:
        print(f"❌ Ошибка аутентификации на {server_name}")
    except paramiko.SSHException as e:
        print(f"❌ Ошибка SSH на {server_name}: {e}")
    except Exception as e:
        print(f"❌ Ошибка подключения к {server_name}: {e}")
    finally:
        # Закрываем соединение
        client.close()

# Основной цикл
if __name__ == "__main__":
    print("=== Проверка серверов через Python Paramiko ===")
    
    for server in SERVERS:
        check_server(server["host"], server["user"], server["name"])
        time.sleep(1) # Небольшая пауза между подключениями

    print("\n✅ Проверка всех серверов завершена!")