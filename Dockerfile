ARG WORKER_IMAGE_NAME

FROM ${WORKER_IMAGE_NAME} AS worker

RUN DEBIAN_FRONTEND=noninteractive \
    apt-get update -q \
    && apt-get install -qq -y  supervisor

ADD ./supervisor/supervisord.conf /etc/supervisor/supervisord.conf
ADD ./supervisor/program.d/ /etc/supervisor/program.d/

CMD supervisord -n -c /etc/supervisor/supervisord.conf
