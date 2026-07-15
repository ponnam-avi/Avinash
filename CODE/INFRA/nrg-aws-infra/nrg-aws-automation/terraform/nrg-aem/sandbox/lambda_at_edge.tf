####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "sandbox_reliant_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../sandbox/lambdas/archive/sandbox_reliant_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../sandbox/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_reliant_ops_config_folder_sandbox}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_reliant_ops_config_folder_sandbox}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_reliant_ops_config_folder_sandbox}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_reliant_ops_config_folder_sandbox}/vanities.conf"
  })
  filename = "sandbox-reliant-lae-maintenance-and-redirects.mjs"
 }
}

resource "aws_lambda_function" "sandbox_reliant_lae_maintenance_and_redirects_function" {
  filename         = "../sandbox/lambdas/archive/sandbox_reliant_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-reliant-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_reliant_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_reliant_lae_maintenance_and_redirects_zip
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

data "archive_file" "sandbox_reliant_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../sandbox/lambdas/archive/sandbox-reliant-lae-add-security-headers.zip"
  source{
    content = templatefile("../sandbox/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_reliant_ops_config_folder_sandbox}/http_headers.conf"
  })
  filename = "sandbox-reliant-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "sandbox_reliant_lae_add_security_headers_function" {
  filename         = "../sandbox/lambdas/archive/sandbox-reliant-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-reliant-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_reliant_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.sandbox_reliant_lae_add_security_headers_zip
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

data "archive_file" "sandbox_reliant_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../sandbox/lambdas/archive/sandbox-reliant-lae-handle-search-engine-robots.zip"
  source{
    content = templatefile("../sandbox/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      RobotsTxtFile      = "${local.s3_reliant_ops_config_folder_sandbox}/robots.txt"
  })
  filename = "sandbox-reliant-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "sandbox_reliant_lae_handle_search_engine_robots_function" {
  filename         = "../sandbox/lambdas/archive/sandbox-reliant-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-reliant-lae-handle-search-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-reliant-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_reliant_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_reliant_lae_handle_search_engine_robots_zip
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

data "archive_file" "sandbox_reliant_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../sandbox/lambdas/archive/sandbox-reliant-lae-serve-favicon.zip"
  source{
    content = templatefile("../sandbox/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs     = 10000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      FaviconIcoFile      = "${local.s3_reliant_ops_config_folder_sandbox}/favicon.ico"
    })
  filename = "sandbox-reliant-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "sandbox_reliant_lae_serve_favicon_function" {
  filename         = "../sandbox/lambdas/archive/sandbox-reliant-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-rel-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-reliant-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_reliant_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_reliant_lae_serve_favicon_zip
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

data "archive_file" "sandbox_de_canada_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/sandbox_de_canada_lae_maintenance_and_redirects.zip"
  source{
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_de_canada_ops_config_folder_sandbox}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_de_canada_ops_config_folder_sandbox}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_de_canada_ops_config_folder_sandbox}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_de_canada_ops_config_folder_sandbox}/vanities.conf"
  })
  filename = "sandbox-de-canada-lae-maintenance-and-redirects.js"
  }
}

resource "aws_lambda_function" "sandbox_de_canada_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/sandbox_de_canada_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-de-canada-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_de_canada_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_de_canada_lae_maintenance_and_redirects_zip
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

data "archive_file" "sandbox_de_canada_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/sandbox-de-canada-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_de_canada_ops_config_folder_sandbox}/http_headers.conf"
    })
  filename = "sandbox-de-canada-lae-add-security-headers.js"
  }
}

resource "aws_lambda_function" "sandbox_de_canada_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/sandbox-de-canada-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-de-canada-lae-add-security-headers.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_de_canada_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.sandbox_de_canada_lae_add_security_headers_zip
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

data "archive_file" "sandbox_de_canada_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/sandbox-de-canada-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      RobotsTxtFile      = "${local.s3_de_canada_ops_config_folder_sandbox}/robots.txt"
    })
  filename = "sandbox-de-canada-lae-handle-search-engine-robots.js"
  }
}

resource "aws_lambda_function" "sandbox_de_canada_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/sandbox-de-canada-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-handle-se-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-de-canada-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_de_canada_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_de_canada_lae_handle_search_engine_robots_zip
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

data "archive_file" "sandbox_de_canada_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/sandbox-de-canada-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs     = 10000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      FaviconIcoFile      = "${local.s3_de_canada_ops_config_folder_sandbox}/favicon.ico"
    })
  filename = "sandbox-de-canada-lae-serve-favicon.js"
  }
}

resource "aws_lambda_function" "sandbox_de_canada_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/sandbox-de-canada-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-de-canada-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-de-canada-lae-serve-favicon.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_de_canada_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_de_canada_lae_serve_favicon_zip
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

data "archive_file" "sandbox_de_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/sandbox_de_lae_maintenance_and_redirects.zip"
  source {
     content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      MaintenanceJsonFile = "${local.s3_de_ops_config_folder_sandbox}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_de_ops_config_folder_sandbox}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_de_ops_config_folder_sandbox}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_de_ops_config_folder_sandbox}/vanities.conf"
    })
  filename = "sandbox-de-lae-maintenance-and-redirects.js"
  }
}

resource "aws_lambda_function" "sandbox_de_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/sandbox_de_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-de-lae-maintenance-and-redirects-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-de-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_de_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_de_lae_maintenance_and_redirects_zip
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

data "archive_file" "sandbox_de_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/sandbox-de-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      HttpHeaderJsonFile = "${local.s3_de_ops_config_folder_sandbox}/http_headers.conf"
  })
  filename = "sandbox-de-lae-add-security-headers.js"
  }
}

resource "aws_lambda_function" "sandbox_de_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/sandbox-de-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-de-lae-add-security-headers-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-de-lae-add-security-headers.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_de_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.sandbox_de_lae_add_security_headers_zip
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

data "archive_file" "sandbox_de_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/sandbox-de-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      RobotsTxtFile      = "${local.s3_de_ops_config_folder_sandbox}/robots.txt"
  })
  filename = "sandbox-de-lae-handle-search-engine-robots.js"
  }
}

resource "aws_lambda_function" "sandbox_de_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/sandbox-de-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-de-lae-handle-se-engine-robots-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-de-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_de_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_de_lae_handle_search_engine_robots_zip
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

data "archive_file" "sandbox_de_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/sandbox-de-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs     = 10000,
      OpsBucketPath      = "${aws_s3_bucket.nrg_sandbox_digital_ops_assets.id}",
      FaviconIcoFile      = "${local.s3_de_ops_config_folder_sandbox}/favicon.ico"
  })
  filename = "sandbox-de-lae-serve-favicon.js"
  }
}

resource "aws_lambda_function" "sandbox_de_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/sandbox-de-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-de-lae-serve-favicon-function"
  role             = module.aem_lambda_at_edge_execution_role_sandbox.role_arn
  handler          = "sandbox-de-lae-serve-favicon.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.sandbox_de_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.sandbox_de_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-de-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-lae-serve-favicon-function"
    }
  )
}