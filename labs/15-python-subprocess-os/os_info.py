import os

def get_system_info():
    print("=== OS Info ===")
    # Получаем переменные окружения (как $USER или $HOME в Bash)
    print(f"Current User: {os.environ.get('USER', 'unknown')}")
    print(f"Home Directory: {os.environ.get('HOME', 'unknown')}")
    
    # Текущая рабочая директория (как pwd)
    print(f"Current Dir: {os.getcwd()}")
    
    # Создаем директорию, если её нет (аналог mkdir -p)
    test_dir = "/tmp/python_lab15_test"
    if not os.path.exists(test_dir):
        os.makedirs(test_dir)
        print(f"✅ Created directory: {test_dir}")
    else:
        print(f"ℹ️ Directory already exists: {test_dir}")

if __name__ == "__main__":
    get_system_info()