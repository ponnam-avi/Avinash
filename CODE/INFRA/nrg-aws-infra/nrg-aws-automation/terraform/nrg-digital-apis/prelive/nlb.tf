####################
# Create Network Load Balancer for Private API Gateway
####################
resource "aws_lb" "private_api_vpce_nlb" {
    count = length(local.private_api_gateways) > 0 ? 1 : 0
    name               = "${replace(local.common_name_prefix, "prelive", "plv")}-apivpce"
    internal           = true
    load_balancer_type = "network"
    security_groups    = [aws_security_group.app_sg.id]
    subnets            = values(local.api_gw_vpc_endpoint_subnet_ids)

    enable_deletion_protection = false

    tags = merge(local.common_tags, {
        Name           = "${local.common_name_prefix}-apigw-vpce-nlb"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-apigw-vpce-nlb"
    })
}

####################
# Create Network Load Balancer Listeners
####################
resource "aws_lb_listener" "private_api_vpce_nlb_listener" {
    count = length(local.private_api_gateways) > 0 ? 1 : 0
    load_balancer_arn  = aws_lb.private_api_vpce_nlb[count.index].arn
    port               = 443
    protocol           = "TLS"
    certificate_arn = aws_acm_certificate.private_api_vpce_cert[count.index].arn

    default_action {
        target_group_arn = aws_lb_target_group.private_api_vpce_nlb_tg[count.index].arn
        type             = "forward"
    }
}

####################
# Create Network Load Balancer Target Group to API Gateway VPC Endpoints
####################
resource "aws_lb_target_group" "private_api_vpce_nlb_tg" {
    count = length(local.private_api_gateways) > 0 ? 1 : 0
    name        = "${replace(local.common_name_prefix, "prelive", "plv")}-apivpce"
    port        = "443"
    protocol    = "TLS"
    target_type = "ip"
    vpc_id      = data.aws_vpc.nrg_vpc.id

    tags = merge(local.common_tags, {
        Name           = "${local.common_name_prefix}-apigw-vpce-nlb-tg"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-apigw-vpce-nlb-tg"
    })
}

data "aws_network_interface" "api_gw_vpc_endpoint_network_interface_ids_data" {
  for_each = local.api_gw_vpc_endpoint_network_interface_ids
  id = each.value
}

resource "aws_lb_target_group_attachment" "private_api_vpce_nlb_tg_attachment" {
    for_each = length(local.private_api_gateways) > 0 ? data.aws_network_interface.api_gw_vpc_endpoint_network_interface_ids_data : {}
    target_group_arn = aws_lb_target_group.private_api_vpce_nlb_tg[0].arn
    target_id        = each.value.private_ip
    port             = 443
}

####################
# Create AWS Route 53 Zone Record for API Gateway Custom Domain Name
####################
resource "aws_route53_record" "api_gw_route53" {
    for_each = setunion(toset([local.nlb_domain_prefix]), local.private_api_gateways)
    zone_id = local.private_zone_id
    name    = "${each.key}.${local.zone_prefix}.${local.root_domain}"
    type    = "A"

    alias {
        name                   = aws_lb.private_api_vpce_nlb[0].dns_name
        zone_id                = aws_lb.private_api_vpce_nlb[0].zone_id
        evaluate_target_health = true
    }
}

####################
# Create AWS Certificate Manager for API custom domain
####################                                
resource "aws_acm_certificate" "private_api_vpce_cert" {
    count = length(local.private_api_gateways) > 0 ? 1 : 0
    domain_name       = "${local.nlb_domain_prefix}.${local.zone_prefix}.${local.root_domain}"
    validation_method = "DNS"

    subject_alternative_names = formatlist("%s.${local.zone_prefix}.${local.root_domain}", local.private_api_gateways)

    tags = merge(local.common_tags,{
        Name           = "${local.common_name_prefix}-${local.nlb_domain_prefix}-apigw-cert"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.nlb_domain_prefix}-apigw-cert"
    })

    lifecycle {
        create_before_destroy = true
    }
}

####################
# Create AWS Certificate Validation for API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "private_api_vpce_cert_validation" {
    count = length(local.private_api_gateways) > 0 ? 1 : 0
    certificate_arn = aws_acm_certificate.private_api_vpce_cert[count.index].arn

    timeouts {
        create = "5m"
    }
}