####################
# Create Lambda function ( to be used as Lambda@Edge on nrgassets Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_nrgassets_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev_nrgassets_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
      {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        MaintenanceJsonFile = "${local.s3_nrgassets_ops_config_folder_dev}/maintenance.conf",
        MaintenanceHtmlFile = "${local.s3_nrgassets_ops_config_folder_dev}/maintenance.html",
        RedirectsJsonFile   = "${local.s3_nrgassets_ops_config_folder_dev}/redirects.conf",
        VanitiesJsonFile    = "${local.s3_nrgassets_ops_config_folder_dev}/vanities.conf"
    })
    filename = "dev-nrgassets-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "dev_nrgassets_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev_nrgassets_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-nrgassets-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-nrgassets-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_nrgassets_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_nrgassets_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrgassets-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrgassets-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on nrgassets Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_nrgassets_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-nrgassets-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
      {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        HttpHeaderJsonFile = "${local.s3_nrgassets_ops_config_folder_dev}/http_headers.conf"
    })
    filename = "dev-nrgassets-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "dev_nrgassets_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-nrgassets-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-nrgassets-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-nrgassets-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_nrgassets_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.dev_nrgassets_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrgassets-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrgassets-lae-add-security-headers-function"
    }
  )
}
####################
# Create Lambda function ( to be used as Lambda@Edge on nrgassets Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_nrgassets_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-nrgassets-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
      {
        TTLInMilliSecs = 5000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        RobotsTxtFile  = "${local.s3_nrgassets_ops_config_folder_dev}/robots.txt"
    })
    filename = "dev-nrgassets-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "dev_nrgassets_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-nrgassets-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-nrgassets-lae-handle-search-engine-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-nrgassets-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_nrgassets_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_nrgassets_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrgassets-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrgassets-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on nrgassets Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_nrgassets_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-nrgassets-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
      {
        TTLInMilliSecs = 10000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        FaviconIcoFile = "${local.s3_nrgassets_ops_config_folder_dev}/favicon.ico"
    })
    filename = "dev-nrgassets-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "dev_nrgassets_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-nrgassets-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-nrgassets-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-nrgassets-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_nrgassets_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_nrgassets_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrgassets-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrgassets-lae-serve-favicon-function"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_reliant_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev_reliant_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
      {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        MaintenanceJsonFile = "${local.s3_reliant_ops_config_folder_dev}/maintenance.conf",
        MaintenanceHtmlFile = "${local.s3_reliant_ops_config_folder_dev}/maintenance.html",
        RedirectsJsonFile   = "${local.s3_reliant_ops_config_folder_dev}/redirects.conf",
        VanitiesJsonFile    = "${local.s3_reliant_ops_config_folder_dev}/vanities.conf"
    })
    filename = "dev-reliant-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "dev_reliant_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev_reliant_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-reliant-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_reliant_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_reliant_lae_maintenance_and_redirects_zip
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

data "archive_file" "dev_reliant_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-reliant-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
      {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        HttpHeaderJsonFile = "${local.s3_reliant_ops_config_folder_dev}/http_headers.conf"
    })
    filename = "dev-reliant-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "dev_reliant_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-reliant-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-reliant-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_reliant_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.dev_reliant_lae_add_security_headers_zip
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

data "archive_file" "dev_reliant_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-reliant-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
      {
        TTLInMilliSecs = 5000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        RobotsTxtFile  = "${local.s3_reliant_ops_config_folder_dev}/robots.txt"
    })
    filename = "dev-reliant-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "dev_reliant_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-reliant-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-handle-search-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-reliant-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_reliant_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_reliant_lae_handle_search_engine_robots_zip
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

data "archive_file" "dev_reliant_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-reliant-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
      {
        TTLInMilliSecs = 10000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        FaviconIcoFile = "${local.s3_reliant_ops_config_folder_dev}/favicon.ico"
    })
    filename = "dev-reliant-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "dev_reliant_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-reliant-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-rel-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-reliant-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_reliant_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_reliant_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-lae-serve-favicon-function"
    }
  )
}

#### DE CANADA 

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_canada_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev_de_canada_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
      {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        MaintenanceJsonFile = "${local.s3_de_canada_ops_config_folder_dev}/maintenance.conf",
        MaintenanceHtmlFile = "${local.s3_de_canada_ops_config_folder_dev}/maintenance.html",
        RedirectsJsonFile   = "${local.s3_de_canada_ops_config_folder_dev}/redirects.conf",
        VanitiesJsonFile    = "${local.s3_de_canada_ops_config_folder_dev}/vanities.conf"
    })
    filename = "dev-de-canada-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "dev_de_canada_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev_de_canada_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-canada-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_canada_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_canada_lae_maintenance_and_redirects_zip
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
# Create Lambda function ( to be used as Lambda@Edge on DE Canada www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_canada_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-canada-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
      {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        HttpHeaderJsonFile = "${local.s3_de_canada_ops_config_folder_dev}/http_headers.conf"
    })
    filename = "dev-de-canada-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "dev_de_canada_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-canada-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-canada-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_canada_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.dev_de_canada_lae_add_security_headers_zip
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
# Create Lambda function ( to be used as Lambda@Edge on DE Canada www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_canada_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-canada-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
      {
        TTLInMilliSecs = 5000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        RobotsTxtFile  = "${local.s3_de_canada_ops_config_folder_dev}/robots.txt"
    })
    filename = "dev-de-canada-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "dev_de_canada_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-canada-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-handle-se-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-canada-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_canada_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_canada_lae_handle_search_engine_robots_zip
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
# Create Lambda function ( to be used as Lambda@Edge on DE Canada www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_canada_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-canada-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
      {
        TTLInMilliSecs = 10000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        FaviconIcoFile = "${local.s3_de_canada_ops_config_folder_dev}/favicon.ico"
    })
    filename = "dev-de-canada-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "dev_de_canada_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-canada-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-canada-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_canada_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_canada_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-canada-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-canada-lae-serve-favicon-function"
    }
  )
}

### DE TEXAS

####################
# Create Lambda function ( to be used as Lambda@Edge on DE  www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev_de_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
      {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        MaintenanceJsonFile = "${local.s3_de_ops_config_folder_dev}/maintenance.conf",
        MaintenanceHtmlFile = "${local.s3_de_ops_config_folder_dev}/maintenance.html",
        RedirectsJsonFile   = "${local.s3_de_ops_config_folder_dev}/redirects.conf",
        VanitiesJsonFile    = "${local.s3_de_ops_config_folder_dev}/vanities.conf"
    })
    filename = "dev-de-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "dev_de_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev_de_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-de-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_lae_maintenance_and_redirects_zip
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
# Create Lambda function ( to be used as Lambda@Edge on DE  www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
      {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        HttpHeaderJsonFile = "${local.s3_de_ops_config_folder_dev}/http_headers.conf"
    })
    filename = "dev-de-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "dev_de_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-de-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.dev_de_lae_add_security_headers_zip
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
# Create Lambda function ( to be used as Lambda@Edge on DE  www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
      {
        TTLInMilliSecs = 5000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        RobotsTxtFile  = "${local.s3_de_ops_config_folder_dev}/robots.txt"
    })
    filename = "dev-de-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "dev_de_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-de-lae-handle-se-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_lae_handle_search_engine_robots_zip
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
# Create Lambda function ( to be used as Lambda@Edge on DE www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
      {
        TTLInMilliSecs = 10000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        FaviconIcoFile = "${local.s3_de_ops_config_folder_dev}/favicon.ico"
    })
    filename = "dev-de-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "dev_de_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-de-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-lae-serve-favicon-function"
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

data "archive_file" "dev_csi_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev_csi_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
      {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        MaintenanceJsonFile = "${local.s3_csi_ops_config_folder_dev}/maintenance.conf",
        MaintenanceHtmlFile = "${local.s3_csi_ops_config_folder_dev}/maintenance.html",
        RedirectsJsonFile   = "${local.s3_csi_ops_config_folder_dev}/redirects.conf",
        VanitiesJsonFile    = "${local.s3_csi_ops_config_folder_dev}/vanities.conf"
    })
    filename = "dev-csi-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "dev_csi_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev_csi_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-csi-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-csi-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_csi_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_csi_lae_maintenance_and_redirects_zip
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

data "archive_file" "dev_csi_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-csi-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
      {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        HttpHeaderJsonFile = "${local.s3_csi_ops_config_folder_dev}/http_headers.conf"
    })
    filename = "dev-csi-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "dev_csi_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-csi-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-csi-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-csi-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_csi_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.dev_csi_lae_add_security_headers_zip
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

data "archive_file" "dev_csi_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-csi-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
      {
        TTLInMilliSecs = 5000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        RobotsTxtFile  = "${local.s3_csi_ops_config_folder_dev}/robots.txt"
    })
    filename = "dev-csi-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "dev_csi_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-csi-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-csi-lae-handle-search-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-csi-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_csi_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_csi_lae_handle_search_engine_robots_zip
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

data "archive_file" "dev_csi_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-csi-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
      {
        TTLInMilliSecs = 10000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        FaviconIcoFile = "${local.s3_csi_ops_config_folder_dev}/favicon.ico"
    })
    filename = "dev-csi-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "dev_csi_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-csi-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-csi-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-csi-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_csi_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_csi_lae_serve_favicon_zip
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
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Business Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_ca_business_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-ca-business_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
      {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        MaintenanceJsonFile = "${local.s3_de_canada_business_config_folder_dev}/maintenance.conf",
        MaintenanceHtmlFile = "${local.s3_de_canada_business_config_folder_dev}/maintenance.html",
        RedirectsJsonFile   = "${local.s3_de_canada_business_config_folder_dev}/redirects.conf",
        VanitiesJsonFile    = "${local.s3_de_canada_business_config_folder_dev}/vanities.conf"
    })
    filename = "dev-de-ca-business-lae-maintenance-and-redirects.mjs"
  }
}

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Business Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

resource "aws_lambda_function" "dev_de_ca_business_lae_maintenance_and_redirects_fn" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-ca-business_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-de-ca-business-lae-maintenance-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-ca-business-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_ca_business_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_ca_business_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-ca-business-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-ca-business-lae-maintenance-and-redirects-fn"
    }
  )
}

data "archive_file" "dev_de_ca_business_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-ca-business-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
      {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        HttpHeaderJsonFile = "${local.s3_de_canada_business_config_folder_dev}/http_headers.conf"
    })
    filename = "dev-de-ca-business-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "dev_de_ca_business_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-ca-business-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-de-ca-business-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-ca-business-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_ca_business_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.dev_de_ca_business_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-ca-business-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-ca-business-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on DE Canada Business Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_ca_business_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-ca-business-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
      {
        TTLInMilliSecs = 5000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        RobotsTxtFile  = "${local.s3_de_canada_business_config_folder_dev}/robots.txt"
    })
    filename = "dev-de-ca-business-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "dev_de_ca_business_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-ca-business-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-de-ca-business-lae-handle-srch-engine-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-ca-business-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_ca_business_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_ca_business_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-ca-business-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-ca-business-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on nrgassets Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_de_ca_business_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-de-ca-business-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
      {
        TTLInMilliSecs = 10000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        FaviconIcoFile = "${local.s3_de_canada_business_config_folder_dev}/favicon.ico"
    })
    filename = "dev-de-ca-business-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "dev_de_ca_business_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-de-ca-business-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-de-ca-business-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-de-ca-business-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_de_ca_business_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_de_ca_business_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-ca-business-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-ca-business-lae-serve-favicon-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on www nrg Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_nrg_www_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-nrg-www-lae-maintenance-and-redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
      {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        MaintenanceJsonFile = "${local.s3_nrg_com_ops_config_folder_dev}/maintenance.conf",
        MaintenanceHtmlFile = "${local.s3_nrg_com_ops_config_folder_dev}/maintenance.html",
        RedirectsJsonFile   = "${local.s3_nrg_com_ops_config_folder_dev}/redirects.conf",
        VanitiesJsonFile    = "${local.s3_nrg_com_ops_config_folder_dev}/vanities.conf"
      })
    filename = "dev-nrg-www-lae-maintenance-and-redirects.mjs"
  }
}
resource "aws_lambda_function" "dev_nrg_www_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-nrg-www-lae-maintenance-and-redirects.zip"
  function_name    = "${local.common_name_prefix}-nrg-www-lae-maintenance-and-redirects-fn"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-nrg-www-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_nrg_www_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_nrg_www_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-www-lae-maintenance-and-redirects-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-www-lae-maintenance-and-redirects-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on www nrg Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_nrg_www_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-nrg-www-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
      {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        HttpHeaderJsonFile = "${local.s3_nrg_com_ops_config_folder_dev}/http_headers.conf"
    })
    filename = "dev-nrg-www-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "dev_nrg_www_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-nrg-www-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-nrg-www-lae-add-security-headers-fn"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-nrg-www-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_nrg_www_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.dev_nrg_www_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-www-lae-add-security-headers-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-www-lae-add-security-headers-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on www nrg Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_nrg_www_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-nrg-www-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
      {
        TTLInMilliSecs = 5000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        RobotsTxtFile  = "${local.s3_nrg_com_ops_config_folder_dev}/robots.txt"
    })
    filename = "dev-nrg-www-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "dev_nrg_www_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-nrg-www-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-nrg-www-lae-handle-srch-engine-robots-fn"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-nrg-www-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_nrg_www_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_nrg_www_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-www-lae-handle-search-engine-robots-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-www-lae-handle-search-engine-robots-fn"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on www nrg Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "dev_nrg_www_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/dev-nrg-www-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
      {
        TTLInMilliSecs = 10000,
        OpsBucketPath  = "${aws_s3_bucket.nrg_dev_digital_ops_assets.id}",
        FaviconIcoFile = "${local.s3_nrg_com_ops_config_folder_dev}/favicon.ico"
    })
    filename = "dev-nrg-www-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "dev_nrg_www_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/dev-nrg-www-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-nrg-www-lae-serve-favicon-fn"
  role             = module.aem_lambda_at_edge_execution_role_dev.role_arn
  handler          = "dev-nrg-www-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.dev_nrg_www_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.dev_nrg_www_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-www-lae-serve-favicon-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-www-lae-serve-favicon-fn"
    }
  )
}