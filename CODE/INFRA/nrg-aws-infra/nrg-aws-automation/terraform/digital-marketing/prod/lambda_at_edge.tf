module "lae_maintenance_and_redirects" {
  source            = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  for_each          = local.additional_lae_map
  template_filename = "lae-maintenance-and-redirects"
  template_file_map = {
      TTLInMilliSecs      = 5000,
      OpsBucketPath       = "${each.value.OpsBucketName}",
      MaintenanceJsonFile = "${each.value.OpsBucketPath}/maintenance.conf",
      MaintenanceHtmlFile = "${each.value.OpsBucketPath}/maintenance.html",
      RedirectsJsonFile   = "${each.value.OpsBucketPath}/redirects.conf",        
      VanitiesJsonFile    = "${each.value.OpsBucketPath}/vanities.conf"
  }
  function_name          = "${local.common_name_prefix}-${each.key}-lae-maint-and-redirects-fn"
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
    HttpHeaderJsonFile  = "${each.value.OpsBucketPath}/http_headers.conf",
    httpHeadersJsonFile = "${each.value.OpsBucketPath}/http_headers.conf"
  }
  function_name          = "${local.common_name_prefix}-${each.key}-lae-add-security-headers-fn"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${each.key}-lae-add-security-headers"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-lae-add-security-headers-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.key}-lae-add-security-headers-function"
  })
}

module "lae_search_engine_robots_function" {
  source            = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  for_each          = local.additional_lae_map
  template_filename = "lae-handle-search-engine-robots"
  template_file_map = {
    TTLInMilliSecs = 5000,
    OpsBucketPath  = "${each.value.OpsBucketName}",
    RobotsTxtFile  = "${each.value.OpsBucketPath}/robots.txt",
    robotsTxtFile  = "${each.value.OpsBucketPath}/robots.txt"
  }
  function_name          = "${local.common_name_prefix}-${each.key}-lae-handle-se-robots-fn"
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
    FaviconIcoFile = "${each.value.OpsBucketPath}/favicon.ico",
    faviconIcoFile = "${each.value.OpsBucketPath}/favicon.ico"
  }
  function_name          = "${local.common_name_prefix}-${each.key}-lae-serve-favicon-function"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${each.key}-lae-serve-favicon"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.key}-lae-serve-favicon-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.key}-lae-serve-favicon-function"
  })
}