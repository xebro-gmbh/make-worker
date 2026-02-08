ARG XO_PHP_IMAGE=php-base

FROM ${XO_PHP_IMAGE} AS worker

RUN DEBIAN_FRONTEND=noninteractive \
    apt-get update -q \
    && DEBIAN_FRONTEND=noninteractive apt-get install -qq -y \
      supervisor

ADD ./supervisor/supervisord.conf /etc/supervisor/supervisord.conf
ADD ./supervisor/program.d/ /etc/supervisor/program.d/

CMD ["supervisord", "-n", "-c", "/etc/supervisor/supervisord.conf"]
