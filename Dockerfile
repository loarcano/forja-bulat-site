FROM nginx:alpine
COPY index.html 404.html /usr/share/nginx/html/
COPY sitemap.xml robots.txt google735280fc62c5668e.html manifest.webmanifest sw.js logo-forja-bulat.png og-image.png icon-192.png icon-512.png icon-maskable-512.png apple-touch-icon.png favicon.ico favicon-32.png /usr/share/nginx/html/
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
