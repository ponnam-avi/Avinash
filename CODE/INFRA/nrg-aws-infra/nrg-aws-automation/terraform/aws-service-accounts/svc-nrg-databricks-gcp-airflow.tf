




####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "nrg_databricks_gcp_airflow" {
  version = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.databricks_gcp_airflow
    resources = [
      "*"
    ]
  }
}

####################
# Setup ADO Service Account for prod Environment
####################
resource "aws_iam_user" "azure_devops_user_databricks" {
  name = "svc-nrg-databricks-gcp-airflow"
}


module "terraform_cloud_databricks_gcp_airflow_prod" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_datalake_prod
  }

  role_name        = "svc-nrg-databricks-gcp-airflow-prod"
  role_description = "Cross-account Role for nrg datalake  prod"

  trusted_arns         = [aws_iam_user.azure_devops_user_databricks.arn]
  policy_type          = local.policy_type
  inline_policies = {
      NRG_Datalake_GCP_airflow_access = data.aws_iam_policy_document.nrg_databricks_gcp_airflow.json

   
  }
}

module "terraform_cloud_databricks_gcp_airflow_dev" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_datalake_dev
  }

  role_name        = "svc-nrg-databricks-gcp-airflow-dev"
  role_description = "Cross-account Role for nrg datalake dev"

  trusted_arns         = [aws_iam_user.azure_devops_user_databricks.arn]
  policy_type          = local.policy_type
  inline_policies = {
   NRG_Datalake_GCP_airflow_access = data.aws_iam_policy_document.nrg_databricks_gcp_airflow.json
  }
}

module "terraform_cloud_databricks_gcp_airflow_stage" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_datalake_stage
  }

  role_name        = "svc-nrg-databricks-gcp-airflow-stage"
  role_description = "Cross-account Role for nrg datalake stage"

  trusted_arns         = [aws_iam_user.azure_devops_user_databricks.arn]
  policy_type          = local.policy_type
  inline_policies = {
   NRG_Datalake_GCP_airflow_access = data.aws_iam_policy_document.nrg_databricks_gcp_airflow.json
  }
}

resource "aws_iam_user_policy" "azure_devops_user_databricks_role_policy" {
  user = aws_iam_user.azure_devops_user_databricks.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_databricks_gcp_airflow_prod.role_arn}",
          "${module.terraform_cloud_databricks_gcp_airflow_stage.role_arn}",
          "${module.terraform_cloud_databricks_gcp_airflow_dev.role_arn}"

        ]
      }
    }
  POLICY
}