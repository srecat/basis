print("Привет, я изучаю Python!")
print(f"2 + 2 = {2 + 2}")

#!/usr/bin/env python3
# В Python отступы (обычно 4 пробела) 

print("=== Привет, cat! ===")

# 1. Переменные 
car = "porsh the best"
year = 2026
print(f"Машина: {car}, Год: {year}")

# 2. Списки (аналог массивов)
cars = ["bmw", "mers", "lada"]
print(f"\nПервая машина: {cars[0]}")
print(f"Все машины: {cars}")

# 3. Словари 
server = {
    "name": "admin",
    "ip": "10.10.10.100",
    "role": "control node"
}
print(f"\nСервер: {server['name']} с IP {server['ip']}")

# 4. Условия
if server['ip'] == "10.10.10.100":
    print("✅ Это наш admin")
else:
    print("❌ Это не admin")

# 5. Циклы
print("\nСписок серверов:")
for c in cars:
    print(f" - {c}")

# 6. Математика 
print(f"\n10 / 3 = {10 / 3}")