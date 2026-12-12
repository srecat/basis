def greet_server(server_name):
    return f"Hello, {server_name}!"

def is_server_in_lan(ip_address):
    if ip_address.startswith("10.10.20."):
        return True
    return False
