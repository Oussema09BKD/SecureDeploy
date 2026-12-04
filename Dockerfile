FROM eclipse-temurin:21-jre

WORKDIR /app

# Run the service as an unprivileged user inside the container.
RUN useradd --system --uid 10001 --create-home appuser
COPY --chown=appuser:appuser target/securedeploy-0.0.1-SNAPSHOT.jar /app/app.jar

USER appuser
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
