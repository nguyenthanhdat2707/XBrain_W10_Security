variable "aws_region" {
  description = "AWS region used for S3, Macie, EventBridge, and SNS."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]+$", var.aws_region))
    error_message = "aws_region must look like an AWS region, for example us-east-1."
  }
}

variable "project_slug" {
  description = "Short lowercase name used as the prefix for lab resources."
  type        = string
  default     = "w10-macie-s3-audit"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{2,28}[a-z0-9]$", var.project_slug))
    error_message = "project_slug must be 4-30 lowercase letters, numbers, or hyphens, and cannot start or end with a hyphen."
  }
}

variable "environment" {
  description = "Environment label added to names and tags."
  type        = string
  default     = "lab"

  validation {
    condition     = can(regex("^[a-z0-9-]{2,16}$", var.environment))
    error_message = "environment must be 2-16 lowercase letters, numbers, or hyphens."
  }
}

variable "notification_email" {
  description = "Email address that receives SNS notifications for Macie findings."
  type        = string
  sensitive   = false

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.notification_email))
    error_message = "notification_email must be a valid email address."
  }
}

variable "enable_force_destroy" {
  description = "Allow Terraform destroy to remove the lab bucket and sample objects."
  type        = bool
  default     = true
}
