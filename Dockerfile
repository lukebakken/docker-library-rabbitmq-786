ARG RABBITMQ_DOCKER_TAG=rabbitmq:4-management-alpine

FROM ${RABBITMQ_DOCKER_TAG}

COPY --chown=rabbitmq:rabbitmq rabbitmq.conf /etc/rabbitmq/conf.d/10-tls.conf

COPY --chown=rabbitmq:rabbitmq *.pem /etc/rabbitmq/

EXPOSE 4369 5671 5672 15671 15672 15692 25672 35672-35682
