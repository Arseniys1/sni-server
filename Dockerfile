FROM nginx:alpine

# Удаляем дефолтные конфиги nginx
RUN rm -rf /etc/nginx/conf.d/*

# Копируем кастомную конфигурацию nginx
COPY nginx.conf /etc/nginx/nginx.conf

# Копируем SSL сертификаты (предполагается, что они будут в той же директории)
COPY ssl/cert.pem /etc/nginx/ssl/cert.pem
COPY ssl/key.pem /etc/nginx/ssl/key.pem

# Копируем статический сайт
COPY html/ /usr/share/nginx/html/

# Создаем директорию для SSL сертификатов
RUN mkdir -p /etc/nginx/ssl

# Открываем порты
EXPOSE 80 7443

CMD ["nginx", "-g", "daemon off;"]