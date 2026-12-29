FROM ghcr.io/jenkinsci/jenkinsfile-runner:jre-21

LABEL Description="Jenkinsfile Runner base image for building PHP projects"

RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip composer php-cli php-curl php-mbstring php-xml php-zip \
    && rm -rf /var/lib/apt/lists/*

# Builds run as root inside the container
ENV COMPOSER_ALLOW_SUPERUSER=1
