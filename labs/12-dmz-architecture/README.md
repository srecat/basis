# 12-dmz-architecture
# Lab 12: DMZ Architecture (Capstone)

## Архитектура сети
Ниже представлена итоговая схема твоего homelab. 

```mermaid
graph TD
    Internet((Internet))
    MikroTik[MikroTik Router<br>10.10.10.1]
    
    subgraph WAN [Внешняя сеть 10.10.10.0/24]
        Admin[admin<br>10.10.10.100]
    end

    subgraph DMZ_Zone [Изолированная сеть 10.10.20.0/24]
        Gate[gate<br>NAT/Firewall<br>10.10.20.1]
        DMZ[dmz<br>Web/FTP<br>10.10.20.2]
        LAN[lan<br>DNS/Samba<br>10.10.20.3]
    end

    Internet --> MikroTik
    MikroTik --> Admin
    MikroTik --> Gate
    Gate --> DMZ
    Gate --> LAN
    
    Admin -.->|Управление через SSH| Gate
    Admin -.->|Управление через SSH| DMZ
    Admin -.->|Управление через SSH| LAN

    style WAN fill:#f9f,stroke:#333
    style DMZ_Zone fill:#bbf,stroke:#333
