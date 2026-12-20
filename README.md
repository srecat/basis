# Lab 62: Grafana + Dashboards

## Цель
Поднять Grafana на admin, подключить Prometheus и импортировать дашборд Node Exporter Full.

## Что было сделано
1. Grafana 11.1.0 запущена в Docker на admin (порт 3000).
2. Datasource Prometheus (localhost:9090) подключен через provisioning.
3. Импортирован дашборд ID 1860 (Node Exporter Full).
4. Проверено: графики CPU/RAM/Disk для всех 4 хостов отображаются.
