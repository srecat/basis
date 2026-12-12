import argparse
import sys
import time

# 1. Создаем парсер аргументов
parser = argparse.ArgumentParser(
    description="Утилита для проверки серверов (симуляция DevOps-скрипта)."
)

# 2. Добавляем аргументы
parser.add_argument(
    "-s", "--server", 
    required=True, 
    help="IP-адрес или имя сервера (например, 10.10.20.1)"
)

parser.add_argument(
    "-c", "--count", 
    type=int, 
    default=3, 
    help="Количество пингов (по умолчанию 3)"
)

parser.add_argument(
    "-v", "--verbose", 
    action="store_true", 
    help="Включить подробный вывод"
)

# 3. Парсим аргументы
args = parser.parse_args()

# 4. Логика скрипта
if args.verbose:
    print(f"[DEBUG] Начинаем проверку сервера: {args.server}")
    print(f"[DEBUG] Количество попыток: {args.count}")

print(f"Пингуем {args.server} ({args.count} раз)...")

for i in range(1, args.count + 1):
    print(f" -> Попытка {i}... OK")
    time.sleep(0.5)

print(f"✅ Сервер {args.server} доступен (это симуляция, реальный пинг не выполняется).")