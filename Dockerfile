# myimage - a small custom Docker image that serves a static page with nginx.
FROM nginx:alpine

LABEL maintainer="Shehroz Samar"
LABEL description="Custom nginx image serving a static page"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://127.0.0.1/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
