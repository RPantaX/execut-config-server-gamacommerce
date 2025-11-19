# config-service/Dockerfile
FROM openjdk:17-jdk-slim

# Instalar curl para health checks
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY target/config-service-0.0.1-SNAPSHOT.jar config-service.jar

EXPOSE 8888

ENTRYPOINT ["java", "-jar", "config-service.jar"]