import re

# Представим, что это лог веб-сервера (Nginx)
log_lines = [
    '192.168.1.10 - - "GET /index.html" 200',
    '10.10.20.5 - - "POST /login" 401',
    '192.168.1.10 - - "GET /admin" 403',
    '8.8.8.8 - - "GET /secret" 500'
]

def parse_logs():
    print("=== Analyzing Logs ===")
    
    # Регулярное выражение для поиска IP-адреса
    # \b - граница слова, \d{1,3} - от 1 до 3 цифр, \. - точка
    ip_pattern = r'\b(?:\d{1,3}\.){3}\d{1,3}\b'
    
    # Регулярное выражение для кода ответа (3 цифры в конце строки)
    status_pattern = r'(\d{3})$'

    for line in log_lines:
        # Ищем IP
        ip_match = re.search(ip_pattern, line)
        # Ищем статус
        status_match = re.search(status_pattern, line)

        if ip_match and status_match:
            ip = ip_match.group()
            status = int(status_match.group(1))

            # Если статус 400 и выше (клиентские и серверные ошибки)
            if status >= 400:
                print(f"⚠️ ERROR {status} from IP: {ip}")
            else:
                print(f"✅ OK {status} from IP: {ip}")

if __name__ == "__main__":
    parse_logs()