FROM postgres:18-alpine

RUN apk add --no-cache  musl-locale_langs musl-locales; echo Asia/Shanghai> /etc/timezone; ln -s /usr/share/zoneinfo/Asia/Shanghai /etc/localtime; sed -i "s/eval 'initdb/eval 'initdb --locale-provider=icu --icu-locale=zh-Hans-x-icu/g" /usr/local/bin/docker-entrypoint.sh

USER postgres

ENV TZ=Asia/Shanghai \
    LANG=zh_CN.utf8 \
    LC_ALL=zh_CN.utf8

LABEL description="postgres 18 w/ icu-locale zh-Hans-x-icu in Alpine"


