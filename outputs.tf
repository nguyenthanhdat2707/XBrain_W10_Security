output "aws_region" {
  description = "AWS region used by this lab."
  value       = var.aws_region
}

output "sample_bucket_name" {
  description = "S3 bucket that stores the intentionally seeded lab files."
  value       = aws_s3_bucket.sensitive_data_lab.id
}

output "sample_object_keys" {
  description = "Object keys that Macie scans in the lab bucket."
  value       = sort(keys(local.sample_files))
}

output "macie_job_id" {
  description = "Amazon Macie classification job ID."
  value       = aws_macie2_classification_job.s3_sensitive_data_audit.id
}

output "macie_job_name" {
  description = "Amazon Macie classification job name."
  value       = aws_macie2_classification_job.s3_sensitive_data_audit.name
}

output "sns_topic_arn" {
  description = "SNS topic that receives Macie finding events."
  value       = aws_sns_topic.macie_findings.arn
}

output "eventbridge_rule_name" {
  description = "EventBridge rule that matches Amazon Macie findings."
  value       = aws_cloudwatch_event_rule.macie_finding_events.name
}

output "macie_console_jobs_url" {
  description = "AWS Console page for Macie jobs in the selected region."
  value       = "https://${var.aws_region}.console.aws.amazon.com/macie/home?region=${var.aws_region}#jobs"
}
