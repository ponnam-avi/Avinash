locals {

  aws_account_id = {
    nrg_datalake_sandbox = "688747297709"
  }
  aws_region = "us-east-1"

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  project_tags = {
    Application = "${local.brand}-${local.project}"
    Environment = title(local.environment)
    Account     = replace(local.account, "_", "-")
    ManagedBy   = "Terraform"
    ADOProject  = "Cloud Architecture Platform"
    Repository  = "nrg-aws-infra"
  }

  # Placeholder for future tags
  audit_tags = {
    Compliance = ""
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"
  s3_bucket_prefix   = "${local.company}-${local.brand}"

  environment = "sandbox"

  company = "nrg"
  brand   = "nrg"
  project = "databricks-poc"
  account = "nrg_datalake_sandbox"

  nrg_network_cidr = "10.0.0.0/8"

  # Settings used to define custom IAM policies for application specific service accounts

  # Used in Cross-Account-Role module
  policy_type = "Service"

  # Used to communicate with databricks 
  databricks_credentials = {
    account_id = var.databricks_account_id
    username   = var.databricks_username
    password   = var.databricks_password
  }

  databricks_bucket_list = [
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_tooling_s3_bucket_arn
  ]

  databricks_ec2_actions = [
    "ec2:AssociateDhcpOptions",
    "ec2:AssociateIamInstanceProfile",
    "ec2:AssociateRouteTable",
    "ec2:AttachInternetGateway",
    "ec2:AttachVolume",
    "ec2:AuthorizeSecurityGroupEgress",
    "ec2:AuthorizeSecurityGroupIngress",
    "ec2:CancelSpotInstanceRequests",
    "ec2:CreateDhcpOptions",
    "ec2:CreateInternetGateway",
    "ec2:CreateKeyPair",
    "ec2:CreateRoute",
    "ec2:CreateSecurityGroup",
    "ec2:CreateSubnet",
    "ec2:CreateTags",
    "ec2:CreateVolume",
    "ec2:CreateVpc",
    "ec2:DeleteInternetGateway",
    "ec2:DeleteKeyPair",
    "ec2:DeleteRoute",
    "ec2:DeleteRouteTable",
    "ec2:DeleteSecurityGroup",
    "ec2:DeleteSubnet",
    "ec2:DeleteTags",
    "ec2:DeleteVolume",
    "ec2:DeleteVpc",
    "ec2:DescribeAvailabilityZones",
    "ec2:DescribeNetworkAcls",
    "ec2:DescribeInternetGateways",
    "ec2:DescribeVpcAttribute",
    "ec2:DescribeIamInstanceProfileAssociations",
    "ec2:DescribeInstanceStatus",
    "ec2:DescribeInstances",
    "ec2:DescribePrefixLists",
    "ec2:DescribeReservedInstancesOfferings",
    "ec2:DescribeRouteTables",
    "ec2:DescribeSecurityGroups",
    "ec2:DescribeSpotInstanceRequests",
    "ec2:DescribeSpotPriceHistory",
    "ec2:DescribeSubnets",
    "ec2:DescribeVolumes",
    "ec2:DescribeVpcs",
    "ec2:DetachInternetGateway",
    "ec2:DisassociateIamInstanceProfile",
    "ec2:ModifyVpcAttribute",
    "ec2:ReplaceIamInstanceProfileAssociation",
    "ec2:RequestSpotInstances",
    "ec2:RevokeSecurityGroupEgress",
    "ec2:RevokeSecurityGroupIngress",
    "ec2:RunInstances",
    "ec2:TerminateInstances",
    "ec2:CreatePlacementGroup",
    "ec2:DeletePlacementGroup",
    "ec2:DescribePlacementGroups",
    "ec2:AllocateAddress",
    "ec2:CreateNatGateway",
    "ec2:CreateRouteTable",
    "ec2:CreateVpcEndpoint",
    "ec2:DeleteDhcpOptions",
    "ec2:DeleteNatGateway",
    "ec2:DeleteVpcEndpoints",
    "ec2:DescribeNatGateways",
    "ec2:DisassociateRouteTable",
    "ec2:ReleaseAddress",
    "ec2:DetachVolume"
  ]

  databricks_iam_actions = [
    "iam:CreateServiceLinkedRole",
    "iam:PutRolePolicy"
  ]

  iam_pass_role = [
    "iam:PassRole"
  ]

  s3_get_info = [
    "s3:GetBucket*",
    "s3:GetEncryptionConfiguration"
  ]

  s3_read_actions = [
    "s3:GetObject*"
  ]

  s3_list_bucket = [
    "s3:ListBucket"
  ]

  s3_base_actions = [
    "s3:ListJobs",
    "s3:ListAllMyBuckets",
    "s3:ListAccessPoints",
    "s3:GetBucketLocation",
    "s3:GetAccountPublicAccessBlock",
    "s3:GetAccessPoint"
  ]


}
