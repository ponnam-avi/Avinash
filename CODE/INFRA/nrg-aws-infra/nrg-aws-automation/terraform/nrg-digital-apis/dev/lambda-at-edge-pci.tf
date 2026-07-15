####################
# Create Lambda function ( to be used as Lambda@Edge on pci Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "pci_bank_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/pci_bank_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${module.digital_ops_assets_s3.bucket_id}",
      MaintenanceJsonFile = "${local.s3_bank_ops_config_folder_dev}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_bank_ops_config_folder_dev}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_bank_ops_config_folder_dev}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_bank_ops_config_folder_dev}/vanities.conf"
  })
  filename = "dev-pci-bank-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "pci_bank_dev_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/pci_bank_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-pci-bank-lae-maint-n-redirects-fn"
  role             = module.lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-pci-bank-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pci_bank_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.pci_bank_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-bank-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-bank-lae-maintenance-and-redirects-fn"
    }
  )
}


data "archive_file" "pci_card_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/pci_card_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${module.digital_ops_assets_s3.bucket_id}",
      MaintenanceJsonFile = "${local.s3_pci_card_ops_config_folder_dev}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_pci_card_ops_config_folder_dev}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_pci_card_ops_config_folder_dev}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_pci_card_ops_config_folder_dev}/vanities.conf"
  })
  filename = "dev-pci-card-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "pci_card_dev_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/pci_card_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-pci-card-lae-maint-n-redirects-fn"
  role             = module.lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-pci-card-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pci_card_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.pci_card_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-card-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-card-lae-maintenance-and-redirects-fn"
    }
  )
}


data "archive_file" "pci_payment_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/pci_payment_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${module.digital_ops_assets_s3.bucket_id}",
      MaintenanceJsonFile = "${local.s3_pci_payment_ops_config_folder_dev}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_pci_payment_ops_config_folder_dev}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_pci_payment_ops_config_folder_dev}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_pci_payment_ops_config_folder_dev}/vanities.conf"
  })
  filename = "dev-pci-payment-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "pci_payment_dev_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/pci_payment_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-pci-payment-lae-maint-n-redirects-fn"
  role             = module.lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-pci-payment-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pci_payment_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.pci_payment_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-payment-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-payment-lae-maintenance-and-redirects-fn"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on pci Cloudfront on an ordered behavior for adding index.html to urls before sending to origin 
# This will be triggered on 'origin-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "pci_dev_lae_index_rewrite_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/pci-dev-lae-index-rewrite.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-index-rewrite.js.tftpl",
  {})
  filename = "pci-dev-lae-index-rewrite.mjs"
  }
}

resource "aws_lambda_function" "pci_dev_lae_index_rewrite_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/pci-dev-lae-index-rewrite.zip"
  function_name    = "${local.common_name_prefix}-pci-lae-index-rewrite-function"
  role             = module.lambda_at_edge_execution_role_dev.role_arn
  handler          = "pci-dev-lae-index-rewrite.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pci_dev_lae_index_rewrite_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.pci_dev_lae_index_rewrite_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-dev-lae-index-rewrite-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-dev-lae-index-rewrite-function"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on de-canada www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "pci_dev_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/pci-dev-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${module.digital_ops_assets_s3.bucket_id}",
      HttpHeaderJsonFile = "${local.s3_bank_ops_config_folder_dev}/http_headers.conf"
  })
  filename = "pci-dev-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "pci_dev_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/pci-dev-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-pci-lae-add-security-headers-fn"
  role             = module.lambda_at_edge_execution_role_dev.role_arn
  handler          = "pci-dev-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pci_dev_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.pci_dev_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-dev-lae-add-security-headers-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-dev-lae-add-security-headers-fn"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on pci www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "pci_dev_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/pci-dev-lae-handle-search-engine-robots.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${module.digital_ops_assets_s3.bucket_id}",
      RobotsTxtFile  = "${local.s3_bank_ops_config_folder_dev}/robots.txt"
  })
  filename = "pci-dev-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "pci_dev_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/pci-dev-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-pci-lae-handle-se-robots-function"
  role             = module.lambda_at_edge_execution_role_dev.role_arn
  handler          = "pci-dev-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pci_dev_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.pci_dev_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-dev-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-dev-lae-handle-search-engine-robots-function"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on pci www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "pci_dev_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/pci-dev-lae-serve-favicon.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${module.digital_ops_assets_s3.bucket_id}",
      FaviconIcoFile = "${local.s3_bank_ops_config_folder_dev}/favicon.ico"
  })
  filename = "pci-dev-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "pci_dev_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/pci-dev-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-pci-lae-serve-favicon-function"
  role             = module.lambda_at_edge_execution_role_dev.role_arn
  handler          = "pci-dev-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pci_dev_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.pci_dev_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-dev-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-dev-lae-serve-favicon-function"
    }
  )
}