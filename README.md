# SecureDeploy

A minimal Spring Boot application for an end-to-end DevSecOps demonstration.

## Phase 1: Build and test

Prerequisites: Java 21, Maven, Git.

```sh
mvn clean verify
java -jar target/securedeploy-0.0.1-SNAPSHOT.jar
```

Visit http://localhost:8080. The application returns `Welcome to SecureDeploy!`.

## Build and run with Docker

Build the application JAR first, then build and start the container:

```sh
mvn --batch-mode clean package
docker build -t securedeploy:local .
docker run --rm -p 8080:8080 securedeploy:local
```

The container runs as an unprivileged user. GitHub Actions scans for secrets with Gitleaks, builds and tests the app, builds and scans the image with Trivy, and checks its HTTP response on pushes and pull requests to `main`. The Trivy JSON report is saved as a workflow artifact.

## Roadmap

- [x] Spring Boot text endpoint and automated test
- [x] Docker image and starter GitHub Actions pipeline
- [x] Gitleaks secret scan
- [x] Trivy container vulnerability scan
- [ ] SonarCloud quality gate
- [ ] Prometheus and Grafana monitoring

Future credentials must be stored in GitHub Actions secrets, never committed to the repository.
