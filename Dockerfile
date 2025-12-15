ARG RABBITMQ_DOCKER_TAG=rabbitmq:4-management-alpine

FROM ${RABBITMQ_DOCKER_TAG}

COPY --chown=rabbitmq:rabbitmq rabbitmq.conf /etc/rabbitmq/conf.d/10-tls.conf

COPY --chown=rabbitmq:rabbitmq *.pem /etc/rabbitmq/

RUN set -eux; \
    wget -O /usr/local/bin/rabbitmqadmin \
        https://github.com/rabbitmq/rabbitmqadmin-ng/releases/download/v2.20.0/rabbitmqadmin-2.20.0-x86_64-unknown-linux-musl; \
    chmod 755 /usr/local/bin/rabbitmqadmin

EXPOSE 4369 5671 5672 15671 15672 15692 25672 35672-35682
