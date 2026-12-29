# Trend App – End-to-End DevOps Deployment

## Project Overview

This project demonstrates the end-to-end deployment of the Trend web application using DevOps tools and AWS cloud infrastructure.

The application is containerized using Docker, images are stored in Docker Hub, CI/CD is automated using Jenkins, and the application is deployed to an Amazon EKS Kubernetes cluster.

## Architecture

1. Source code is maintained in GitHub.
2. Jenkins retrieves the source code from GitHub.
3. Docker builds the application image using Nginx.
4. The Docker image is pushed to Docker Hub.
5. Jenkins deploys the updated image to Amazon EKS.
6. Kubernetes manages two application replicas.
7. An AWS Classic Load Balancer exposes the application publicly.

## Technologies Used

- Git and GitHub
- Docker and Docker Hub
- Jenkins
- AWS EC2
- Amazon EKS
- Kubernetes and kubectl
- Terraform
- Nginx
- Linux / Amazon Linux

## Repository Structure

```text
Trend/
├── dist/
│   ├── index.html
│   └── assets/
├── screenshots/
│   ├── Screenshot-1.png
│   ├── Screenshot-2.png
│   ├── Screenshot-3.png
│   ├── Screenshot-4.png
│   ├── Screenshot-5.png
│   ├── Screenshot-6.png
│   ├── Screenshot-7.png
│   ├── Screenshot-8.png
│   ├── Screenshot-9.png
│   ├── Screenshot-10.png
│   └── Screenshot-11.png
├── Dockerfile
├── nginx.conf
├── .dockerignore
├── .gitignore
└── README.md
```

## Docker Configuration

The application is packaged using an Nginx-based Docker image.

Build the image:

```bash
docker build -t trend-app:v1 .
```

Run the container:

```bash
docker run -d --name trend-container -p 3000:80 trend-app:v1
```

Verify the application:

```bash
curl -I http://localhost:3000
```

## Docker Hub

Docker image repository:

https://hub.docker.com/r/ajithcloud/trend-app

Image used in deployment:

```text
ajithcloud/trend-app:3
```

## AWS Infrastructure

The infrastructure was provisioned using Terraform in the AWS Mumbai region (`ap-south-1`).

Resources included:

- Amazon VPC and networking resources
- Amazon EKS cluster
- EKS worker node group
- EC2 instance for Jenkins
- Security groups and IAM permissions
- Kubernetes application LoadBalancer

EKS cluster name:

```text
trend-eks-cluster
```

## Jenkins CI/CD Pipeline

Jenkins was configured to automate the deployment process.

Pipeline stages:

1. Checkout – retrieve the project from GitHub.
2. Build Docker Image – build the application image.
3. Push to Docker Hub – publish the image.
4. Deploy to Kubernetes – update the EKS deployment.
5. Verify Deployment – check rollout status.

**Pipeline result:** Build #3 completed successfully (`Finished: SUCCESS`).

## Kubernetes Deployment

The application was deployed to Amazon EKS with two replicas.

Deployment image:

```text
ajithcloud/trend-app:3
```

Verify the Kubernetes deployment:

```bash
kubectl get deployments
kubectl get pods
kubectl get svc trend-app
kubectl get nodes
```

Expected application status:

- Deployment: 2/2 replicas available
- Pods: 2/2 Running
- Worker node: Ready
- Service: LoadBalancer

## Application URL

The deployed application was accessible through the AWS LoadBalancer:

http://a3aaa70debe874891b5ad42488d672ec-153980206.ap-south-1.elb.amazonaws.com

*Note: The URL is valid only while the associated AWS infrastructure remains active.*

## Project Evidence

Screenshots demonstrating the project implementation and deployment are available in the `screenshots/` folder.

They include:

- GitHub repository and Docker configuration
- Docker Hub image
- Jenkins pipeline execution
- AWS EC2 and EKS status
- Kubernetes nodes and pods
- Kubernetes LoadBalancer service
- AWS LoadBalancer configuration
- Live application

## Project Outcome

Successfully completed the end-to-end DevOps deployment workflow:

- Containerized the web application using Docker.
- Published the Docker image to Docker Hub.
- Provisioned AWS infrastructure using Terraform.
- Configured Jenkins CI/CD automation.
- Deployed the application to Amazon EKS.
- Verified two running Kubernetes application replicas.
- Exposed the application through an AWS LoadBalancer.
- Captured deployment evidence and uploaded it to GitHub.

## GitHub Repository

https://github.com/ajithblack220-sketch/trend-devops-deployment

## Docker Hub Repository

https://hub.docker.com/r/ajithcloud/trend-app
