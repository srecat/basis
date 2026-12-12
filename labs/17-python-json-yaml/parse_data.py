import json
import yaml

def read_json():
    print("=== Reading JSON ===")
    with open("server.json", "r") as file:
        data = json.load(file)
        
    print(f"Server Name: {data['name']}")
    print(f"IP Address: {data['ip']}")
    print(f"Services: {', '.join(data['services'])}")
    return data

def read_yaml():
    print("\n=== Reading YAML ===")
    with open("config.yaml", "r") as file:
        config = yaml.safe_load(file)
        
    print(f"App: {config['app_name']} (v{config['version']})")
    print(f"DB Host: {config['database']['host']}:{config['database']['port']}")
    
    # Меняем значение в словаре
    config['features']['debug_mode'] = True
    print("Changed debug_mode to True")
    
    # Сохраняем обратно в файл
    with open("config_updated.yaml", "w") as file:
        yaml.dump(config, file, default_flow_style=False)
    print("✅ Saved updated config to config_updated.yaml")

if __name__ == "__main__":
    read_json()
    read_yaml()