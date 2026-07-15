






####################
# Setup ADO Service Account 
####################
resource "aws_iam_user" "azure_devops_user_zyston" {
  name = "svc-nrg-zyston-compliance-pci-dev"
}


module "terraform_cloud_zyston_compliance_pci_dev" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_pci_dev
  }

  role_name        = "svc-nrg-zyston-compliance-pci-dev"
  role_description = "Cross-account Role for zyston  prod"

  trusted_arns         = [aws_iam_user.azure_devops_user_zyston.arn]
  policy_type          = local.policy_type
  inline_policies = {
      
  }
  managed_policy_names = ["ReadOnlyAccess", "SecurityAudit"]
}


resource "aws_iam_user_policy" "azure_devops_user_zyston_compliance_role_policy" {
  user = aws_iam_user.azure_devops_user_zyston.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_zyston_compliance_pci_dev.role_arn}"

        ]
      }
    }
  POLICY
}