####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Protects www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "nrgstormcenter_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/nrgstormcenter_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_nrgstormcenter_ops_config_folder_sandbox}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_nrgstormcenter_ops_config_folder_sandbox}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_nrgstormcenter_ops_config_folder_sandbox}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_nrgstormcenter_ops_config_folder_sandbox}/vanities.conf"
    })
  filename = "nrgstormcenter-lae-maintenance-and-redirects.js"
  }
}

resource "aws_lambda_function" "nrgstormcenter_lae_maintenance_and_redirects_fn" {
  filename         = "../../nrg-digital-commons/lambdas/archive/nrgstormcenter_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-nrgstormcenter-lae-maint-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "nrgstormcenter-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.nrgstormcenter_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.nrgstormcenter_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrgstormcenter-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrgstormcenter-lae-maintenance-and-redirects-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Protects www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "nrgstormcenter_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/nrgstormcenter-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_nrgstormcenter_ops_config_folder_sandbox}/http_headers.conf"
  })
  filename = "nrgstormcenter-lae-add-security-headers.js"
  }
}

resource "aws_lambda_function" "nrgstormcenter_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/nrgstormcenter-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-nrgstormcenter-lae-add-security-headers-fn"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "nrgstormcenter-lae-add-security-headers.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.nrgstormcenter_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.nrgstormcenter_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrgstormcenter-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrgstormcenter-lae-add-security-headers-function"
    }
  )
}