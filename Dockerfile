FROM debian:bookworm-slim

ARG SITE_NAME=cybered
ARG APP_USER=mrhatcherstone
ARG APP_GROUP=mrhatcherstonesgroup
ARG REPO_NAME=yandex

COPY ${REPO_NAME}.list /etc/apt/sources.list.d/${REPO_NAME}.list
COPY index.html /tmp/index.html
COPY image.png /tmp/image.png

RUN rm -f /etc/apt/sources.list /etc/apt/sources.list.d/debian.sources \
    && apt-get update \
    && apt-get -y upgrade \
    && apt-get -y install nginx \
    && rm -rf /var/www/* \
    && mkdir -p "/var/www/${SITE_NAME}/img" \
    && cp /tmp/index.html "/var/www/${SITE_NAME}/index.html" \
    && cp /tmp/image.png "/var/www/${SITE_NAME}/img/image.png" \
    && chmod -R 754 "/var/www/${SITE_NAME}" \
    && groupadd "${APP_GROUP}" \
    && useradd -m -s /bin/bash "${APP_USER}" \
    && usermod -aG "${APP_GROUP}" "${APP_USER}" \
    && chown -R "${APP_USER}:${APP_GROUP}" "/var/www/${SITE_NAME}" \
    && sed -i "s#/var/www/html#/var/www/${SITE_NAME}#g" /etc/nginx/sites-enabled/default \
    && grep -n "^user " /etc/nginx/nginx.conf \
    && sed -i "s/^user .*/user ${APP_USER};/" /etc/nginx/nginx.conf \
    && rm -rf /var/lib/apt/lists/* /tmp/index.html /tmp/image.png

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
