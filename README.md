# terraform-aws-modules

Small, forkable Terraform modules for an AWS VPC and a single application instance.

The root module composes them. Copy `modules/vpc` or `modules/ec2` into another repo, or fork this one and extend it. MIT licensed.

## What you get

- VPC with DNS support, one public subnet, an internet gateway, and a default route
- Amazon Linux 2023 instance with IMDSv2 required and an encrypted root volume
- App port `8080` open only to the VPC CIDR (not the internet)
- S3 backend stub plus DynamoDB-style locking config under `envs/`

## Use the root stack

```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

To apply, copy `envs/dev/backend.hcl` to a real state bucket and run:

```bash
terraform init -backend-config=envs/dev/backend.hcl
terraform plan
```

## Module interface

`modules/vpc`

| Input | Required | Notes |
| --- | --- | --- |
| `name` | yes | Name prefix |
| `cidr` | yes | VPC CIDR. Public subnet is `cidrsubnet(cidr, 8, 1)` |
| `az` | no | Defaults to the first available AZ |

Outputs: `vpc_id`, `public_subnet_id`.

`modules/ec2`

| Input | Required | Default | Notes |
| --- | --- | --- | --- |
| `name` | yes | | Name tag |
| `subnet_id` | yes | | |
| `vpc_id` | yes | | |
| `instance_type` | no | `t3.micro` | |
| `app_port` | no | `8080` | |
| `ingress_cidrs` | no | `[]` | Empty keeps the port closed |

Outputs: `instance_id`, `security_group_id`.

## Not in this repo yet

Private subnets, NAT, and a second AZ. Those are the next changes if you want to open a pull request.
