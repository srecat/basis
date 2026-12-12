import paramiko
import requests
import json

# --- НАСТРОЙКИ ---
SERVERS = [
    {"host": "10.10.20.1", "user": "cat", "name": "gate"},
    {"host": "10.10.20.2", "user": "cat", "name": "dmz"},
    {"host": "10.10.20.3", "user": "cat", "name": "lan"},
]

# Вставь сюда свой токен и chat_id, если хочешь получить сообщение в ТГ
TELEGRAM_TOKEN = "твой_токен_от_BotFather" 
TELEGRAM_CHAT_ID = "твой_chat_id"

SSH_KEY_PATH = "/home/cat/.ssh/id_ed25519"

def get_server_stats(host, username, server_name):
    """Подключается к серверу и собирает статистику"""
    stats = {"name": server_name, "host": host, "status": "OK", "data": ""}
    client = paramiko.SSHClient()
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    
    try:
        client.connect(hostname=host, username=username, key_filename=SSH_KEY_PATH, timeout=5)
        # Собираем данные
        stdin, stdout, stderr = client.exec_command("uptime && echo '---' && df -h / | tail -1")
        output = stdout.read().decode().strip()
        stats["data"] = output
    except Exception as e:
        stats["status"] = f"ERROR ({e})"
    finally:
        client.close()
    return stats

def format_report(all_stats):
    """Форматирует данные в красивый текст"""
    report = "🖥 **Отчет о состоянии серверов** 🖥\n\n"
    for stat in all_stats:
        report += f"🔹 **{stat['name']}** ({stat['host']})\n"
        report += f"Статус: {stat['status']}\n"
        if stat['status'] == "OK":
            report += f"```\n{stat['data']}\n```\n"
        report += "--------------------\n"
    return report

def send_telegram_message(token, chat_id, text):
    """Отправляет сообщение в Telegram"""
    if token == "твой_токен_от_BotFather":
        print("\n[!] Токен Telegram не настроен. Вывод отчета в консоль.")
        print(text)
        return

    url = f"https://api.telegram.org/bot{token}/sendMessage"
    payload = {"chat_id": chat_id, "text": text, "parse_mode": "Markdown"}
    
    try:
        response = requests.post(url, json=payload, timeout=5)
        response.raise_for_status()
        print("✅ Отчет успешно отправлен в Telegram!")
    except Exception as e:
        print(f"❌ Ошибка отправки в Telegram: {e}")

if __name__ == "__main__":
    print("=== Запуск сбора статистики ===")
    results = []
    
    for server in SERVERS:
        print(f"Подключение к {server['name']}...")
        results.append(get_server_stats(server['host'], server['user'], server['name']))
        
    print("=== Формирование отчета ===")
    final_report = format_report(results)
    
    print("=== Отправка отчета ===")
    send_telegram_message(TELEGRAM_TOKEN, TELEGRAM_CHAT_ID, final_report)