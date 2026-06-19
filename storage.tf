resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "sensitive_data_lab" {
  bucket        = lower("${var.project_slug}-${var.environment}-samples-${random_id.bucket_suffix.hex}")
  force_destroy = var.enable_force_destroy
}

resource "aws_s3_bucket_ownership_controls" "sensitive_data_lab" {
  bucket = aws_s3_bucket.sensitive_data_lab.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_public_access_block" "sensitive_data_lab" {
  bucket = aws_s3_bucket.sensitive_data_lab.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "sensitive_data_lab" {
  bucket = aws_s3_bucket.sensitive_data_lab.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_versioning" "sensitive_data_lab" {
  bucket = aws_s3_bucket.sensitive_data_lab.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_object" "seeded_sensitive_file" {
  for_each = local.sample_files

  bucket                 = aws_s3_bucket.sensitive_data_lab.id
  key                    = each.key
  content                = each.value.body
  content_type           = each.value.content_type
  server_side_encryption = "AES256"

  tags = {
    DataPurpose = "MacieDetectionSample"
    SampleOnly  = "true"
  }

  depends_on = [
    aws_s3_bucket_ownership_controls.sensitive_data_lab,
    aws_s3_bucket_public_access_block.sensitive_data_lab,
    aws_s3_bucket_server_side_encryption_configuration.sensitive_data_lab,
  ]
}
