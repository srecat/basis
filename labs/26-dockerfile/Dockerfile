# Используем официальный образ Nginx на базе Alpine (он легкий)
FROM nginx:alpine

# Копируем наш index.html в папку, откуда Nginx раздает файлы
COPY index.html /usr/share/nginx/html/index.html

# Открываем порт 80
EXPOSE 80

# Команда по умолчанию
CMD ["nginx", "-g", "daemon off;"]
