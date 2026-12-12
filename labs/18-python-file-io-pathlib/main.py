import os
from pathlib import Path

# 1. Создаем директорию (если её нет)
base_dir = Path("test_env")
base_dir.mkdir(exist_ok=True)
print(f"Директория создана: {base_dir.absolute()}")

# 2. Пишем данные в файл
log_file = base_dir / "app.log"
with open(log_file, "w") as f:
    f.write("2026-12-12 10:00:00 INFO Server started\n")
    f.write("2026-12-12 10:05:00 WARNING Disk usage 80%\n")
print(f"Данные записаны в {log_file}")

# 3. Читаем файл
print("\n=== Чтение файла ===")
with open(log_file, "r") as f:
    for line in f:
        print(line.strip())

# 4. Ищем все .log файлы в директории
print("\n=== Поиск файлов (Pathlib) ===")
for file in base_dir.glob("*.log"):
    print(f"Найден лог: {file.name}, размер: {file.stat().st_size} байт")

# 5. Очистка (удаляем файл)
os.remove(log_file)
print("\nЛог-файл удален.")