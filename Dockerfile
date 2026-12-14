FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY sitemap.xml robots.txt google735280fc62c5668e.html manifest.webmanifest sw.js logo-forja-bulat.png icon-192.png icon-512.png icon-maskable-512.png apple-touch-icon.png favicon.ico favicon-32.png /usr/share/nginx/html/
RUN mkdir -p /etc/nginx/templates && printf 'server {\n  listen ${PORT};\n  server_name _;\n  root /usr/share/nginx/html;\n  index index.html;\n  location = /manifest.webmanifest { types { } default_type application/manifest+json; }\n  location / { try_files $uri $uri/ /index.html; }\n}\n' > /etc/nginx/templates/default.conf.template
