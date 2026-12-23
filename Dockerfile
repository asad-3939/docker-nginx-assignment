FROM ubuntu:latest

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends nginx \
    && rm -rf /var/lib/apt/lists/* \
    && rm -f /etc/nginx/sites-enabled/default

COPY index.html /usr/share/nginx/html/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

EXPOSE 80

ENTRYPOINT ["nginx", "-g", "daemon off;"]