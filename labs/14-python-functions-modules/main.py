import my_utils

def main():
    print("=== Lab 14: Functions & Modules ===")
    servers = ["gate", "dmz", "lan"]
    print("\n-- Greetings --")
    for srv in servers:
        print(my_utils.greet_server(srv))
        
    print("\n-- IP Check --")
    test_ip = "10.10.20.1"
    if my_utils.is_server_in_lan(test_ip):
        print(f"✅ {test_ip} is inside the LAN")
    else:
        print(f"❌ {test_ip} is outside the LAN")

if __name__ == "__main__":
    main()
