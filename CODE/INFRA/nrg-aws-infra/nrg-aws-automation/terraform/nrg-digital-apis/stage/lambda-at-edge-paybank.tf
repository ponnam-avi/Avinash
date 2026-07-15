####################
# Create Lambda function ( to be used as Lambda@Edge on paybank Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "paybank_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/paybank_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${module.digital_ops_assets_s3.bucket_id}",
      MaintenanceJsonFile = "${local.s3_paybank_ops_config_folder_stage}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_paybank_ops_config_folder_stage}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_paybank_ops_config_folder_stage}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_paybank_ops_config_folder_stage}/vanities.conf"
  })
  filename = "stage-paybank-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "paybank_stage_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/paybank_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-paybank-lae-maint-n-redirects-fn"
  role             = module.lambda_at_edge_execution_role_stage.role_arn
  handler          = "stage-paybank-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.paybank_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.paybank_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-paybank-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paybank-lae-maintenance-and-redirects-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on paybank Cloudfront on an ordered behavior for adding index.html to urls before sending to origin 
# This will be triggered on 'origin-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "paybank_stage_lae_index_rewrite_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/paybank-stage-lae-index-rewrite.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-index-rewrite.js.tftpl",
  {})
  filename = "paybank-stage-lae-index-rewrite.mjs"
  }
}

resource "aws_lambda_function" "paybank_stage_lae_index_rewrite_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/paybank-stage-lae-index-rewrite.zip"
  function_name    = "${local.common_name_prefix}-paybank-lae-index-rewrite-function"
  role             = module.lambda_at_edge_execution_role_stage.role_arn
  handler          = "paybank-stage-lae-index-rewrite.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.paybank_stage_lae_index_rewrite_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.paybank_stage_lae_index_rewrite_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-paybank-stage-lae-index-rewrite-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paybank-stage-lae-index-rewrite-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on de-canada www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "paybank_stage_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/paybank-stage-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${module.digital_ops_assets_s3.bucket_id}",
      HttpHeaderJsonFile = "${local.s3_paybank_ops_config_folder_stage}/http_headers.conf"
  })
  filename = "paybank-stage-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "paybank_stage_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/paybank-stage-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-paybank-lae-add-security-headers-fn"
  role             = module.lambda_at_edge_execution_role_stage.role_arn
  handler          = "paybank-stage-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.paybank_stage_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.paybank_stage_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-paybank-stage-lae-add-security-headers-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paybank-stage-lae-add-security-headers-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on paybank www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "paybank_stage_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/paybank-stage-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${module.digital_ops_assets_s3.bucket_id}",
      RobotsTxtFile  = "${local.s3_paybank_ops_config_folder_stage}/robots.txt"
  })
  filename = "paybank-stage-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "paybank_stage_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/paybank-stage-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-paybank-lae-handle-se-robots-function"
  role             = module.lambda_at_edge_execution_role_stage.role_arn
  handler          = "paybank-stage-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.paybank_stage_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.paybank_stage_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-paybank-stage-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paybank-stage-lae-handle-search-engine-robots-function"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on paybank www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "paybank_stage_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/paybank-stage-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${module.digital_ops_assets_s3.bucket_id}",
      FaviconIcoFile = "${local.s3_paybank_ops_config_folder_stage}/favicon.ico"
  })
  filename = "paybank-stage-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "paybank_stage_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/paybank-stage-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-paybank-lae-serve-favicon-function"
  role             = module.lambda_at_edge_execution_role_stage.role_arn
  handler          = "paybank-stage-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.paybank_stage_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.paybank_stage_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-paybank-stage-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paybank-stage-lae-serve-favicon-function"
    }
  )
}
