# devops-pipeline-project
Production-grade Devops pipeline - Linux, AWS, Terraform, Kubernetes
# DevOps Pipeline Project A production-grade DevOps pipeline built from scratch, demonstrating end-to-end automation from code commit to live deployment on AWS.#
# Pipeline overview Developer pushes code → GitHub Actions runs tests → Docker image built → Terraform provisions AWS infra → Kubernetes deploys the app → Prometheus + Grafana monitors everything #
# Tech stack | Layer | Tool | Status | |----------------|-----------------------------|------------| | Scripting | Bash, Python | Done | | Version control| Git, GitHub | Done | | CI/CD | GitHub Actions, Jenkins | In progress| | Containers | Docker, docker-compose | Planned | | Cloud | AWS (EC2, S3, VPC, EKS) | Planned | | IaC | Terraform | Planned | | Config mgmt | Ansible | Planned | | Orchestration | Kubernetes, Helm, ArgoCD | Planned | | Monitoring | Prometheus, Grafana | Planned | #
# What's built so far ### Linux automation scripts (scripts/linux/) - **health-check.sh** — automated system health monitor Checks disk, memory, top processes, network connectivity, and open ports. Runs every hour via cron job. Output: timestamped log file for audit trail. #
# How to run the health check ```bash git clone https://github.com/sunf1999/devops-pipeline-project.git cd devops-pipeline-project chmod +x scripts/linux/health-check.sh ./scripts/linux/health-check.sh ``` #
# Author Your Name — [LinkedIn](https://www.linkedin.com/in/sun-frezi-53b600266/)
