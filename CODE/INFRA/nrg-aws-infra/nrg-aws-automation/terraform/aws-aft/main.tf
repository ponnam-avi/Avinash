module "aft" {
  source = "github.com/aws-ia/terraform-aws-control_tower_account_factory?ref=1.4.0"
  # Required Vars
  ct_management_account_id    = "064447660393"
  log_archive_account_id      = "095335634914"
  audit_account_id            = "769962010353"
  aft_management_account_id   = "972062586902"
  ct_home_region              = "us-east-1"
  tf_backend_secondary_region = "us-east-2"

  # Config Vars
  terraform_distribution = "tfc"
  terraform_token        = var.NRGORG_TOKEN
  terraform_org_name     = "nrg-digital"
  terraform_api_endpoint = "https://app.terraform.io/api/v2/"

  vcs_provider           = "codecommit"

  # Feature Flags
  aft_feature_delete_default_vpcs_enabled = true
  aft_feature_cloudtrail_data_events      = false
  aft_feature_enterprise_support          = true
}