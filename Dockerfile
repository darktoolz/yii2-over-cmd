ARG ALPINE_VERSION=3.24
ARG PHP_VERSION=85
ARG HOME=/app
ARG LANG=C.UTF-8
ARG SOURCE_DATE_EPOCH=0

FROM alpine:${ALPINE_VERSION}
ARG SOURCE_DATE_EPOCH
ARG HOME
ARG LANG
ARG PHP_VERSION
ARG PHP=php${PHP_VERSION}
RUN apk upgrade --no-cache
RUN apk add --no-cache composer ${PHP} ${PHP}-gettext ${PHP}-pecl-yaml bash
RUN mkdir -p /etc/${PHP}/conf.d/
RUN echo 'zend.assertions=1' > /etc/${PHP}/conf.d/asserts.ini
RUN echo 'xdebug.cli_color=1' > /etc/${PHP}/conf.d/xdebug.ini
ADD --exclude=Dockerfile . ${HOME}
WORKDIR ${HOME}
RUN composer install
#RUN composer update -W
