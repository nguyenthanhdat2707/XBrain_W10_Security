locals {
  common_tags = {
    Project     = var.project_slug
    Environment = var.environment
    ManagedBy   = "Terraform"
    Workload    = "MacieSensitiveDataLab"
  }

  sample_files = {
    "hr/new-hire-review.csv" = {
      content_type = "text/csv"
      body = trimspace(<<-CSV
        employee_id,name,email,phone,ssn,test_card
        E-1042,Maya Nguyen,maya.nguyen@example.com,312-555-0148,321-54-9876,4111-1111-1111-1111
        E-1099,Daniel Reed,daniel.reed@example.com,415-555-0194,078-05-1120,5555-5555-5555-4444
        E-1177,Sophia Tran,sophia.tran@example.com,206-555-0172,219-09-3344,3782-822463-10005
      CSV
      )
    }

    "ops/application-secrets.txt" = {
      content_type = "text/plain"
      body = trimspace(<<-TXT
        This file is intentionally unsafe sample data for an Amazon Macie lab.
        AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
        AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
        DATABASE_PASSWORD=NotARealPassword-ChangeMe-2026
        PRIVATE_TOKEN=lab-token-9b1d6f68a7a94e3d9c0b
      TXT
      )
    }

    "finance/vendor-payments.csv" = {
      content_type = "text/csv"
      body = trimspace(<<-CSV
        vendor,account_number,routing_number,amount_usd,contact_email
        Northwind Office,123456789012,021000021,1840.55,ap-northwind@example.com
        Contoso Training,987654321098,011401533,2200.00,billing-contoso@example.com
        Fabrikam Cloud,443322110099,121000248,719.45,invoice-fabrikam@example.com
      CSV
      )
    }
  }
}
