# Production-ready AWS Full-Stack Deployment Template

This template provides an opinionated, **production-ready** starting point to deploy a full-stack app on AWS using:
- Terraform (provision VPC, ALB, ECS Fargate, ECR, RDS Postgres, Autoscaling, IAM roles)
- Remote state in S3 with DynamoDB locking (bootstrap required)
- GitHub Actions workflow to build/push Docker images to ECR and apply Terraform
- Example frontend/backend Dockerized apps (Node.js)
- Helpful scripts and instructions

**Important**: This is a template — DO NOT run in production without review. Replace placeholders, set secrets, and verify costs and IAM policies.

## Quick start (high-level)
1. Create an S3 bucket and DynamoDB table for Terraform remote state (or use the included `bootstrap_remote_state.sh` to create them with AWS CLI).
2. Set GitHub secrets: `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_REGION`, `ECR_REPO_PREFIX`, `TF_STATE_BUCKET`, `TF_STATE_DDB`, `TF_VAR_db_password`
3. Push this repo to GitHub, open a PR, merge to `main` — GitHub Actions will build images, push to ECR, and apply Terraform.
4. After apply completes, Terraform outputs the ALB DNS name.

## Security & production notes
- Use least-privilege IAM roles for CI/CD (example policy provided).
- Use AWS Secrets Manager or SSM Parameter Store for DB credentials and rotate them regularly.
- Configure backups and snapshots for RDS; set `skip_final_snapshot = false` in production.
- Use ACM for TLS and configure HTTPS listener on ALB.
- Enable logging (ALB access logs, CloudWatch, VPC flow logs) and monitoring/alerts.
