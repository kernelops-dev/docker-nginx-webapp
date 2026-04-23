FROM alpine:3.23.0

# Instalar NGINX y dependencias necesarias
RUN apk add --no-cache nginx 

# Eliminar binarios peligrosos
RUN find / -xdev \( \
    -name 'ssh*' \
    -o -name '*ftp*' \
    -o -name 'telnet*' \
    -o -name 'socat*' \
    -o -name 'netcat*' \
    -o -name 'nc' \
    -o -name 'ping' \
    -o -name 'traceroute*' \
    -o -name 'wget*' \
    -o -name 'nslookup' \
    -o -name 'dig' \
    -o -name 'python*' \
    -o -name 'perl*' \
    -o -name 'ruby*' \
    -o -name 'scp' \
    -o -name 'sftp' \
    -o -name 'rsync' \
    -o -name 'tcpdump' \
    -o -name 'strace' \
    -o -name 'gdb' \
    -o -name 'nmap' \
    -o -name 'arpspoof' \
    -o -name 'ip' \
    -o -name 'arping' \
    -o -name 'systemctl' \
    -o -name 'crontab' \
    -o -name 'vim' \
    -o -name 'nano' \
    -o -name 'tar' \
    -o -name 'gzip' \
    -o -name 'zcat' \
    -o -name 'base64' \
    -o -name 'xxd' \
    -o -name 'ssh-agent' \
    -o -name 'ssh-keygen' \
    -o -name 'curl' -o -name 'curl-config' \
    \) \
    -delete 2>/dev/null || true


# Copiar configuración de NGINX Y APLICACION
COPY site/ /usr/share/nginx/html
COPY default.conf /etc/nginx/http.d/default.conf

# Ajustar permisos
RUN chown -R nginx:nginx \
    /usr/share/nginx/html 
# Cambiar al usuario no root
USER nginx
WORKDIR /usr/share/nginx/html

# Exponer puerto 
EXPOSE 80

# Iniciar NGINX
CMD ["nginx", "-g", "daemon off;"]