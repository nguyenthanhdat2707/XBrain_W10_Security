# W10 Security Lab - Amazon Macie S3 Detection

This Terraform lab creates an AWS environment where Amazon Macie scans an S3 bucket for intentionally seeded sensitive-data patterns and sends findings to an email address through EventBridge and SNS.

## Architecture

```text
Terraform
  -> S3 bucket with sample CSV/TXT objects
  -> Amazon Macie account + one-time classification job
  -> EventBridge rule for Macie Finding events
  -> SNS topic + email subscription
  -> Email alert when findings are published
```

## What This Builds

| Area | Resources |
| --- | --- |
| Storage | Private S3 bucket, public access block, bucket-owner-enforced ownership, AES256 encryption, versioning |
| Test data | Three lab-only objects containing fake PII, credential, and financial patterns |
| Detection | Amazon Macie account and one-time classification job |
| Notification | EventBridge rule, SNS topic policy, SNS email subscription |

## Prerequisites

- Terraform 1.5 or newer
- AWS CLI credentials with permission to manage S3, Macie, EventBridge, and SNS
- An AWS region where Amazon Macie is available, such as `us-east-1`

## Run

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and set `notification_email` to your real email address.

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform apply
```

After `terraform apply`, open your inbox and confirm the SNS subscription email. Macie jobs can take several minutes before findings appear.

Useful checks:

```bash
terraform output sample_bucket_name
terraform output macie_console_jobs_url
aws macie2 list-findings --region "$(terraform output -raw aws_region 2>/dev/null || echo us-east-1)"
```

If the last command does not work, open the Macie console URL from `terraform output macie_console_jobs_url` and review the job/finding screens manually.

## Evidence To Capture

Use `evidence-template.md` for the final report. Recommended screenshots:

- Terraform apply output showing created resources
- S3 bucket with the three uploaded sample objects
- Macie classification job status
- Macie findings page
- SNS confirmation or alert email

## Cleanup

```bash
terraform destroy
```

The bucket uses `force_destroy` by default because this is a short-lived lab. Set `enable_force_destroy = false` if you want destroy to fail when objects still exist.
