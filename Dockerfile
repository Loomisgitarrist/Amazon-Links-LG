# LoomylooDesigns – Amazon Links (static site on nginx, Coolify-ready)
FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

# Coolify's default app port is 3000 — listen on both 80 and 3000.
RUN printf 'server {\n  listen 80;\n  listen 3000;\n  server_name _;\n  root /usr/share/nginx/html;\n  index index.html;\n  location = / { add_header Cache-Control "no-cache"; }\n  location / { try_files $uri $uri/ =404; }\n  gzip on;\n  gzip_types text/html text/css application/javascript image/svg+xml;\n}\n' > /etc/nginx/conf.d/default.conf

EXPOSE 80 3000
CMD ["nginx", "-g", "daemon off;"]
