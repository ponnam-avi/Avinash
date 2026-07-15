####################
# Create Lambda function to read secrets from GCP and push to AWS Secrets. 
# This function will be executed manually from AWS Console based on requirement
####################

data "archive_file" "nrg_gcp_recaptcha_lambda_function" {
  type        = "zip"
  output_path = "${path.module}/copy_gcp_secrets_to_aws.zip"
  source {
    content = templatefile("${path.module}/scripts/copy_gcp_secrets_to_aws.py.tftpl",
      {
        secrets_list                     = local.secrets_list
        GCP_SERVICE_ACCOUNT_CREDS_SECRET = aws_secretsmanager_secret.nrg_digial_gcp_prod_shared_project_svc_acct_secret.arn
        GCP_PROJECT_NAME                 = local.gcp_project_name
    })
    filename = "copy_gcp_secrets_to_aws.py"
  }
}

resource "aws_lambda_function" "nrg_gcp_recaptcha_lambda_function" {
  filename         = data.archive_file.nrg_gcp_recaptcha_lambda_function.output_path
  function_name    = "${local.common_name_prefix}-copy-gcp-secrets-to-aws-fn"
  role             = module.digital_api_gcp_recaptcha_lambda_execution_role.role_arn
  handler          = "copy_gcp_secrets_to_aws.handler"
  runtime          = "python3.13"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.nrg_gcp_recaptcha_lambda_function.output_base64sha256
  timeout          = 30

  layers = [aws_lambda_layer_version.nrg_gcp_recaptcha_lambda_function.arn]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-copy-gcp-secrets-to-aws-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-copy-gcp-secrets-to-aws-fn"
    }
  )
  depends_on = [ aws_lambda_layer_version.nrg_gcp_recaptcha_lambda_function ]
}

data "aws_s3_object" "nrg_gcp_recaptcha_lambda_function" {
  bucket = module.gcp_lambda_function_packages_s3.bucket_id
  key    = "layer_python313.zip"
}

resource "aws_lambda_layer_version" "nrg_gcp_recaptcha_lambda_function" {
  s3_bucket = module.gcp_lambda_function_packages_s3.bucket_id
  s3_key    = data.aws_s3_object.nrg_gcp_recaptcha_lambda_function.key

  layer_name = "${local.common_name_prefix}-gcp-packages"

}