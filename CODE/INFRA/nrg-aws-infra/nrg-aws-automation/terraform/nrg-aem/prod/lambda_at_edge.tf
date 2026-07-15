####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_reliant_ops_config_folder_prod}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_reliant_ops_config_folder_prod}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_reliant_ops_config_folder_prod}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_reliant_ops_config_folder_prod}/vanities.conf"
  })
  filename = "reliant-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "reliant_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "reliant-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.reliant_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_reliant_ops_config_folder_prod}/http_headers.conf"
    })
  filename = "reliant-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "reliant_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "reliant-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.reliant_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile  = "${local.s3_reliant_ops_config_folder_prod}/robots.txt"
  })
  filename = "reliant-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "reliant_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-rel-lae-handle-search-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "reliant-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.reliant_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile = "${local.s3_reliant_ops_config_folder_prod}/favicon.ico"
  })
  filename = "reliant-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "reliant_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "reliant-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.reliant_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-lae-serve-favicon-function"
    }
  )
}

#####################
# PRELIVE FUNCTIONS #
#####################

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_reliant_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive_reliant_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_reliant_ops_config_folder_prelive}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_reliant_ops_config_folder_prelive}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_reliant_ops_config_folder_prelive}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_reliant_ops_config_folder_prelive}/vanities.conf"
   })
  filename = "prelive-reliant-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "prelive_reliant_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive_reliant_lae_maintenance_and_redirects.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-rel-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-reliant-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_reliant_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_reliant_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-reliant-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-reliant-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_reliant_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-reliant-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_reliant_ops_config_folder_prelive}/http_headers.conf"
  })
  filename = "prelive-reliant-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prelive_reliant_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-reliant-lae-add-security-headers.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-rel-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-reliant-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_reliant_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.prelive_reliant_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-reliant-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-reliant-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_reliant_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-reliant-lae-handle-search-engine-robots.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile  = "${local.s3_reliant_ops_config_folder_prelive}/robots.txt"
  })
  filename = "prelive-reliant-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "prelive_reliant_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-reliant-lae-handle-search-engine-robots.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-rel-lae-handle-search-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-reliant-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_reliant_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_reliant_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-reliant-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-reliant-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_reliant_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-reliant-lae-serve-favicon.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile = "${local.s3_reliant_ops_config_folder_prelive}/favicon.ico"
    })
  filename = "prelive-reliant-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "prelive_reliant_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-reliant-lae-serve-favicon.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-rel-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-reliant-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_reliant_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_reliant_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-reliant-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-reliant-lae-serve-favicon-function"
    }
  )
}

############################
# DE-Canada Prod Functions #
############################
# Create Lambda function ( to be used as Lambda@Edge on de-canada prod www Cloudfront ) for handling maintenance blocks, redirects and vanities.

# ***maintenance_and_redirects function triggers on the cloudfront's event 'viewer-request'

data "archive_file" "de_canada_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-canada-lae-maintenance-and-redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_de_canada_ops_config_folder_prod}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_de_canada_ops_config_folder_prod}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_de_canada_ops_config_folder_prod}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_de_canada_ops_config_folder_prod}/vanities.conf"
  })
  filename = "de-canada-lae-maintenance-and-redirects.mjs"
  }
}

# note: function name < 64; len(nrg-nrg-aem-prod-de-canada-lae-maintenance-and-redirects-fn) = 59
resource "aws_lambda_function" "de_canada_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-lae-maintenance-and-redirects.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-maintenance-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-canada-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_canada_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_canada_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on de-canada prod www Cloudfront ) for adding security headers to http response.
# ***security_headers function triggers on the cloudfront's event 'origin-response'

data "archive_file" "de_cananda_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-canada-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs   = 5000,
      OpsBucketPath    = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_de_canada_ops_config_folder_prod}/http-headers.conf"
  })
  filename = "de-canada-lae-add-security-headers.mjs"
  }
}

# note: function name < 64; len(nrg-nrg-aem-prod-de-canada-lae-add-security-headers-function) = 60
resource "aws_lambda_function" "de_canada_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-canada-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_cananda_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.de_cananda_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on de-canada www Cloudfront on an ordered behavior for /robots.txt )
# This is for handling robots.txt calls to control  disallow search engines from indexing the site.
# This will be triggered on 'viewer-request' event on cloudfront.
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_canada_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-canada-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile  = "${local.s3_de_canada_ops_config_folder_prod}/robots.txt"
  })
  filename = "de-canada-lae-handle-search-engine-robots.mjs"
  }
}

# note: function <= 65 chars len(nrg-nrg-aem-prod-de-canada-lae-handle-se-robots-fn)=50
resource "aws_lambda_function" "de_canada_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-handle-se-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-canada-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_canada_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_canada_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on de-canada www Cloudfront on an ordered behavior for /favicon.ico )
# This is for handling favicon calls on the site.
# This will be triggered on 'viewer-request' event on cloudfront.
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_canada_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-canada-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile = "${local.s3_de_canada_ops_config_folder_prod}/favicon.ico"
  })
  filename = "de-canada-lae-serve-favicon.mjs"
  }
}

# note: function <= 65 chars len(nrg-nrg-aem-prod-de-canada-lae-serve-favicon-function)=53
resource "aws_lambda_function" "de_canada_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-canada-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_canada_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_canada_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-lae-serve-favicon-function"
    }
  )
}

###############################
# DE-Canada Prelive Functions #
###############################
# Create Lambda function ( to be used as Lambda@Edge on de-canada prelive www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: 
# - A new instance of this lambda function will have to be created using the same template file for each brand.
# - You cannont use ${local.common_name_prefix} for prelive resources because it has 'prod' keyword use instead :${local.company}-${local.brand}-${local.project}-prelive
####################

# todo: use '-' in place of '_' for consistency output_path = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_maintenance_and_redirects.zip"
data "archive_file" "prelive_de_canada_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_de_canada_ops_config_folder_prelive}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_de_canada_ops_config_folder_prelive}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_de_canada_ops_config_folder_prelive}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_de_canada_ops_config_folder_prelive}/vanities.conf"
  })
  filename = "prelive-de-canada-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_canada_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_maintenance_and_redirects.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-de-canada-lae-maint-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-canada-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_canada_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_canada_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-canada-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-canada-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on de-canada  prelive www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_canada_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_add_security_headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_de_canada_ops_config_folder_prelive}/http_headers.conf"
  })
  filename = "prelive-de-canada-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_canada_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_add_security_headers.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-de-canada-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-canada-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_canada_lae_add_security_headers_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_canada_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-canada-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-canada-lae-add-security-headers-function"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on de-canada prelive www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_canada_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_handle_search_engine_robots.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile  = "${local.s3_de_canada_ops_config_folder_prelive}/robots.txt"
  })
  filename = "prelive-de-canada-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_canada_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_handle_search_engine_robots.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-de-canada-lae-handle-se-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-canada-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_canada_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_canada_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-canada-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-canada-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on de-canada prelive www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_canada_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_serve_favicon.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile = "${local.s3_de_canada_ops_config_folder_prelive}/favicon.ico"
  })
  filename = "prelive-de-canada-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_canada_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive_de_canada_lae_serve_favicon.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-de-canada-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-canada-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_canada_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_canada_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-canada-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-canada-lae-serve-favicon-function"
    }
  )
}


#### DE Texas ####

############################
# DE Prod Functions #
############################

####################
# Create Lambda function ( to be used as Lambda@Edge on De www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_de_ops_config_folder_prod}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_de_ops_config_folder_prod}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_de_ops_config_folder_prod}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_de_ops_config_folder_prod}/vanities.conf"
  })
  filename = "de-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "de_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-de-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on DE www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_de_ops_config_folder_prod}/http_headers.conf"
  })
  filename = "de-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "de_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-de-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.de_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on De www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile  = "${local.s3_de_ops_config_folder_prod}/robots.txt"
  })
  filename = "de-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "de_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-de-lae-handle-search-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on De www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile = "${local.s3_de_ops_config_folder_prod}/favicon.ico"
  })
  filename = "de-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "de_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-de-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-lae-serve-favicon-function"
    }
  )
}

#####################
# PRELIVE FUNCTIONS #
#####################

####################
# Create Lambda function ( to be used as Lambda@Edge on De www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive_de_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_de_ops_config_folder_prelive}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_de_ops_config_folder_prelive}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_de_ops_config_folder_prelive}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_de_ops_config_folder_prelive}/vanities.conf"
  })
  filename = "prelive-de-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive_de_lae_maintenance_and_redirects.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-de-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on De www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-de-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_de_ops_config_folder_prelive}/http_headers.conf"
  })
  filename = "prelive-de-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-de-lae-add-security-headers.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-de-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.prelive_de_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on De www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-de-lae-handle-search-engine-robots.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile  = "${local.s3_de_ops_config_folder_prelive}/robots.txt"
   })
  filename = "prelive-de-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-de-lae-handle-search-engine-robots.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-de-lae-handle-search-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on De www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-de-lae-serve-favicon.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile = "${local.s3_de_ops_config_folder_prelive}/favicon.ico"
  })
  filename = "prelive-de-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-de-lae-serve-favicon.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-de-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-lae-serve-favicon-function"
    }
  )
}

###########
# csi 
###########

####################
# Create Lambda function ( to be used as Lambda@Edge on csi www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prod_csi_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prod_csi_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_csi_ops_config_folder_prod}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_csi_ops_config_folder_prod}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_csi_ops_config_folder_prod}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_csi_ops_config_folder_prod}/vanities.conf"
    })
  filename = "prod-csi-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "prod_csi_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prod_csi_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-csi-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prod-csi-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prod_csi_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prod_csi_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-csi-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-csi-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on csi www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prod_csi_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prod-csi-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_csi_ops_config_folder_prod}/http_headers.conf"
    })
  filename = "prod-csi-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prod_csi_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prod-csi-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-csi-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prod-csi-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prod_csi_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.prod_csi_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-csi-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-csi-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on csi www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prod_csi_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prod-csi-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile      = "${local.s3_csi_ops_config_folder_prod}/robots.txt"
    })
  filename = "prod-csi-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "prod_csi_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prod-csi-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-csi-lae-handle-search-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prod-csi-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prod_csi_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prod_csi_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-csi-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-csi-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on csi www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prod_csi_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prod-csi-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs     = 10000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile      = "${local.s3_csi_ops_config_folder_prod}/favicon.ico"
    })
  filename = "prod-csi-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "prod_csi_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prod-csi-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-csi-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prod-csi-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prod_csi_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prod_csi_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-csi-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-csi-lae-serve-favicon-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Assets Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prod_nrgassets_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prod_nrgassets_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_nrgassets_ops_config_folder_prod}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_nrgassets_ops_config_folder_prod}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_nrgassets_ops_config_folder_prod}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_nrgassets_ops_config_folder_prod}/vanities.conf"
  })
  filename = "prod-nrgassets-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "prod_nrgassets_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prod_nrgassets_lae_maintenance_and_redirects.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prod-nrgassets-lae-maintenance-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prod-nrgassets-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prod_nrgassets_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prod_nrgassets_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prod-nrgassets-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prod-nrgassets-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Assets Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prod_nrgassets_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prod-nrgassets-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_nrgassets_ops_config_folder_prod}/http_headers.conf"
  })
  filename = "prod-nrgassets-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prod_nrgassets_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prod-nrgassets-lae-add-security-headers.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prod-nrgassets-lae-add-security-headers-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prod-nrgassets-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prod_nrgassets_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.prod_nrgassets_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prod-nrgassets-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prod-nrgassets-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Assets Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  dis allow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prod_nrgassets_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prod-nrgassets-lae-handle-search-engine-robots.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile  = "${local.s3_nrgassets_ops_config_folder_prod}/robots.txt"
  })
  filename = "prod-nrgassets-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "prod_nrgassets_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prod-nrgassets-lae-handle-search-engine-robots.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prod-nrgassets-lae-handle-search-engine-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prod-nrgassets-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prod_nrgassets_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prod_nrgassets_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prod-nrgassets-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prod-nrgassets-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Assets Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prod_nrgassets_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prod-nrgassets-lae-serve-favicon.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile = "${local.s3_nrgassets_ops_config_folder_prod}/favicon.ico"
  })
  filename = "prod-nrgassets-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "prod_nrgassets_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prod-nrgassets-lae-serve-favicon.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prod-nrgassets-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prod-nrgassets-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prod_nrgassets_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prod_nrgassets_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prod-nrgassets-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prod-nrgassets-lae-serve-favicon-function"
    }
  )
}




#####################
# PRELIVE FUNCTIONS #
#####################

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Assets Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_nrgassets_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive_nrgassets_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_nrgassets_ops_config_folder_prelive}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_nrgassets_ops_config_folder_prelive}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_nrgassets_ops_config_folder_prelive}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_nrgassets_ops_config_folder_prelive}/vanities.conf"
  })
  filename = "prelive-nrgassets-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "prelive_nrgassets_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive_nrgassets_lae_maintenance_and_redirects.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-nrgassets-lae-maintenance-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-nrgassets-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_nrgassets_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_nrgassets_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-nrgassets-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-nrgassets-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Assets Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_nrgassets_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-nrgassets-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_nrgassets_ops_config_folder_prelive}/http_headers.conf"
  })
  filename = "prelive-nrgassets-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prelive_nrgassets_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-nrgassets-lae-add-security-headers.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-nrgassets-lae-add-security-headers-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-nrgassets-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_nrgassets_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.prelive_nrgassets_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-nrgassets-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-nrgassets-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Assets Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  dis allow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_nrgassets_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-nrgassets-lae-handle-search-engine-robots.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs = 5000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile  = "${local.s3_nrgassets_ops_config_folder_prelive}/robots.txt"
  })
  filename = "prelive-nrgassets-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "prelive_nrgassets_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-nrgassets-lae-handle-search-engine-robots.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-nrgassets-lae-handle-search-engine-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-nrgassets-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_nrgassets_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_nrgassets_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-nrgassets-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-nrgassets-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on NRG Assets Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_nrgassets_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-nrgassets-lae-serve-favicon.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs = 10000,
      OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile = "${local.s3_nrgassets_ops_config_folder_prelive}/favicon.ico"
  })
  filename = "prelive-nrgassets-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "prelive_nrgassets_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-nrgassets-lae-serve-favicon.zip"
  function_name    = "${local.company}-${local.brand}-${local.project}-prelive-nrgassets-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-nrgassets-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_nrgassets_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_nrgassets_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-nrgassets-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-nrgassets-lae-serve-favicon-function"
    }
  )
}

#####################################
# DE Canada Businss Prelive Functions
#####################################

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Prelive Business Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_canada_business_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-de-canada-business_lae_maintenance_and_redirects.zip"
  source{
      content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_de_canada_business_config_folder_prelive}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_de_canada_business_config_folder_prelive}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_de_canada_business_config_folder_prelive}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_de_canada_business_config_folder_prelive}/vanities.conf"
  })
  filename = "prelive-de-canada-business-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_canada_business_lae_maintenance_and_redirects_fn" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-de-canada-business_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-prelive-de-ca-bus-lae-maint-n-redrct-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-canada-business-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_canada_business_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_canada_business_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-canada-business-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-canada-prelive-business-lae-maintenance-and-redirects-fn"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Prelive Business Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_canada_business_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-de-canada-business-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_de_canada_business_config_folder_prelive}/http_headers.conf"
  })
  filename = "prelive-de-canada-business-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_canada_business_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-de-canada-business-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-prelive-de-ca-bus-lae-add-security-headers-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-canada-business-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_canada_business_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.prelive_de_canada_business_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-canada-business-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-canada-business-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Prelive Business Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_canada_business_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-de-canada-business-lae-handle-search-engine-robots.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile      = "${local.s3_de_canada_business_config_folder_prelive}/robots.txt"
  })
  filename = "prelive-de-canada-business-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_canada_business_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-de-canada-business-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-prelive-de-ca-bus-lae-hndl-srch-eng-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-canada-business-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_canada_business_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_canada_business_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-canada-business-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-canada-business-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Prelive Business Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_de_canada_business_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-de-canada-business-lae-serve-favicon.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs     = 10000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile      = "${local.s3_de_canada_business_config_folder_prelive}/favicon.ico"
  })
  filename = "prelive-de-canada-business-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "prelive_de_canada_business_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-de-canada-business-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-prelive-de-ca-bus-lae-serve-favicon-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-de-canada-business-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_de_canada_business_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_de_canada_business_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-de-canada-business-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-de-canada-business-lae-serve-favicon-function"
    }
  )
}


#####################################
# DE Canada Businss Prod Functions
#####################################

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Prod Business Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_canada_business_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-canada-business_lae_maintenance_and_redirects.zip"
  source{
      content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_de_canada_business_config_folder_prod}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_de_canada_business_config_folder_prod}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_de_canada_business_config_folder_prod}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_de_canada_business_config_folder_prod}/vanities.conf"
  })
  filename = "de-canada-business-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "de_canada_business_lae_maintenance_and_redirects_fn" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-business_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-de-ca-bus-lae-maint-n-redrct-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-canada-business-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_canada_business_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_canada_business_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-business-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-business-lae-maintenance-and-redirects-fn"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Prod Business Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_canada_business_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-canada-business-lae-add-security-headers.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_de_canada_business_config_folder_prod}/http_headers.conf"
  })
  filename = "de-canada-business-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "de_canada_business_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-business-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-de-ca-bus-lae-add-security-headers-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-canada-business-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_canada_business_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.de_canada_business_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-business-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-business-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Prod Business Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_canada_business_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-canada-business-lae-handle-search-engine-robots.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      RobotsTxtFile      = "${local.s3_de_canada_business_config_folder_prod}/robots.txt"
  })
  filename = "de-canada-business-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "de_canada_business_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-business-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-de-ca-bus-lae-hndl-srch-eng-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-canada-business-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_canada_business_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_canada_business_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-business-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-business-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Prod Business Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "de_canada_business_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/de-canada-business-lae-serve-favicon.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs     = 10000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
      FaviconIcoFile      = "${local.s3_de_canada_business_config_folder_prod}/favicon.ico"
  })
  filename = "de-canada-business-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "de_canada_business_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/de-canada-business-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-de-ca-bus-lae-serve-favicon-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "de-canada-business-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.de_canada_business_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.de_canada_business_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-business-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-business-lae-serve-favicon-function"
    }
  )
}

#####################
# PRELIVE FUNCTIONS #
#####################
####################
# Create Lambda function ( to be used as Lambda@Edge on www nrg Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_nrg_www_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-nrg-www-lae-maintenance-and-redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
      {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
        MaintenanceJsonFile = "${local.s3_nrg_com_ops_config_folder_prelive}/maintenance.conf",
        MaintenanceHtmlFile = "${local.s3_nrg_com_ops_config_folder_prelive}/maintenance.html",
        RedirectsJsonFile   = "${local.s3_nrg_com_ops_config_folder_prelive}/redirects.conf",
        VanitiesJsonFile    = "${local.s3_nrg_com_ops_config_folder_prelive}/vanities.conf"
      })
    filename = "prelive-nrg-www-lae-maintenance-and-redirects.mjs"
  }
}
resource "aws_lambda_function" "prelive_nrg_www_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-nrg-www-lae-maintenance-and-redirects.zip"
  function_name    = "${local.common_name_prefix}-prelive-nrg-www-lae-maint-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-nrg-www-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_nrg_www_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_nrg_www_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-nrg-www-lae-maint-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-nrg-www-lae-maint-and-redirects-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on www nrg Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_nrg_www_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-nrg-www-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
      {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
        HttpHeaderJsonFile = "${local.s3_nrg_com_ops_config_folder_prelive}/http_headers.conf"
    })
    filename = "prelive-nrg-www-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "prelive_nrg_www_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-nrg-www-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-prelive-nrg-www-lae-add-security-headers-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-nrg-www-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_nrg_www_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.prelive_nrg_www_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-nrg-www-lae-add-security-headers-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-nrg-www-lae-add-security-headers-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on www nrg Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_nrg_www_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-nrg-www-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
      {
        TTLInMilliSecs = 5000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
        RobotsTxtFile  = "${local.s3_nrg_com_ops_config_folder_prelive}/robots.txt"
    })
    filename = "prelive-nrg-www-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "prelive_nrg_www_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-nrg-www-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-prelive-nrg-www-lae-handle-srch-eng-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-nrg-www-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_nrg_www_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_nrg_www_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-nrg-www-lae-handle-srch-eng-robots-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-nrg-www-lae-handle-srch-eng-robots-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on www nrg Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "prelive_nrg_www_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/prelive-nrg-www-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
      {
        TTLInMilliSecs = 10000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}",
        FaviconIcoFile = "${local.s3_nrg_com_ops_config_folder_prelive}/favicon.ico"
    })
    filename = "prelive-nrg-www-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "prelive_nrg_www_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/prelive-nrg-www-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-prelive-nrg-www-lae-serve-favicon-fn"
  role             = module.aem_lambda_at_edge_execution_role_prod.role_arn
  handler          = "prelive-nrg-www-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.prelive_nrg_www_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.prelive_nrg_www_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-prelive-nrg-www-lae-serve-favicon-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-prelive-nrg-www-lae-serve-favicon-fn"
    }
  )
}