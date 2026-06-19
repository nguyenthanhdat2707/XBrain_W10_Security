resource "aws_sns_topic" "macie_findings" {
  name = "${var.project_slug}-${var.environment}-macie-findings"
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.macie_findings.arn
  protocol  = "email"
  endpoint  = var.notification_email
}

resource "aws_cloudwatch_event_rule" "macie_finding_events" {
  name        = "${var.project_slug}-${var.environment}-macie-finding-events"
  description = "Routes Amazon Macie findings from EventBridge to the lab SNS topic."

  event_pattern = jsonencode({
    source      = ["aws.macie"]
    detail-type = ["Macie Finding"]
  })
}

resource "aws_sns_topic_policy" "allow_eventbridge_publish" {
  arn = aws_sns_topic.macie_findings.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowEventBridgeToPublishMacieFindings"
        Effect = "Allow"
        Principal = {
          Service = "events.amazonaws.com"
        }
        Action   = "SNS:Publish"
        Resource = aws_sns_topic.macie_findings.arn
        Condition = {
          ArnEquals = {
            "aws:SourceArn" = aws_cloudwatch_event_rule.macie_finding_events.arn
          }
          StringEquals = {
            "aws:SourceAccount" = data.aws_caller_identity.current.account_id
          }
        }
      }
    ]
  })
}

resource "aws_cloudwatch_event_target" "sns_email_alert" {
  rule      = aws_cloudwatch_event_rule.macie_finding_events.name
  target_id = "send-macie-finding-to-sns"
  arn       = aws_sns_topic.macie_findings.arn

  input_transformer {
    input_paths = {
      account      = "$.account"
      bucket       = "$.detail.resourcesAffected.s3Bucket.name"
      finding_type = "$.detail.type"
      object_key   = "$.detail.resourcesAffected.s3Object.key"
      region       = "$.region"
      severity     = "$.detail.severity.description"
      title        = "$.detail.title"
    }

    input_template = "\"Amazon Macie lab alert | account=<account> | region=<region> | severity=<severity> | type=<finding_type> | title=<title> | bucket=<bucket> | object=<object_key>\""
  }
}
