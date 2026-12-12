import subprocess

def check_disk_space():
    print("=== Checking Disk Space ===")
    
    # Запускаем команду 'df -h' (как в Bash) и захватываем вывод
    # capture_output=True означает "перехвати текст", text=True означает "читай как строку, а не байты"
    result = subprocess.run(["df", "-h"], capture_output=True, text=True)
    
    if result.returncode == 0:
        lines = result.stdout.splitlines()
        print(lines[0]) # Выводим заголовок (Filesystem Size Used...)
        
        # Ищем строку с корневым разделом '/'
        for line in lines[1:]:
            if line.endswith(" /"):
                print(line)
                # Берем 5-й столбец (проценты), убираем знак '%'
                usage_percent = line.split()[4].replace('%', '')
                
                if int(usage_percent) > 80:
                    print(f"⚠️ WARNING: Disk usage is high! ({usage_percent}%)")
                else:
                    print(f"✅ Disk usage is OK ({usage_percent}%)")
    else:
        print(f"❌ Error running command: {result.stderr}")

if __name__ == "__main__":
    check_disk_space()