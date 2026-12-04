# SecureDeploy

A minimal Spring Boot application for an end-to-end DevSecOps demonstration.

## Phase 1: Build and test

Prerequisites: Java 21, Maven, Git.

```sh
mvn clean verify
java -jar target/securedeploy-0.0.1-SNAPSHOT.jar
```

Visit http://localhost:8080. The application returns `Welcome to SecureDeploy!`.

## Roadmap

- [x] Spring Boot text endpoint and automated test
- [ ] Docker image and GitHub Actions
- [ ] Gitleaks and Trivy security gates
- [ ] SonarCloud quality gate
- [ ] Prometheus and Grafana monitoring

Future credentials must be stored in GitHub Actions secrets, never committed to the repository.
