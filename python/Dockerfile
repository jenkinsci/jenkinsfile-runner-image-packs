FROM ghcr.io/jenkinsci/jenkinsfile-runner:jre-21

LABEL Description="Jenkinsfile Runner base image for building Python and machine learning projects"

RUN apt-get update && apt-get install -y --no-install-recommends git python3 python3-venv && rm -rf /var/lib/apt/lists/*

# The distribution does not allow installing packages with pip outside of a virtual environment
RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"

COPY requirements.txt /opt/venv/requirements.txt
RUN pip install --no-cache-dir -r /opt/venv/requirements.txt
