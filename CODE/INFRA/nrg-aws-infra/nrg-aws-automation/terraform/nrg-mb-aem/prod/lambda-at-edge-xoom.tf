####################
# Create Lambda function ( to be used as Lambda@Edge on XOOM www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "xoom_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/xoom_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_xoom_ops_config_folder_prod}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_xoom_ops_config_folder_prod}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_xoom_ops_config_folder_prod}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_xoom_ops_config_folder_prod}/vanities.conf"
    })
  filename = "xoom-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "xoom_lae_maintenance_and_redirects_fn" {
  filename         = "../../nrg-digital-commons/lambdas/archive/xoom_lae_maintenance_and_redirects.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-xoom-lae-maintenance-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "xoom-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.xoom_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.xoom_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-xoom-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-xoom-lae-maintenance-and-redirects-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on XOOM www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "xoom_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/xoom-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_xoom_ops_config_folder_prod}/http_headers.conf"
    })
  filename = "xoom-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "xoom_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/xoom-lae-add-security-headers.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-xoom-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "xoom-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.xoom_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.xoom_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-xoom-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-xoom-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on xoom www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_xoom_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive_xoom_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_xoom_ops_config_folder_prelive}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_xoom_ops_config_folder_prelive}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_xoom_ops_config_folder_prelive}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_xoom_ops_config_folder_prelive}/vanities.conf"
    })
  filename = "prelive-xoom-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "prelive_xoom_lae_maintenance_and_redirects_fn" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive_xoom_lae_maintenance_and_redirects.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-xoom-lae-maintenance-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-xoom-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_xoom_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_xoom_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-xoom-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-xoom-lae-maintenance-and-redirects-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on XOOM www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_xoom_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-xoom-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_xoom_ops_config_folder_prelive}/http_headers.conf"
    })
  filename = "prelive-xoom-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prelive_xoom_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-xoom-lae-add-security-headers.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-xoom-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-xoom-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_xoom_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.prelive_xoom_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-xoom-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-xoom-lae-add-security-headers-function"
    }
  )
}

