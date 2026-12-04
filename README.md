# Kubernetes Application Deployment on AWS EKS using Terraform

A learning project showing the main files used to provision an Amazon EKS cluster with Terraform and deploy a sample Nginx application with Kubernetes.

## Technologies
- AWS
- Terraform
- Amazon EKS
- Kubernetes
- kubectl

## Project structure
```text
02-eks-terraform-kubernetes/
├── terraform/
│   ├── versions.tf
│   ├── variables.tf
│   ├── main.tf
│   └── outputs.tf
└── kubernetes/
    ├── deployment.yaml
    └── service.yaml
```

## Before you start
- Install AWS CLI, Terraform, and kubectl.
- Configure AWS credentials locally using an appropriate IAM identity.
- Ensure your IAM permissions allow the EKS and networking resources in this configuration.
- Review AWS costs before creating resources. EKS and associated infrastructure can incur charges.

## Terraform commands
Run these commands from the `terraform/` directory:
```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

After creation, configure kubectl using the cluster name and region:
```bash
aws eks update-kubeconfig --region <your-region> --name <your-cluster-name>
kubectl get nodes
```

## Deploy the sample application
From the project root:
```bash
kubectl apply -f kubernetes/
kubectl get deployments
kubectl get pods
kubectl get services
```

The service is a LoadBalancer, so AWS may provision a load balancer and incur additional charges. Delete the Kubernetes resources and Terraform infrastructure when finished:
```bash
kubectl delete -f kubernetes/
cd terraform
terraform destroy
```

## Important
The Terraform files are a starter template, not a production-ready EKS module. Review networking, IAM, availability, versions, and cost before applying. Never commit AWS credentials, private keys, or Terraform state files to GitHub.
