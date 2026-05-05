# Infrastructure as Code
By Abdul Hameed Ansari Mohammed — Site Reliability Engineer | Cloud DevOps Engineer, Atlanta, GA.
## Stack
Terraform, AWS, Modules, S3 state + DynamoDB lock
## How it flows
Modules -> Plan -> Apply -> AWS
## Run / validate
```bash
terraform fmt -check -recursive && terraform init -backend=false && terraform validate
```
## Notes
Production patterns: least-privilege IAM, pinned versions, health checks, rollback by reverting Git.
