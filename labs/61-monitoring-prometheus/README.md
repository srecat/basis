# Lab 61: Prometheus + Node Exporter

## Цель
Собирать метрики с 4 хостов через Node Exporter и Prometheus.

## Что было сделано
1. Node Exporter v1.8.2 установлен на admin, gate, dmz, lan (порт 9100).
2. Prometheus запущен на dmz в Docker (порт 9090).
3. В `prometheus.yml` прописаны 4 таргета.
4. Проверено: все таргеты UP в http://10.10.20.2:9090/targets.
