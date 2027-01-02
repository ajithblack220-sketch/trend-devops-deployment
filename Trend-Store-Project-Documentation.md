# Trend Store — DevOps Deployment Project

## Project overview

This project demonstrates containerization and CI/CD deployment of the Trend Store application to Amazon EKS, with infrastructure provisioning using Terraform and monitoring using Prometheus and Grafana.

## Repository

- GitHub: https://github.com/ajithblack220-sketch/trend-devops-deployment
- Branch: `main`

## Architecture and tools

- **Infrastructure as Code:** Terraform
- **Cloud platform:** AWS (ap-south-1)
- **Compute and Kubernetes:** Amazon EC2, Amazon EKS
- **Containerization:** Docker
- **Image registry:** Docker Hub (`ajithcloud/trend-app`)
- **CI/CD:** Jenkins
- **Source control:** Git and GitHub
- **Monitoring:** Prometheus, Grafana, Node Exporter, kube-state-metrics

## Infrastructure provisioned with Terraform

Terraform configuration provisions the VPC and public networking, a Jenkins EC2 instance, an Amazon EKS cluster and managed worker node group, IAM roles and policies, EKS access configuration, and an ECR repository.

The successful Terraform apply produced these outputs:

| Resource | Value |
|---|---|
| AWS region | `ap-south-1` |
| EKS cluster | `trend-eks-cluster` |
| EKS node group | `trend-worker-group` |
| Jenkins EC2 instance | `i-024a5196cd9bbb8a1` |
| Jenkins EC2 public IP | `13.207.68.199` |
| ECR repository | `316759592828.dkr.ecr.ap-south-1.amazonaws.com/trend-store` |
| VPC | `vpc-0cb8eea9efab72924` |

## Application deployment and CI/CD

The Jenkins job `Trend-Deployment-Pipeline` is connected to this GitHub repository and executes the pipeline stages:

1. Check out the source from GitHub.
2. Build the Docker image.
3. Push the versioned image and `latest` tag to Docker Hub.
4. Update the Kubernetes deployment in EKS.
5. Wait for the Kubernetes rollout and verify the application pod.

**Verified run:** Jenkins Build **#7** completed with `Finished: SUCCESS`.

The console output confirmed:
- Docker image `ajithcloud/trend-app:7` was deployed.
- Kubernetes deployment `trend-app` rolled out successfully.
- The application pod was `1/1 Running`.

### Jenkins installation note

The Jenkins installation step in the Terraform EC2 user-data script did not complete successfully. The successful CI/CD run was therefore executed using the existing local Jenkins installation, configured with AWS access to the EKS cluster. The pipeline deployment to EKS was verified successfully. This distinction is recorded to accurately reflect the implementation.

## Kubernetes resources

Kubernetes deployment and service manifests are maintained in the project under `Trend/kubernetes/`.

The deployed workload was verified with:
- EKS worker node status: `Ready`
- Application deployment: `trend-app`
- Application pod status: `1/1 Running`

## Monitoring and alerting

Prometheus and Grafana were installed in the existing EKS cluster in the `monitoring` namespace.

Monitoring components:
- Prometheus server
- Prometheus Node Exporter
- kube-state-metrics
- Grafana

The Grafana Prometheus data source was configured, and the **Node Exporter Full** dashboard was imported. The dashboard displayed worker-node CPU, memory, network and disk metrics.

### Alert rule

A Grafana alert rule named `Trend-EKS-High-Memory-Usage` was created with:

- Query: `100 * (1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes))`
- Condition: memory usage above `85`
- Evaluation interval: `1m`
- Current observed state at capture: `Normal`

The contact point selected was `grafana-default-email`. Email delivery requires SMTP configuration and was not independently verified.

## Evidence

Project evidence screenshots are stored in the [`screenshots/`](screenshots/) directory:

1. Terraform deployment outputs and managed resource list
2. Jenkins Build #7 successful console output
3. EKS worker node and application pod status
4. Grafana Node Exporter Full monitoring dashboard
5. Grafana memory alert rule

## Important operational note

AWS resources can incur charges while running. Review and destroy the Terraform-managed infrastructure when the demonstration and evidence collection are complete. Keep the Terraform state and project files safe; do not publish AWS credentials, passwords, tokens, or other secrets in this repository.

## Conclusion

The Trend Store application was successfully built, pushed to Docker Hub and deployed to Amazon EKS through Jenkins Build #7. Prometheus and Grafana monitoring and a memory alert rule were also configured. The Jenkins-on-EC2 user-data installation limitation is documented above.
