Checklist before running:
- Replace placeholder variables in Terraform (project name, region, subnets) if needed.
- Create TF remote state bucket and DDB table, or run bootstrap_remote_state.sh
- Create GitHub secrets: AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, AWS_REGION, ECR_REPO_PREFIX, TF_STATE_BUCKET, TF_STATE_DDB, TF_VAR_db_password
- Optionally: create IAM user for GitHub Actions and attach the provided policy (edit ARNs)