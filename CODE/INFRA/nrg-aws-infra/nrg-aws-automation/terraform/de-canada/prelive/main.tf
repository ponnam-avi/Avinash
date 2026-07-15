####################
# Get Terraform state from infrastructure-de-canada-prelive workspace
####################
data "terraform_remote_state" "infrastructure_de_canada_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-de-canada-prelive"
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
      name = "infrastructure-nrg-shared-network-prelive"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_core" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}


####################
# Create CloudWatch log group for de canada apps
####################
resource "aws_cloudwatch_log_group" "de_canada_cloudwatch_log_group" {
  name              = "${local.brand}-${local.project}-${local.environment}-log-group"
  retention_in_days = 0

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-log-group"
  })
}

####################
# Invoke Module to create DE Dynamo DB Role
####################
module "de_datalakes_dynamo_db_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-${local.company}-datalake-eda-dynamodb-access-${local.environment}"
  role_description = "DE Canada ${local.environment} Datalake Dynamo DB Role"

  trusted_arns = [
    local.datalake_iam_role_arn
  ]
  policy_type          = "AWS"
  inline_policies = {
    DE_Dev_Dynamo_DB_Access         = data.aws_iam_policy_document.de_dynamo_db_read_access.json
  }
}