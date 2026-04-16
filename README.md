# 🚀 AWS EKS Deployment using Terraform

Deploy a production-ready Kubernetes cluster on AWS using Terraform — includes VPC, EKS, managed node groups, and an NGINX app exposed via LoadBalancer.

---

## 🧱 Architecture

```
VPC (10.0.0.0/16)
├── Public Subnet 1 (ap-south-1a)
├── Public Subnet 2 (ap-south-1b)
├── Internet Gateway
├── Route Table
└── EKS Cluster (v1.28)
    └── Managed Node Group (t3.small)
        └── NGINX Deployment → AWS LoadBalancer
```

---

## ⚙️ Tech Stack

| Tool | Purpose |
|------|---------|
| Terraform | Infrastructure as Code |
| AWS EKS | Managed Kubernetes |
| AWS VPC / EC2 / ELB | Networking & Compute |
| kubectl | Kubernetes CLI |
| NGINX | Sample workload |

---

## 📁 Project Structure

```
eks-terraform/
├── main.tf           # VPC + EKS resources
├── variables.tf      # Input variables
├── outputs.tf        # Cluster name & endpoint
├── terraform.tfvars  # Variable values
└── README.md
```

---

## 🚀 Deployment Steps

### Prerequisites

- [Terraform >= 1.3.0](https://developer.hashicorp.com/terraform/install)
- [AWS CLI](https://aws.amazon.com/cli/) configured
- [kubectl](https://kubernetes.io/docs/tasks/tools/) installed

### 1. Configure AWS CLI

```bash
aws configure
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Validate & Plan

```bash
terraform validate
terraform plan
```

### 4. Apply

```bash
terraform apply
```

> Type `yes` when prompted. Takes ~10–15 minutes.

---

## 🔗 Connect to the Cluster

```bash
aws eks update-kubeconfig --region ap-south-1 --name my-eks
```

### Verify nodes are ready

```bash
kubectl get nodes
```

Expected output:

```
NAME                                       STATUS   ROLES    AGE   VERSION
ip-10-0-x-x.ap-south-1.compute.internal   Ready    <none>   2m    v1.28.x
```

---

## 🌐 Deploy NGINX

```bash
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --type=LoadBalancer --port=80
```

### Get the public URL

```bash
kubectl get svc
```

Look for the `EXTERNAL-IP` column. Open it in your browser:

```
http://<external-ip>
```

✅ You should see: **Welcome to nginx!**

---

## ⚠️ Common Issues & Fixes

| Issue | Fix |
|-------|-----|
| Pod stuck in `Pending` | Use `t3.small` instead of `t3.micro` (micro has insufficient memory) |
| `Unauthorized` / auth error | Add `enable_cluster_creator_admin_permissions = true` in EKS module |
| Connection timeout to cluster | Set `cluster_endpoint_public_access = true` |
| Nodes not joining cluster | Verify subnets are in correct VPC and have public IP mapping enabled |

---

## 💀 Cleanup

Destroy all resources to avoid AWS charges:

```bash
terraform destroy
```

---

## 🧠 Key Learnings

- Infrastructure as Code with Terraform modules
- Kubernetes on AWS (EKS) with managed node groups
- Exposing apps via AWS LoadBalancer service
- Debugging real-world infrastructure issues

---

## 🔮 Future Improvements

- [ ] Private subnets + NAT Gateway (production-grade)
- [ ] Ingress Controller + custom domain
- [ ] HTTPS with AWS Certificate Manager (ACM)
- [ ] CI/CD pipeline (GitHub Actions)
- [ ] Helm chart deployments
- [ ] Monitoring stack (Prometheus + Grafana)

---

## 📄 License

MIT — free to use and modify.