# LoomylooDesigns – Amazon Links (static site on nginx, Coolify-ready)
FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

RUN printf 'server {\n  listen 80;\n  server_name _;\n  root /usr/share/nginx/html;\n  index index.html;\n  location = / { add_header Cache-Control "no-cache"; }\n  location / { try_files $uri $uri/ =404; }\n  gzip on;\n  gzip_types text/html text/css application/javascript image/svg+xml;\n}\n' > /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
