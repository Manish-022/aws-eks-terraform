# AWS EKS Infrastructure Automation using Terraform

## Project Overview

A hands-on DevOps project demonstrating AWS infrastructure
automation, Kubernetes deployment, scaling, rolling updates,
rollback and real-world troubleshooting.

## Technologies

AWS EKS | EC2 | VPC | IAM | Terraform | Kubernetes |
Docker | Nginx | Linux | Git | GitHub

## Architecture

```mermaid
flowchart TD
    A[Management EC2] --> B[Terraform]
    B --> C[AWS VPC]
    B --> D[IAM Roles]
    B --> E[EKS Control Plane]
    C --> F[Public Subnet AZ-1]
    C --> G[Public Subnet AZ-2]
    E --> H[Managed Node Group]
    F --> H
    G --> H
    H --> I[Nginx Deployment]
    I --> J[Pod 1]
    I --> K[Pod 2]
    L[ClusterIP Service] --> J
    L --> K
```

## Infrastructure

- Custom VPC with two public subnets
- Internet Gateway and route table
- EKS cluster and managed node group
- Separate cluster and worker node IAM roles
- Configurable Terraform variables
- Restricted EKS public API access

## Deployment

Configure AWS credentials and copy the example variable file.

```bash
cp terraform.tfvars.example terraform.tfvars
```

Update the public access CIDR with your actual public IP.

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

## Connect to EKS

```bash
aws eks update-kubeconfig --region ap-southeast-2 --name pathnex-eks
kubectl get nodes
kubectl get pods -n kube-system
```

## Deploy Nginx

```bash
kubectl create deployment nginx --image=nginx --replicas=2
kubectl expose deployment nginx --port=80 --type=ClusterIP
kubectl port-forward svc/nginx 8080:80
```

## Scaling and Rollback

```bash
kubectl scale deployment nginx --replicas=3
kubectl set image deployment/nginx nginx=nginx:1.28.0
kubectl rollout status deployment/nginx
kubectl rollout undo deployment/nginx
```

## Practical Troubleshooting

| Issue | Root Cause | Resolution |
|---|---|---|
| NodeCreationFailure | Instance type eligibility | Changed to t3.small |
| IAM AccessDenied | Missing iam:GetRole | Added scoped permission |
| EKS Console Access | Missing access entry | Configured IAM role access |
| ImagePullBackOff | Invalid image tag | Updated container image |
| CrashLoopBackOff | Startup command failure | Checked logs and patched deployment |
| Terraform Destroy Failure | Missing IAM permission | Added ListInstanceProfilesForRole |

## Cleanup

```bash
kubectl delete deployment nginx --ignore-not-found
kubectl delete svc nginx --ignore-not-found
terraform plan -destroy
terraform destroy
terraform state list
```

## Security

- IAM role-based authentication
- Restricted public API access
- Sensitive Terraform files excluded from Git
- Application access using port forwarding and SSH tunneling

## Project Status

Original infrastructure successfully deployed, tested and destroyed.
Updated reusable Terraform configuration validated but not redeployed.

This is a learning project using public subnets, not a production-ready
architecture. AWS resources may incur charges.

## Author

Manish Kumar

Aspiring DevOps Engineer

AWS | Linux | Terraform | Kubernetes | Docker | Git | CI/CD
