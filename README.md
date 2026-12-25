# Trendify – DevOps CI/CD Deployment Project

## Project Overview

This project demonstrates containerization and automated deployment of the Trendify web application using Docker, Docker Hub, Jenkins, and Kubernetes.

The repository contains pre-built static application files in the `dist/` directory. Nginx is used to serve the application inside a Docker container.

## Technology Stack

- Docker
- Docker Hub
- Jenkins
- Git and GitHub
- Kubernetes
- Minikube
- Nginx
- Terraform (AWS infrastructure configuration)

## Project Architecture

1. Application files are maintained in GitHub.
2. Jenkins checks out the repository.
3. Jenkins builds a Docker image.
4. Jenkins pushes the image to Docker Hub.
5. Jenkins updates the Kubernetes deployment.
6. Kubernetes performs a rolling update using two application replicas.

## Docker Configuration

The application is containerized using Nginx.

**Docker image:**

`ajithcloud/trend-app`

**Docker Hub repository:**

https://hub.docker.com/r/ajithcloud/trend-app

Build the image:

```bash
docker build -t ajithcloud/trend-app:latest .
```

Run the container:

```bash
docker run -d --name trend-container -p 3000:80 ajithcloud/trend-app:latest
```

Access the application:

`http://localhost:3000`

## Jenkins CI/CD Pipeline

Jenkins job: `Trend-Deployment-Pipeline`

The Jenkins pipeline performs these stages:

1. Checkout – retrieves the source repository from GitHub.
2. Build Docker Image – builds and tags the application image.
3. Push to Docker Hub – authenticates and pushes the image.
4. Deploy to Kubernetes – updates the Kubernetes deployment and checks rollout status.

Docker Hub credentials are configured in Jenkins using the credential ID `dockerhub-creds`.

## Kubernetes Deployment

The application is deployed locally using Minikube.

**Deployment configuration:**
- Deployment name: `trend-app`
- Replicas: 2
- Container port: 80
- Service type: NodePort
- NodePort: 30082

Kubernetes manifest files:

- `kubernetes/deployment.yaml`
- `kubernetes/service.yaml`

Apply the manifests:

```bash
kubectl apply -f kubernetes/deployment.yaml
kubectl apply -f kubernetes/service.yaml
```

Check deployment:

```bash
kubectl get deployments
kubectl get pods -l app=trend-app
kubectl get services trend-app-service
```

Open the application:

```bash
minikube service trend-app-service
```

## Verification Results

The following results were verified:

- Docker image successfully built.
- Docker image successfully pushed to Docker Hub.
- Jenkins pipeline completed successfully.
- Kubernetes deployment successfully rolled out.
- Two application pods reached Running status.
- Kubernetes deployment showed 2/2 available replicas.
- NodePort service was configured on port 30082.

## Important Infrastructure Note

The Kubernetes deployment demonstrated in this project uses local Minikube.

AWS EKS infrastructure was attempted using Terraform but was cleaned up after the managed node group failed to become healthy. Therefore, this repository does not currently represent a successful AWS EKS deployment or an AWS LoadBalancer deployment.

## Repository Structure

```text
Trend/
├── Dockerfile
├── .dockerignore
├── Jenkinsfile
├── README.md
├── dist/
├── kubernetes/
│   ├── deployment.yaml
│   └── service.yaml
└── terraform/
```

## GitHub Repository

https://github.com/ajithblack220-sketch/trend-devops-deployment

## Project Outcome

Successfully demonstrated an automated CI/CD workflow using Jenkins, Docker, Docker Hub, and Kubernetes (Minikube), including automated image deployment and rolling updates.
