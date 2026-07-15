module "pci_cloudfront_payment" {
  source                               = "app.terraform.io/nrg-digital/cloudfront-multi-origins/aws"
  version                              = "0.0.33"
  aliases                              = [local.pci_payment_domain_name]
  comment                              = "CloudFront distribution for PCI Payment"
  waf_acl_arn                          = module.paybank_cloudfront_waf.waf_acl_arn
  ops_bucket_domain_name               = module.digital_ops_assets_s3.bucket_regional_domain_name
  ops_bucket_config_folder             = local.s3_pci_payment_ops_config_folder_prelive
  cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.pci_cf_default_cache_policy.id
  lae_maintenance_and_redirects_fn_arn = aws_lambda_function.pci_payment_prelive_lae_maintenance_and_redirects_function.qualified_arn
  lae_index_rewrite_fn_arn             = aws_lambda_function.pci_prelive_lae_index_rewrite_function.qualified_arn
  lae_add_security_headers_fn_arn      = aws_lambda_function.pci_prelive_lae_add_security_headers_function.qualified_arn
  logging_bucket_domain_name           = module.digital_logs_s3.bucket_domain_name
  logs_prefix                          = "${local.app_display_name}-pci-payment-cloudfront"
  s3_origin_access_control_id          = aws_cloudfront_origin_access_control.paybank_cloudfront_oacs.id
  rest_api_gateways_with_contextpath = {
    "rest_api_gw_1" = {
      api_gw_name  = "payment"
      context_path = ["/api/*"]
      lambda_function_association = {
        viewer-request = {
          event_type   = "viewer-request"
          lambda_arn   = aws_lambda_function.pci_payment_prelive_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-response = {
          event_type   = "origin-response"
          lambda_arn   = aws_lambda_function.pci_prelive_lae_add_security_headers_function.qualified_arn
          include_body = false
        }
      }
      origin_request_policy_id           = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
      cache_policy_id                    = data.aws_cloudfront_cache_policy.caching_disabled.id
    }
  }
  http_api_gateways_with_contextpath = {}
  s3_buckets_with_contextpath = {}
  vpc_origins = {
    "payment_alb" = {
      name = "payment"
      subnet_ids = values(data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_app_subnets)
      security_group_ids = [aws_security_group.app_sg.id]
      context_path = ["/protected/make-a-payment/*", "/protected/make-a-payment", "/protected/auto-pay/*", "/protected/auto-pay",  "/protected/payment-methods/*", "/protected/payment-methods", "/public/guest-pay/*", "/public/guest-pay" ]
      target_group_config = {
        "nrg-nrg-digital-api-payment-tg" = {
        target_group_name = "nrg-nrg-digital-api-payment-tg"
        target_group_port = 443
        vpc_id = data.aws_vpc.nrg_vpc.id
        health_check = {
          enabled = true
          path    = "/health"
        }
      },
      "nrg-make-a-payment-tg" = {
        target_group_name = "nrg-make-a-payment-tg"
        target_group_port = 3800
        vpc_id = data.aws_vpc.nrg_vpc.id
        health_check = {
          enabled = true
          path    = "/protected/make-a-payment/api/health"
        }
        listener_rules = {
          priority     = 1
          path_pattern = "/protected/make-a-payment*"
        }
      },
      "nrg-auto-pay-tg" = {
        target_group_name = "nrg-auto-pay-tg"
        target_group_port = 3802
        vpc_id = data.aws_vpc.nrg_vpc.id
        health_check = {
          enabled = true
          path    = "/protected/auto-pay/api/health"
        }
        listener_rules = {
          priority     = 2
          path_pattern = "/protected/auto-pay*"
        }
      },
      "nrg-payment-methods-tg" = {
        target_group_name = "nrg-payment-methods-tg"
        target_group_port = 3804
        vpc_id = data.aws_vpc.nrg_vpc.id
        health_check = {
          enabled = true
          path    = "/protected/payment-methods/api/health"
        }
        listener_rules = {
          priority     = 3
          path_pattern = "/protected/payment-methods*"
        }
      },
       "nrg-guest-pay-tg" = {
        target_group_name = "nrg-guest-pay-tg"
        target_group_port = 3806
        vpc_id = data.aws_vpc.nrg_vpc.id
        health_check = {
          enabled = true
          path    = "/public/guest-pay/api/health"
        }
        listener_rules = {
          priority     = 4
          path_pattern = "/public/guest-pay*"
        }
      }
    }
      lambda_function_association = {
        viewer-request = {
          event_type   = "viewer-request"
          lambda_arn   = aws_lambda_function.pci_payment_prelive_lae_maintenance_and_redirects_function.qualified_arn
          include_body = false
        }
        origin-response = {
          event_type   = "origin-response"
          lambda_arn   = aws_lambda_function.pci_prelive_lae_add_security_headers_function.qualified_arn
          include_body = false
        }
      }
      origin_request_policy_id           = data.aws_cloudfront_origin_request_policy.all_viewer_except_host_header.id
      cache_policy_id                    = aws_cloudfront_cache_policy.cf_cache_policy.id
    }
  }
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}"
  })
  #site_domain_name = local.pci_payment_domain_name
  private_zone_id  = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_prelive_private_zone_id
  default_root     = ""
  zone_prefix      = local.zone_prefix
  root_domain      = local.root_domain
}