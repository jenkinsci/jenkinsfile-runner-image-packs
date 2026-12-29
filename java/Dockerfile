FROM maven:3.9-eclipse-temurin-17 AS maven
FROM gradle:9-jdk17 AS gradle

FROM ghcr.io/jenkinsci/jenkinsfile-runner:jre-21

LABEL Description="Jenkinsfile Runner base image for building Java projects with Maven or Gradle"

RUN apt-get update && apt-get install -y --no-install-recommends git unzip && rm -rf /var/lib/apt/lists/*

# Jenkinsfile Runner itself needs Java 21, so JDK 17 is only exposed to the builds, see jenkins.yaml
COPY --from=maven /opt/java/openjdk /opt/java/jdk-17
COPY --from=maven /usr/share/maven /opt/maven
COPY --from=gradle /opt/gradle /opt/gradle
ENV PATH="/opt/maven/bin:/opt/gradle/bin:${PATH}"

COPY jenkins.yaml /usr/share/jenkins/ref/casc/jenkins.yaml
