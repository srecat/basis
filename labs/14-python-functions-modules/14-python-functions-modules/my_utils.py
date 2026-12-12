# my_utils.py
# Это наш собственный модуль с полезными функциями.

def greet_server(server_name):
    """Возвращает приветствие для сервера."""
    return f"Hello, {server_name}!"

def is_server_in_lan(ip_address):
    """Проверяет, находится ли IP во внутренней сети 10.10.20.x"""
    if ip_address.startswith("10.10.20."):
        return True
    return False