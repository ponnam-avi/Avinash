####################
# Get Terraform State from infrastructure-nrg-dev Workspace
####################
data "terraform_remote_state" "nrg_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-dev"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_core_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

####################
# Get Terraform State from nrg-shared-wintel Workspace to reference Active Directory settings
####################
data "terraform_remote_state" "nrg_shared_wintel_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-wintel"
    }
  }
}

####################
# Get Terraform State from terraform-cloud-user Workspace
####################
data "terraform_remote_state" "terraform_cloud_user_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "terraform-cloud-user"
    }
  }
}

####################
# Invoke Module to create NRG Retail Solar ec2 IAM Role
####################
module "solar_ec2_iam_role_dev" {
  source = "../nrg-digital-commons/modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "svc-retail-solar-ec2-iam-role-dev"
  role_description = "NRG Retail Solar ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com",
    "backup.amazonaws.com",
    "lambda.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    Retail_Solar_ec2_Cloudwatch_Access = data.aws_iam_policy_document.solar_retail_ec2_cloudwatch_access.json
    Retail_Solar_ec2_Access            = data.aws_iam_policy_document.solar_retail_ec2_access.json
    # Retail_Solar_KMS_Access            = data.aws_iam_policy_document.solar_retail_kms_access.json
    Retail_Solar_ASG_Access            = data.aws_iam_policy_document.solar_retail_autoscalegroup_manage_access.json
    # Retail_Solar_ec2_Route53_Access    = data.aws_iam_policy_document.solar_retail_ec2_route53_access.json
    Retail_Solar_ec2_Access            = data.aws_iam_policy_document.solar_retail_ec2_manage_tags_access.json
    Retail_Solar_Backup_Access         = data.aws_iam_policy_document.solar_retail_backup_read_access.json
    Retail_Solar_IAM_Passrole_Access   = data.aws_iam_policy_document.solar_retail_iam_passrole_access.json
    Retail_Solar_IAM_Backup_Passrole_Access   = data.aws_iam_policy_document.solar_retail_iam_passrole_backup_access_doc.json
    Retail_Solar_SNS_Access                    = data.aws_iam_policy_document.solar_retail_ec2_role_sns_access.json  
  }
}

####################
# Invoke Module to create Enhanced Monitoring Role for RDS
# ####################
# module "nrg_rds_enhanced_monitoring_role_dev" {
#   source = "./modules/cross-account-role"
#   providers = {
#     aws = aws
#   }

#   role_name        = "${local.company}-${local.brand}-rds-enhanced-monitoring-role-${local.environment}"
#   role_description = "NRG Sitecore Dev Account RDS Enhanced Monitoring Role"

#   trusted_arns = [
#     "monitoring.rds.amazonaws.com"
#   ]
#   policy_type          = local.policy_type
#   managed_policy_names = ["service-role/AmazonRDSEnhancedMonitoringRole"]
#   inline_policies      = {}
# }
