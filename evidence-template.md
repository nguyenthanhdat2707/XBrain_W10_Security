# Evidence Report - Amazon Macie S3 Sensitive Data Lab

## Student / Lab Info

- Name:
- Course / Week:
- Date:
- AWS Region:
- Repository:

## Goal

Deploy a small AWS security lab that stores intentionally unsafe sample files in S3, scans them with Amazon Macie, and sends Macie findings to an email inbox through EventBridge and SNS.

## Architecture

```text
S3 sample bucket
  -> Amazon Macie one-time classification job
  -> Macie Finding event
  -> EventBridge rule
  -> SNS topic
  -> Email subscription
```

## Terraform Resources

| Resource | Purpose |
| --- | --- |
| `aws_s3_bucket.sensitive_data_lab` | Stores sample files for Macie scanning |
| `aws_s3_bucket_public_access_block.sensitive_data_lab` | Blocks public access to the lab bucket |
| `aws_s3_bucket_server_side_encryption_configuration.sensitive_data_lab` | Enables default AES256 encryption |
| `aws_s3_bucket_versioning.sensitive_data_lab` | Enables versioning on the sample bucket |
| `aws_s3_object.seeded_sensitive_file` | Uploads fake PII, credential, and finance samples |
| `aws_macie2_account.lab` | Enables Amazon Macie |
| `aws_macie2_classification_job.s3_sensitive_data_audit` | Runs the one-time sensitive-data scan |
| `aws_cloudwatch_event_rule.macie_finding_events` | Matches Macie finding events |
| `aws_sns_topic.macie_findings` | Receives finding notifications |
| `aws_sns_topic_subscription.email` | Sends notifications to email |

## Screenshots

### 1. Terraform Apply

Add screenshot here:

```text
screenshots/terraform-apply.png
```

### 2. S3 Sample Objects

Add screenshot here:

```text
screenshots/s3-sample-objects.png
```

### 3. Macie Classification Job

Add screenshot here:

```text
screenshots/macie-job.png
```

### 4. Macie Findings

Add screenshot here:

```text
screenshots/macie-findings.png
```

### 5. SNS Email Alert

Add screenshot here:

```text
screenshots/sns-email-alert.png
```

## Result Summary

- The S3 bucket was created with encryption, versioning, and public access blocking.
- Terraform uploaded three sample objects containing lab-only sensitive-data patterns.
- Amazon Macie scanned the bucket and produced findings.
- EventBridge matched the Macie finding event and forwarded it to SNS.
- SNS sent the alert to the configured email subscription after confirmation.

## Cleanup

Run:

```bash
terraform destroy
```

Confirm that the S3 bucket, Macie job, EventBridge rule, and SNS topic were removed.
