####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "stage_shop_reliant_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/stage_shop_reliant_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${data.terraform_remote_state.reliant_stage_workspace.outputs.s3_ops_bucket_id}",
      MaintenanceJsonFile = "${local.s3_reliant_shop_ops_config_folder}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_reliant_shop_ops_config_folder}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_reliant_shop_ops_config_folder}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_reliant_shop_ops_config_folder}/vanities.conf"
  })
  filename = "stage-shop-reliant-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "stage_shop_reliant_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/stage_shop_reliant_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-shop-lae-maintenance-and-redirects-function"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "stage-shop-reliant-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.stage_shop_reliant_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.stage_shop_reliant_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-shop-reliant-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-reliant-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "stage_shop_reliant_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/stage-shop-reliant-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${data.terraform_remote_state.reliant_stage_workspace.outputs.s3_ops_bucket_id}",
      HttpHeaderJsonFile = "${local.s3_reliant_shop_ops_config_folder}/http_headers.conf"
  })
  filename = "stage-shop-reliant-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "stage_shop_reliant_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/stage-shop-reliant-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-shop-lae-add-security-headers-function"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "stage-shop-reliant-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.stage_shop_reliant_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.stage_shop_reliant_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-shop-reliant-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-reliant-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "stage_shop_reliant_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/stage-shop-reliant-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${data.terraform_remote_state.reliant_stage_workspace.outputs.s3_ops_bucket_id}",
      RobotsTxtFile      = "${local.s3_reliant_shop_ops_config_folder}/robots.txt"
  })
  filename = "stage-shop-reliant-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "stage_shop_reliant_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/stage-shop-reliant-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-shop-lae-handle-se-robots-function"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "stage-shop-reliant-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.stage_shop_reliant_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.stage_shop_reliant_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-shop-reliant-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-reliant-lae-handle-search-engine-robots-function"
    }
  )
}


####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "stage_shop_reliant_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/stage-shop-reliant-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs     = 10000,
      OpsBucketPath      = "${data.terraform_remote_state.reliant_stage_workspace.outputs.s3_ops_bucket_id}",
      FaviconIcoFile      = "${local.s3_reliant_shop_ops_config_folder}/favicon.ico"
  })
  filename = "stage-shop-reliant-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "stage_shop_reliant_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/stage-shop-reliant-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-shop-lae-serve-favicon-function"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "stage-shop-reliant-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.stage_shop_reliant_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.stage_shop_reliant_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-shop-reliant-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-reliant-lae-serve-favicon-function"
    }
  )
}

########################
### Reliant OE(Signup)
########################

####################
# Create Lambda function ( to be used as Lambda@Edge on Signup Reliant www Cloudfront ) for handling maintenance blocks, redirects and vanities.
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_signup_stage_lae_maintenance_and_redirects_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant_signup_stage_lae_maintenance_and_redirects.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-maintenance-and-redirects.js.tftpl",
    {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${data.terraform_remote_state.reliant_stage_workspace.outputs.s3_ops_bucket_id}",
      MaintenanceJsonFile = "${local.s3_reliant_signup_ops_config_folder}/maintenance.conf",
      MaintenanceHtmlFile = "${local.s3_reliant_signup_ops_config_folder}/maintenance.html",
      RedirectsJsonFile   = "${local.s3_reliant_signup_ops_config_folder}/redirects.conf",
      VanitiesJsonFile    = "${local.s3_reliant_signup_ops_config_folder}/vanities.conf"
    })
  filename = "reliant-signup-stage-lae-maintenance-and-redirects.mjs"
  }
}

resource "aws_lambda_function" "reliant_signup_stage_lae_maintenance_and_redirects_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant_signup_stage_lae_maintenance_and_redirects.zip"
  function_name    = "${local.common_name_prefix}-signup-lae-maintenance-and-redirects-functn"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "reliant-signup-stage-lae-maintenance-and-redirects.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_signup_stage_lae_maintenance_and_redirects_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.reliant_signup_stage_lae_maintenance_and_redirects_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-signup-stage-lae-maintenance-and-redirects-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-signup-stage-lae-maintenance-and-redirects-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on signup Reliant www Cloudfront ) for adding security headers to http response.
# This will be triggered on 'origin-response' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_signup_stage_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant-signup-stage-lae-add-security-headers.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${data.terraform_remote_state.reliant_stage_workspace.outputs.s3_ops_bucket_id}",
      HttpHeaderJsonFile = "${local.s3_reliant_signup_ops_config_folder}/http_headers.conf"
  })
  filename = "reliant-signup-stage-lae-add-security-headers.mjs"
  }
}

resource "aws_lambda_function" "reliant_signup_stage_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant-signup-stage-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-signup-lae-add-security-headers-function"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "reliant-signup-stage-lae-add-security-headers.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_signup_stage_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.reliant_signup_stage_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-signup-stage-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-signup-stage-lae-add-security-headers-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Signup Reliant www Cloudfront on an ordered behavior for /robots.txt ) 
# This is for handling robots.txt calls to control  disallow search engines from indexing the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_signup_stage_lae_handle_search_engine_robots_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant-signup-stage-lae-handle-search-engine-robots.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-handle-search-engine-robots.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "${data.terraform_remote_state.reliant_stage_workspace.outputs.s3_ops_bucket_id}",
      RobotsTxtFile      = "${local.s3_reliant_signup_ops_config_folder}/robots.txt"
  })
  filename = "reliant-signup-stage-lae-handle-search-engine-robots.mjs"
  }
}

resource "aws_lambda_function" "reliant_signup_stage_lae_handle_search_engine_robots_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant-signup-stage-lae-handle-search-engine-robots.zip"
  function_name    = "${local.common_name_prefix}-signup-lae-handle-se-robots-function"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "reliant-signup-stage-lae-handle-search-engine-robots.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_signup_stage_lae_handle_search_engine_robots_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.reliant_signup_stage_lae_handle_search_engine_robots_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-signup-stage-lae-handle-search-engine-robots-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-signup-stage-lae-handle-search-engine-robots-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on signup Reliant www Cloudfront on an ordered behavior for /favicon.ico ) 
# This is for handling favicon calls on the site. 
# This will be triggered on 'viewer-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_signup_stage_lae_serve_favicon_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant-signup-stage-lae-serve-favicon.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-serve-favicon.js.tftpl",
    {
      TTLInMilliSecs     = 10000,
      OpsBucketPath      = "${data.terraform_remote_state.reliant_stage_workspace.outputs.s3_ops_bucket_id}",
      FaviconIcoFile      = "${local.s3_reliant_signup_ops_config_folder}/favicon.ico"
  })
  filename = "reliant-signup-stage-lae-serve-favicon.mjs"
  }
}

resource "aws_lambda_function" "reliant_signup_stage_lae_serve_favicon_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant-signup-stage-lae-serve-favicon.zip"
  function_name    = "${local.common_name_prefix}-signup-lae-serve-favicon-function"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "reliant-signup-stage-lae-serve-favicon.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_signup_stage_lae_serve_favicon_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.reliant_signup_stage_lae_serve_favicon_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-signup-stage-lae-serve-favicon-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-signup-stage-lae-serve-favicon-function"
    }
  )
}

####################
# Create Lambda function ( to be used as Lambda@Edge on Reliant OE www Cloudfront on an ordered behavior for adding index.html to urls before sending to origin 
# This will be triggered on 'origin-request' event on cloudfront. 
# Note: A new instance of this lambda function will have to be created using the same template file for each brand.
####################

data "archive_file" "reliant_oe_stage_lae_index_rewrite_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/reliant-oe-stage-lae-index-rewrite.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/lae-index-rewrite.js.tftpl", {})
    filename = "reliant-oe-stage-lae-index-rewrite.mjs"
  }
}

resource "aws_lambda_function" "reliant_oe_stage_lae_index_rewrite_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/reliant-oe-stage-lae-index-rewrite.zip"
  function_name    = "${local.common_name_prefix}-oe-lae-index-rewrite-function"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "reliant-oe-stage-lae-index-rewrite.handler"
  runtime          = "nodejs22.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.reliant_oe_stage_lae_index_rewrite_zip.output_base64sha256
  timeout          = 5

  depends_on = [
    data.archive_file.reliant_oe_stage_lae_index_rewrite_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-oe-stage-lae-index-rewrite-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-oe-stage-lae-index-rewrite-function"
    }
  )
}
data "archive_file" "lae_cf_post_handler_zip" {
  type             = "zip"
  output_path      = "./templates/lae-cf-post-handler.zip"
  output_file_mode = "0666"

  source{
    content = templatefile("./templates/lae-cf-post-handler.js.tftpl",{BaseRedirectUrl = "https://${local.external_sites.shop.domain_name}/agent-guided-enrollment"})
    filename = "lae-cf-post-handler.js"
  }
}

resource "aws_lambda_function" "lae_cf_post_handler_function" {
  filename         = "./templates/lae-cf-post-handler.zip"
  function_name    = "${local.common_name_prefix}-lae-cf-post-handler"
  role             = "${data.terraform_remote_state.reliant_stage_workspace.outputs.lambda_at_edge_execution_role_arn}"
  handler          = "lae-cf-post-handler.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.lae_cf_post_handler_zip.output_base64sha256
  timeout          = 5


  depends_on = [
    data.archive_file.lae_cf_post_handler_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}lae-cf-post-handler-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-lae-cf-post-handler-function"
    }
  )
}

