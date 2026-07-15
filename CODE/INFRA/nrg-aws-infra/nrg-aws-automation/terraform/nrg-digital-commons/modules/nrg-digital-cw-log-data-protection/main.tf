locals {
  account = replace(var.account, "_", "-")
}


module "cw_data_prtcn_audit_reports_s3" {
  source = "../nrg-digital-private-bucket"
  
  bucket_id = "${var.ccoe_naming_standards.site}-s3-${local.account}-cw-data-prtcn-audit-reports"
  versioning_configuration_status = "Enabled"
  tags =  merge(
    var.common_tags,
    {
    Name           = "${var.common_name_prefix}-cw-data-protection-audit-reports"
    OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-cw-data-protection-audit-reports"
  })
}


/**
 ** TODO : Commenting this out as aws_cloudwatch_log_data_protection_policy currently requires log_group_name and doesn't support account level policy. 
 ** This module will just create the audit bucket for now and we will set the policy manually for now. This needs to be revisited when terraform provides support for account level data protection policies.
resource "aws_cloudwatch_log_data_protection_policy" "example" {
  log_group_name  = aws_cloudwatch_log_group.example.name
  policy_document = data.aws_cloudwatch_log_data_protection_policy_document.cw_account_level_data_protection_policy.json
}
 */

data "aws_cloudwatch_log_data_protection_policy_document" "cw_account_level_data_protection_policy" {
  name = "ACCOUNT_LEVEL_DATA_PROTECTION_POLICY"

  statement {
    sid = "Audit"

    data_identifiers = [
        "arn:aws:dataprotection::aws:data-identifier/Address",
        "arn:aws:dataprotection::aws:data-identifier/BankAccountNumber-US",
        "arn:aws:dataprotection::aws:data-identifier/CreditCardNumber",
        "arn:aws:dataprotection::aws:data-identifier/CreditCardSecurityCode",
        "arn:aws:dataprotection::aws:data-identifier/DateOfBirth",
        "arn:aws:dataprotection::aws:data-identifier/DriversLicense-US",
        "arn:aws:dataprotection::aws:data-identifier/Ssn-US",
        "arn:aws:dataprotection::aws:data-identifier/Ssn-ES"
    ]

    operation {
      audit {
        findings_destination {          
          s3 {
            bucket = module.cw_data_prtcn_audit_reports_s3.bucket_id
          }
        }
      }
    }
  }

  statement {
    sid = "Deidentify"

    data_identifiers = [
        "arn:aws:dataprotection::aws:data-identifier/Address",
        "arn:aws:dataprotection::aws:data-identifier/BankAccountNumber-US",
        "arn:aws:dataprotection::aws:data-identifier/CreditCardNumber",
        "arn:aws:dataprotection::aws:data-identifier/CreditCardSecurityCode",
        "arn:aws:dataprotection::aws:data-identifier/DateOfBirth",
        "arn:aws:dataprotection::aws:data-identifier/DriversLicense-US",
        "arn:aws:dataprotection::aws:data-identifier/Ssn-US",
        "arn:aws:dataprotection::aws:data-identifier/Ssn-ES"
    ]

    operation {
      deidentify {
        mask_config {}
      }
    }
  }
}