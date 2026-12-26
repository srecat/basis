# Infrastructure Inventory

## Hosts
- gate: 10.10.20.1
- dmz: 10.10.20.2
- lan: 10.10.20.3
- k3sm: 10.10.20.30
- k3sw1: 10.10.20.31
- k3sw2: 10.10.20.32
- admin: 127.0.1.1

## Open Ports (nmap, quick)
Starting Nmap 7.80 ( https://nmap.org ) at 2026-12-26 07:27 UTC
Nmap scan report for gate (10.10.20.1)
Host is up (0.00039s latency).
Not shown: 97 closed ports
PORT     STATE SERVICE
22/tcp   open  ssh
80/tcp   open  http
9100/tcp open  jetdirect

Nmap scan report for dmz (10.10.20.2)
Host is up (0.00093s latency).
Not shown: 97 closed ports
PORT     STATE SERVICE
22/tcp   open  ssh
80/tcp   open  http
9100/tcp open  jetdirect

Nmap scan report for lan (10.10.20.3)
Host is up (0.00093s latency).
Not shown: 94 closed ports
PORT     STATE SERVICE
22/tcp   open  ssh
53/tcp   open  domain
80/tcp   open  http
139/tcp  open  netbios-ssn
445/tcp  open  microsoft-ds
9100/tcp open  jetdirect

Nmap scan report for k3sm (10.10.20.30)
Host is up (0.0010s latency).
Not shown: 98 closed ports
PORT     STATE SERVICE
22/tcp   open  ssh
9100/tcp open  jetdirect

Nmap scan report for k3sw1 (10.10.20.31)
Host is up (0.0010s latency).
Not shown: 98 closed ports
PORT     STATE SERVICE
22/tcp   open  ssh
9100/tcp open  jetdirect

Nmap scan report for k3sw2 (10.10.20.32)
Host is up (0.0011s latency).
Not shown: 98 closed ports
PORT     STATE SERVICE
22/tcp   open  ssh
9100/tcp open  jetdirect

Nmap scan report for admin (10.10.20.100)
Host is up (0.0010s latency).
Not shown: 97 closed ports
PORT     STATE SERVICE
22/tcp   open  ssh
3000/tcp open  ppp
9100/tcp open  jetdirect

Nmap done: 7 IP addresses (7 hosts up) scanned in 0.11 seconds

## systemd units (admin)
  UNIT                        LOAD   ACTIVE SUB     DESCRIPTION
  containerd.service          loaded active running containerd container runtime
  cron.service                loaded active running Regular background program processing daemon
  dbus.service                loaded active running D-Bus System Message Bus
  docker.service              loaded active running Docker Application Container Engine
  getty@tty1.service          loaded active running Getty on tty1
  irqbalance.service          loaded active running irqbalance daemon
  ModemManager.service        loaded active running Modem Manager
  multipathd.service          loaded active running Device-Mapper Multipath Device Controller
  networkd-dispatcher.service loaded active running Dispatcher daemon for systemd-networkd
  node_exporter.service       loaded active running Prometheus Node Exporter
  packagekit.service          loaded active running PackageKit Daemon
  polkit.service              loaded active running Authorization Manager
  rsyslog.service             loaded active running System Logging Service
  snapd.service               loaded active running Snap Daemon
  ssh.service                 loaded active running OpenBSD Secure Shell server
  systemd-journald.service    loaded active running Journal Service
  systemd-logind.service      loaded active running User Login Management
  systemd-networkd.service    loaded active running Network Configuration
  systemd-resolved.service    loaded active running Network Name Resolution
  systemd-timesyncd.service   loaded active running Network Time Synchronization
  systemd-udevd.service       loaded active running Rule-based Manager for Device Events and Files
  udisks2.service             loaded active running Disk Manager
  unattended-upgrades.service loaded active running Unattended Upgrades Shutdown
  upower.service              loaded active running Daemon for power management
  user@1000.service           loaded active running User Manager for UID 1000
  user@1001.service           loaded active running User Manager for UID 1001
  uuidd.service               loaded active running Daemon for generating UUIDs

LOAD   = Reflects whether the unit definition was properly loaded.

## Docker containers (admin)
NAMES        IMAGE                     STATUS         PORTS
grafana      grafana/grafana:11.1.0    Up 5 days      0.0.0.0:3000->3000/tcp, [::]:3000->3000/tcp
prometheus   prom/prometheus:v2.53.0   Up 9 minutes   0.0.0.0:9090->9090/tcp, [::]:9090->9090/tcp

## Users with sudo
sudo:x:27:kura,cat

## Monitoring targets
10.10.20.3:9100 up
10.10.20.30:9100 up
10.10.20.31:9100 up
10.10.20.32:9100 up
10.10.20.100:9100 up
10.10.20.1:9100 up
10.10.20.2:9100 up
