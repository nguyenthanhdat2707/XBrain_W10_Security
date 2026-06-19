data "aws_caller_identity" "current" {}

resource "aws_macie2_account" "lab" {}

resource "aws_macie2_classification_job" "s3_sensitive_data_audit" {
  name        = "${var.project_slug}-${var.environment}-s3-sensitive-data-audit"
  description = "One-time Macie job that scans intentionally seeded lab objects in S3."
  job_type    = "ONE_TIME"

  s3_job_definition {
    bucket_definitions {
      account_id = data.aws_caller_identity.current.account_id
      buckets    = [aws_s3_bucket.sensitive_data_lab.id]
    }
  }

  depends_on = [
    aws_macie2_account.lab,
    aws_s3_object.seeded_sensitive_file,
  ]
}
