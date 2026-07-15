module "lae_search_engine_robots_function" {
  source            = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  for_each          = local.additional_lae_map
  template_filename = "lae-handle-search-engine-robots"
  template_file_map = {
    TTLInMilliSecs = 5000,
    OpsBucketPath  = "${each.value.OpsBucketName}",
    RobotsTxtFile  = "${each.value.BucketPath}/robots.txt",
    robotsTxtFile  = "${each.value.BucketPath}/robots.txt"
  }
  function_name          = "${local.common_name_prefix}-${each.key}-lae-handle-se-robots-function"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${each.key}-lae-handle-search-engine-robots"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-lae-handle-se-robots-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.key}-lae-handle-se-robots-function"
  })
}

module "lae_serve_favicon_function" {
  source            = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  for_each          = local.additional_lae_map
  template_filename = "lae-serve-favicon"
  template_file_map = {
    TTLInMilliSecs = 5000,
    OpsBucketPath  = "${each.value.OpsBucketName}",
    FaviconIcoFile = "${each.value.BucketPath}/favicon.ico",
    faviconIcoFile = "${each.value.BucketPath}/favicon.ico"
  }
  function_name          = "${local.common_name_prefix}-${each.key}-lae-serve-favicon-function"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${each.key}-lae-serve-favicon"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-lae-serve-favicon-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.key}-lae-serve-favicon-function"
  })
}

module "lae_maintenance_and_redirects" {
  source            = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  for_each          = local.additional_lae_map
  template_filename = "lae-maintenance-and-redirects"
  template_file_map = {
    TTLInMilliSecs      = 5000,
    OpsBucketPath       = "${each.value.OpsBucketName}",
    maintenanceJsonFile = "${each.value.BucketPath}/maintenance.conf",
    MaintenanceJsonFile = "${each.value.BucketPath}/maintenance.conf",
    MaintenanceHtmlFile = "${each.value.BucketPath}/maintenance.html",
    maintenanceHtmlFile = "${each.value.BucketPath}/maintenance.html",
    RedirectsJsonFile   = "${each.value.BucketPath}/redirects.conf",
    redirectsJsonFile   = "${each.value.BucketPath}/redirects.conf",
    VanitiesJsonFile    = "${each.value.BucketPath}/vanities.conf",
    vanitiesJsonFile    = "${each.value.BucketPath}/vanities.conf"
  }
  function_name          = "${local.common_name_prefix}-${each.key}-lae-maintenance-and-redirects-fn"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${each.key}-lae-maintenance-and-redirects"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-lae-maintenance-and-redirects-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.key}-lae-maintenance-and-redirects-function"
  })
}

module "lae_add_security_headers" {
  source            = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  for_each          = local.additional_lae_map
  template_filename = "lae-add-security-headers"
  template_file_map = {
    TTLInMilliSecs      = 5000,
    OpsBucketPath       = "${each.value.OpsBucketName}",
    HttpHeaderJsonFile  = "${each.value.BucketPath}/http_headers.conf",
    httpHeadersJsonFile = "${each.value.BucketPath}/http_headers.conf"
  }
  function_name          = "${local.common_name_prefix}-${each.key}-lae-add-security-headers-function"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${each.key}-lae-add-security-headers"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-lae-add-security-headers-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.key}-lae-add-security-headers-function"
  })
}

module "lae_index_rewrite" {
  source                 = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  for_each               = local.additional_lae_map
  template_filename      = "lae-index-rewrite"
  template_file_map      = {}
  function_name          = "${local.common_name_prefix}-${each.key}-lae-index-rewrite-function"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${each.key}-lae-index-rewrite"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-lae-index-rewrite-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.key}-lae-index-rewrite-function"
  })
}
