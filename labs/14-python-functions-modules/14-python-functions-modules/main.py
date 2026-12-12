# main.py
# Импортируем наш собственный модуль (без .py на конце)
import my_utils

def main():
    print("=== Lab 14: Functions & Modules ===")
    
    servers = ["gate", "dmz", "lan"]
    
    # Используем функцию из модуля my_utils
    print("\n-- Greetings --")
    for srv in servers:
        print(my_utils.greet_server(srv))
        
    # Проверяем IP
    print("\n-- IP Check --")
    test_ip = "10.10.20.1"
    if my_utils.is_server_in_lan(test_ip):
        print(f"✅ {test_ip} is inside the LAN")
    else:
        print(f"❌ {test_ip} is outside the LAN")

# Эта магия нужна, чтобы код запускался только при прямом вызове файла
if __name__ == "__main__":
    main()