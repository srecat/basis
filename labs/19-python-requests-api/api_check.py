import requests

print("=== Проверка внешних сервисов через API ===")

# 1. Простой GET-запрос (получаем IP и информацию о нашем соединении)
print("\n-> Запрос к httpbin.org")
try:
    response = requests.get("https://httpbin.org/ip", timeout=5)
    # Проверяем, что сервер ответил успешно (код 200)
    response.raise_for_status() 
    
    # Парсим JSON-ответ
    data = response.json()
    print(f"✅ Наш внешний IP по версии httpbin: {data['origin']}")
except requests.exceptions.RequestException as e:
    print(f"❌ Ошибка запроса: {e}")

# 2. Запрос к GitHub API (получаем информацию о репозитории)
print("\n-> Запрос к GitHub API")
url = "https://api.github.com/repos/srecat/basis"
try:
    response = requests.get(url, timeout=5)
    response.raise_for_status()
    repo_data = response.json()
    
    print(f"✅ Репозиторий: {repo_data['full_name']}")
    print(f"   Звезд: {repo_data['stargazers_count']}")
    print(f"   Язык: {repo_data['language']}")
except requests.exceptions.RequestException as e:
    print(f"❌ Ошибка запроса к GitHub: {e}")

# 3. Проверка статус-кода (например, проверяем, живой ли сайт)
print("\n-> Проверка статус-кода ya.ru")
try:
    response = requests.get("https://ya.ru", timeout=5)
    print(f"✅ Сайт ya.ru вернул код: {response.status_code}")
except requests.exceptions.RequestException as e:
    print(f"❌ Ошибка доступа к ya.ru: {e}")