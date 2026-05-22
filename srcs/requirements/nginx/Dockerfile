FROM debian:bookworm-slim

# Instala NGINX y OpenSSL
RUN apt-get update && apt-get install -y \
    nginx \
    openssl \
    && rm -rf /var/lib/apt/lists/*

# Crea directorios necesarios
RUN mkdir -p /etc/nginx/ssl /var/www/html

# Genera un certificado autofirmado
RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/nginx.key \
    -out /etc/nginx/ssl/nginx.crt \
    -subj "/C=ES/ST=AN/L=Malaga/O=42/CN=${DOMAIN_NAME}"

# Copia la configuración de NGINX
COPY conf/nginx.conf /etc/nginx/nginx.conf

EXPOSE 443

# Ejecuta NGINX en foreground
CMD ["nginx", "-g", "daemon off;"]

