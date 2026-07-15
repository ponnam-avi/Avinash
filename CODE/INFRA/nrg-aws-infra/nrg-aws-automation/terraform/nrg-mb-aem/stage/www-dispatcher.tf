####################
# Create Application Load Balancer NRG AEM WWW Dispatcher
####################
resource "aws_alb" "nrg_stage_www_dispatcher_lb" {
  name               = "${local.common_name_prefix}-www-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.aem_dmz_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_dmz_subnets), 0, local.aem_www_dispatcher.autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-www-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-www-lb"
    }
  )
}

####################
# Create Application Load Balancer Target Group for NRG AEM WWW Dispatcher
####################
resource "aws_lb_target_group" "nrg_stage_www_dispatcher_tg" {
  name                 = "${local.common_name_prefix}-www-disp-tg"
  deregistration_delay = local.aem_www_dispatcher.autoscale_config.deregistration_delay
  port                 = local.aem_www_dispatcher.autoscale_config.web_port_http
  protocol             = "HTTP"
  target_type          = local.aem_www_dispatcher.autoscale_config.target_type
  vpc_id               = data.aws_vpc.nrg_stage_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-www-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-www-tg"
    }
  )

  health_check {
    interval = local.aem_www_dispatcher.autoscale_config.health_check_interval
    path     = local.aem_www_dispatcher.autoscale_config.health_check_path
    port     = local.aem_www_dispatcher.autoscale_config.web_port_http
    protocol = "HTTP"
  }
}

####################
# Create Application Load Balancer HTTP Listener for NRG AEM WWW Dispatcher
####################
resource "aws_lb_listener" "www_dispatcher_http_listener" {
  load_balancer_arn = aws_alb.nrg_stage_www_dispatcher_lb.arn
  port              = local.aem_www_dispatcher.autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = local.aem_www_dispatcher.autoscale_config.web_port_https
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

####################
# Create Application Load Balancer HTTPS Listener for NRG AEM WWW Dispatcher
####################
resource "aws_lb_listener" "www_dispatcher_https_listener" {
  load_balancer_arn = aws_alb.nrg_stage_www_dispatcher_lb.arn
  port              = local.aem_www_dispatcher.autoscale_config.web_port_https
  protocol          = "HTTPS"
  ssl_policy        = local.aem_www_dispatcher.autoscale_config.ssl_policy
  certificate_arn   = aws_acm_certificate_validation.nrg_aem_www.certificate_arn

  default_action {
    type             = "fixed-response"
      fixed_response {
      content_type = "text/plain"
      message_body = "Forbidden"
      status_code  = "403"
      }
   }
}

####################
# Create Application Load Balancer HTTPS Listener rule for NRG AEM WWW Dispatcher
####################
resource "aws_lb_listener_rule" "aem_mb_x_custom_header_https" {
  listener_arn = aws_lb_listener.www_dispatcher_https_listener.arn
  priority     = 200
  
    action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_stage_www_dispatcher_tg.arn
  }
  
  condition {
      http_header {
      http_header_name = jsondecode(local.nrg_aem_mb_custom_header_kv).headername
      values           = [jsondecode(local.nrg_aem_mb_custom_header_kv).headervalue]
      }
   }
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - Nrgprotects Brand
####################
# resource "aws_lb_listener_certificate" "www_dispatcher_nrgprotects_combo_cert" {
#   listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
#   certificate_arn = aws_acm_certificate.nrg_stage_aem_mb_nrgprotects_www_cert.arn
# }

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - Nrgprotects WWW
####################
resource "aws_lb_listener_certificate" "www_dispatcher_nrgprotects_www_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
 # certificate_arn = aws_acm_certificate.nrg_stage_aem_mb_nrgprotects_www_cert.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_www_nrgprotects"].certificate_arn
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - Nrgprotects Content
####################
resource "aws_lb_listener_certificate" "www_dispatcher_nrgprotects_content_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_content_nrgprotects"].certificate_arn
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - GME WWW
####################
resource "aws_lb_listener_certificate" "www_dispatcher_gme_www_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg2_www_greenmountainenergy"].certificate_arn
 # certificate_arn = aws_acm_certificate.nrg_aem_mb_gme_www_cert.arn
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - GME Content
####################
resource "aws_lb_listener_certificate" "www_dispatcher_gme_content_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg2_content_greenmountainenergy"].certificate_arn
 # certificate_arn = aws_acm_certificate.nrg_aem_mb_gme_content_cert.arn
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - nrgstormcenter WWW
####################
resource "aws_lb_listener_certificate" "www_dispatcher_nrgstormcenter_www_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg1_www_nrgstormcenter"].certificate_arn
#certificate_arn = aws_acm_certificate.nrg_stage_aem_mb_nrgstormcenter_www_cert.arn
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - nrgstormcenter Content
####################
resource "aws_lb_listener_certificate" "www_dispatcher_nrgstormcenter_content_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg1_content_nrgstormcenter"].certificate_arn
#  certificate_arn = aws_acm_certificate.nrg_stage_aem_mb_nrgstormcenter_content_cert.arn
}


####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - microsites www
####################
resource "aws_lb_listener_certificate" "www_dispatcher_microsites_www_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_reliantstormcenter_san"].certificate_arn
 # certificate_arn = aws_acm_certificate.nrg_aem_mb_microsites_cert.arn
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - discountpowertx WWW
####################
resource "aws_lb_listener_certificate" "www_dispatcher_dptx_www_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_www_discountpowertx"].certificate_arn
 # certificate_arn = aws_acm_certificate.nrg_aem_mb_dptx_www_cert.arn
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - discountpowertx Content
####################
resource "aws_lb_listener_certificate" "www_dispatcher_dptx_content_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_content_discountpowertx"].certificate_arn
#  certificate_arn = aws_acm_certificate.nrg_aem_mb_dptx_content_cert.arn
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - Nrg Assets
####################
resource "aws_lb_listener_certificate" "www_dispatcher_nrgassets_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_assets_mb_nrg"].certificate_arn
#  certificate_arn = aws_acm_certificate.nrg_aem_mb_nrgassets_cert.arn
}


####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - Cirro Content
####################
resource "aws_lb_listener_certificate" "www_dispatcher_cirro_content_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_content_cirroenergy"].certificate_arn
 # certificate_arn = aws_acm_certificate.nrg_aem_mb_cirro_content_cert.arn
}
####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - Xoom Content
####################
resource "aws_lb_listener_certificate" "www_dispatcher_xoom_content_cert" {
  listener_arn    = aws_lb_listener.www_dispatcher_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_content_xoomenergy"].certificate_arn
 # certificate_arn = aws_acm_certificate.nrg_aem_mb_xoom_content_cert.arn
}

####################
# Get reference to AMI
####################
data "aws_ami" "www_dispatcher_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.aem_www_dispatcher.autoscale_config.ami]
  }
}

####################
# Create www1 Dispatcher cloud-init script to be passed as user-data in AZ1
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_www1_dispatcher_init" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
  - chown -R apache:apache /var/www/html
  - sudo nft add rule inet filter input tcp dport 80 accept
  - sudo nft add rule inet filter input tcp dport 443 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables
hostname: ${local.aem_www_dispatcher.hostname_www1_az1}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_www_dispatcher.hostname_www1_az1}.${local.zone_prefix}.${local.root_domain}
write_files:
- content: |
    ${base64encode(templatefile("${path.module}/configs/sssd/sssd.conf.tftpl",
    {
      domains                       = local.sssd_global_config.domains
      ldap_default_bind_dn          = local.sssd_global_config.ldap_default_bind_dn
      ldap_default_authtok_type     = local.sssd_global_config.ldap_default_authtok_type
      ldap_default_authtok          = local.sssd_global_config.ldap_default_authtok
      nrgenergy_domain              = local.sssd_global_config.nrgenergy.domain
      nrgenergy_ldap_search_base    = local.sssd_global_config.nrgenergy.ldap_search_base
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_dispatcher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_dispatcher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/apache/dispatcher.conf.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/httpd/conf.modules.d/01-dispatcher.conf
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/dispatcher/webops-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_dispatcher.sudo_groups.power_user, ", ", ",")
      webops_user  = local.aem_www_dispatcher.webops_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-webops
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/dispatcher/webops-sudo.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/webops-sudo
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_dispatcher.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/polkit/dispatcher/10-webops.rules.tftpl",
    {
      webops_user = local.aem_www_dispatcher.webops_user
    }
))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-webops.rules
  permissions: '0644'
  defer: false
EOF    
}
# Run script to install Dynatrace OneAgent
part {
  filename     = "1.install_dynatrace_one_agent.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/install_dynatrace_one_agent.sh.tftpl",
    {
      network_zone        = local.dynatrace_oneagent_config.network_zone
      host_group          = local.dynatrace_oneagent_config.host_group
      installation_script = local.dynatrace_oneagent_config.installation_script
      api_token           = local.dynatrace_digital_api_token
      dt_ca_cert_url      = local.dynatrace_oneagent_config.dt_ca_cert_url
      download_dir        = local.download_directory
      logs_directory      = local.logs_directory
  })
}
# Run script to create Route 53 records
part {
  filename     = "2.create_route53_record.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/create_route53_record.sh.tftpl",
    {
      hosted_zone_domain = "${local.zone_prefix}.${local.root_domain}."
      logs_directory     = local.logs_directory
  })
}
# Run script to download www dispatcher configs from s3 bucket.
part {
  filename     = "3.download_aem_www_dispatcher_config.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_www_dispatcher_config.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory
      httpd_docroot_dirs                = join(" ", local.httpd_docroot_dirs)
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_config_path = local.s3_aem_stage_www_dispatcher_config_path
      logs_directory                    = local.httpd_logs_directory
      publisher_fqdn                    = "${local.aem_www_publisher.hostname_pub1_az1}.${local.zone_prefix}.${local.root_domain}"
  })
}
# Run script to download www dispatcher module from s3 bucket 
part {
  filename     = "4.download_aem_dispatcher_module.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_dispatcher_module.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory      
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_module_path = local.s3_aem_stage_dispatcher_module_path
      logs_directory                    = local.httpd_logs_directory
      module_name                       = local.aem_dispatcher_module_name      
  })
}
}

####################
# Create Launch Template for NRG AEM Project www1 Dispatcher Servers in AZ1
####################
resource "aws_launch_template" "nrg_aem_mb_www1_dispatcher_asg_template" {
  name          = "${local.common_name_prefix}-www1-dispatcher-template"
  image_id      = local.aem_www_dispatcher.autoscale_config.ami
  instance_type = local.aem_www_dispatcher.autoscale_config.instance_type
  key_name      = local.aem_www_dispatcher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.www_dispatcher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_www_dispatcher.autoscale_config.root_volume_size
      encrypted   = local.aem_www_dispatcher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_www_dispatcher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_www1_dispatcher_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www1-dispatcher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www1-dispatcher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AWS www1 Dispatcher servers in AZ1
####################
resource "aws_autoscaling_group" "nrg_aem_mb_www1_dispatcher_asg" {
  name                = "${local.common_name_prefix}-www1-dispatcher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)]
  desired_capacity    = local.aem_www_dispatcher.autoscale_config.desired_capacity
  max_size            = local.aem_www_dispatcher.autoscale_config.max_size
  min_size            = local.aem_www_dispatcher.autoscale_config.min_size
  health_check_type   = local.aem_www_dispatcher.autoscale_config.asg_health_check_type
  target_group_arns = [
    aws_lb_target_group.nrg_stage_www_dispatcher_tg.arn
  ]

  lifecycle {
    ignore_changes = [
      desired_capacity,  # Don't reset ASG size if scaling policies change it
      min_size,          # (optional) if you adjust it outside Terraform
      max_size           # (optional)
    ]
  }
  launch_template {
    id      = aws_launch_template.nrg_aem_mb_www1_dispatcher_asg_template.id
    version = "$Latest"
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-web-asg"))}"

}

####################
# Create www2 Dispatcher cloud-init script to be passed as user-data in AZ1
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_www2_dispatcher_init" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
  - chown -R apache:apache /var/www/html
  - sudo nft add rule inet filter input tcp dport 80 accept
  - sudo nft add rule inet filter input tcp dport 443 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables
hostname: ${local.aem_www_dispatcher.hostname_www2_az1}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_www_dispatcher.hostname_www2_az1}.${local.zone_prefix}.${local.root_domain}
write_files:
- content: |
    ${base64encode(templatefile("${path.module}/configs/sssd/sssd.conf.tftpl",
    {
      domains                       = local.sssd_global_config.domains
      ldap_default_bind_dn          = local.sssd_global_config.ldap_default_bind_dn
      ldap_default_authtok_type     = local.sssd_global_config.ldap_default_authtok_type
      ldap_default_authtok          = local.sssd_global_config.ldap_default_authtok
      nrgenergy_domain              = local.sssd_global_config.nrgenergy.domain
      nrgenergy_ldap_search_base    = local.sssd_global_config.nrgenergy.ldap_search_base
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_dispatcher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_dispatcher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/apache/dispatcher.conf.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/httpd/conf.modules.d/01-dispatcher.conf
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/dispatcher/webops-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_dispatcher.sudo_groups.power_user, ", ", ",")
      webops_user  = local.aem_www_dispatcher.webops_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-webops
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/dispatcher/webops-sudo.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/webops-sudo
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_dispatcher.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/polkit/dispatcher/10-webops.rules.tftpl",
    {
      webops_user = local.aem_www_dispatcher.webops_user
    }
))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-webops.rules
  permissions: '0644'
  defer: false
EOF    
}
# Run script to install Dynatrace OneAgent
part {
  filename     = "1.install_dynatrace_one_agent.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/install_dynatrace_one_agent.sh.tftpl",
    {
      network_zone        = local.dynatrace_oneagent_config.network_zone
      host_group          = local.dynatrace_oneagent_config.host_group
      installation_script = local.dynatrace_oneagent_config.installation_script
      api_token           = local.dynatrace_digital_api_token
      dt_ca_cert_url      = local.dynatrace_oneagent_config.dt_ca_cert_url
      download_dir        = local.download_directory
      logs_directory      = local.logs_directory
  })
}
# Run script to create Route 53 records
part {
  filename     = "2.create_route53_record.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/create_route53_record.sh.tftpl",
    {
      hosted_zone_domain = "${local.zone_prefix}.${local.root_domain}."
      logs_directory     = local.logs_directory
  })
}
# Run script to download www dispatcher configs from s3 bucket.
part {
  filename     = "3.download_aem_www_dispatcher_config.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_www_dispatcher_config.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory
      httpd_docroot_dirs                = join(" ", local.httpd_docroot_dirs)
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_config_path = local.s3_aem_stage_www_dispatcher_config_path
      logs_directory                    = local.httpd_logs_directory
      publisher_fqdn                    = "${local.aem_www_publisher.hostname_pub2_az1}.${local.zone_prefix}.${local.root_domain}"
  })
}
# Run script to download www dispatcher module from s3 bucket 
part {
  filename     = "4.download_aem_dispatcher_module.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_dispatcher_module.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory      
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_module_path = local.s3_aem_stage_dispatcher_module_path
      logs_directory                    = local.httpd_logs_directory
      module_name                       = local.aem_dispatcher_module_name      
  })
}
}

####################
# Create Launch Template for NRG AEM Project www2 Dispatcher Servers in AZ1
####################
resource "aws_launch_template" "nrg_aem_mb_www2_dispatcher_asg_template" {
  name          = "${local.common_name_prefix}-www2-dispatcher-template"
  image_id      = local.aem_www_dispatcher.autoscale_config.ami
  instance_type = local.aem_www_dispatcher.autoscale_config.instance_type
  key_name      = local.aem_www_dispatcher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.www_dispatcher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_www_dispatcher.autoscale_config.root_volume_size
      encrypted   = local.aem_www_dispatcher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_www_dispatcher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_www2_dispatcher_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www2-dispatcher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www2-dispatcher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AWS www2 Dispatcher servers in AZ1
####################
resource "aws_autoscaling_group" "nrg_aem_mb_www2_dispatcher_asg" {
  name                = "${local.common_name_prefix}-www2-dispatcher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)]
  desired_capacity    = local.aem_www_dispatcher.autoscale_config.desired_capacity
  max_size            = local.aem_www_dispatcher.autoscale_config.max_size
  min_size            = local.aem_www_dispatcher.autoscale_config.min_size
  health_check_type   = local.aem_www_dispatcher.autoscale_config.asg_health_check_type
  target_group_arns = [
    aws_lb_target_group.nrg_stage_www_dispatcher_tg.arn
  ]

  lifecycle {
    ignore_changes = [
      desired_capacity,  # Don't reset ASG size if scaling policies change it
      min_size,          # (optional) if you adjust it outside Terraform
      max_size           # (optional)
    ]
  }

  launch_template {
    id      = aws_launch_template.nrg_aem_mb_www2_dispatcher_asg_template.id
    version = "$Latest"
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-web-asg"))}"

}



####################
# Create www3 Dispatcher cloud-init script to be passed as user-data in AZ2
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_mb_www3_dispatcher_init" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
  - chown -R apache:apache /var/www/html
  - sudo nft add rule inet filter input tcp dport 80 accept
  - sudo nft add rule inet filter input tcp dport 443 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables
hostname: ${local.aem_www_dispatcher.hostname_www3_az2}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_www_dispatcher.hostname_www3_az2}.${local.zone_prefix}.${local.root_domain}
write_files:
- content: |
    ${base64encode(templatefile("${path.module}/configs/sssd/sssd.conf.tftpl",
    {
      domains                       = local.sssd_global_config.domains
      ldap_default_bind_dn          = local.sssd_global_config.ldap_default_bind_dn
      ldap_default_authtok_type     = local.sssd_global_config.ldap_default_authtok_type
      ldap_default_authtok          = local.sssd_global_config.ldap_default_authtok
      nrgenergy_domain              = local.sssd_global_config.nrgenergy.domain
      nrgenergy_ldap_search_base    = local.sssd_global_config.nrgenergy.ldap_search_base
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_dispatcher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_dispatcher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/apache/dispatcher.conf.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/httpd/conf.modules.d/01-dispatcher.conf
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/dispatcher/webops-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_dispatcher.sudo_groups.power_user, ", ", ",")
      webops_user  = local.aem_www_dispatcher.webops_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-webops
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/dispatcher/webops-sudo.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/webops-sudo
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_dispatcher.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/polkit/dispatcher/10-webops.rules.tftpl",
    {
      webops_user = local.aem_www_dispatcher.webops_user
    }
))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-webops.rules
  permissions: '0644'
  defer: false
EOF    
}
# Run script to install Dynatrace OneAgent
part {
  filename     = "1.install_dynatrace_one_agent.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/install_dynatrace_one_agent.sh.tftpl",
    {
      network_zone        = local.dynatrace_oneagent_config.network_zone
      host_group          = local.dynatrace_oneagent_config.host_group
      installation_script = local.dynatrace_oneagent_config.installation_script
      api_token           = local.dynatrace_digital_api_token
      dt_ca_cert_url      = local.dynatrace_oneagent_config.dt_ca_cert_url
      download_dir        = local.download_directory
      logs_directory      = local.logs_directory
  })
}
# Run script to create Route 53 records
part {
  filename     = "2.create_route53_record.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/create_route53_record.sh.tftpl",
    {
      hosted_zone_domain = "${local.zone_prefix}.${local.root_domain}."
      logs_directory     = local.logs_directory
  })
}
# Run script to download www dispatcher configs from s3 bucket.
part {
  filename     = "3.download_aem_www_dispatcher_config.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_www_dispatcher_config.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory
      httpd_docroot_dirs                = join(" ", local.httpd_docroot_dirs)
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_config_path = local.s3_aem_stage_www_dispatcher_config_path
      logs_directory                    = local.httpd_logs_directory
      publisher_fqdn                    = "${local.aem_www_publisher.hostname_pub3_az2}.${local.zone_prefix}.${local.root_domain}"
  })
}
# Run script to download www dispatcher module from s3 bucket 
part {
  filename     = "4.download_aem_dispatcher_module.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_dispatcher_module.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory      
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_module_path = local.s3_aem_stage_dispatcher_module_path
      logs_directory                    = local.httpd_logs_directory
      module_name                       = local.aem_dispatcher_module_name      
  })
}
}

####################
# Create Launch Template for NRG AEM Project www3 Dispatcher Servers in AZ2
####################
resource "aws_launch_template" "nrg_aem_mb_www3_dispatcher_asg_template" {
  name          = "${local.common_name_prefix}-www3-dispatcher-template"
  image_id      = local.aem_www_dispatcher.autoscale_config.ami
  instance_type = local.aem_www_dispatcher.autoscale_config.instance_type
  key_name      = local.aem_www_dispatcher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.www_dispatcher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_www_dispatcher.autoscale_config.root_volume_size
      encrypted   = local.aem_www_dispatcher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_www_dispatcher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 1)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_mb_www3_dispatcher_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www3-dispatcher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www3-dispatcher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AWS www3 Dispatcher servers in AZ2
####################
resource "aws_autoscaling_group" "nrg_aem_mb_www3_dispatcher_asg" {
  name                = "${local.common_name_prefix}-www3-dispatcher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 1)]
  desired_capacity    = local.aem_www_dispatcher.autoscale_config.desired_capacity
  max_size            = local.aem_www_dispatcher.autoscale_config.max_size
  min_size            = local.aem_www_dispatcher.autoscale_config.min_size
  health_check_type   = local.aem_www_dispatcher.autoscale_config.asg_health_check_type
  target_group_arns = [
    aws_lb_target_group.nrg_stage_www_dispatcher_tg.arn
  ]

  lifecycle {
    ignore_changes = [
      desired_capacity,  # Don't reset ASG size if scaling policies change it
      min_size,          # (optional) if you adjust it outside Terraform
      max_size           # (optional)
    ]
  }
  launch_template {
    id      = aws_launch_template.nrg_aem_mb_www3_dispatcher_asg_template.id
    version = "$Latest"
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-web-asg"))}"

}


####################
# Create www4 Dispatcher cloud-init script to be passed as user-data in AZ2
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_mb_www4_dispatcher_init" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
  - chown -R apache:apache /var/www/html
  - sudo nft add rule inet filter input tcp dport 80 accept
  - sudo nft add rule inet filter input tcp dport 443 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables
hostname: ${local.aem_www_dispatcher.hostname_www4_az2}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_www_dispatcher.hostname_www4_az2}.${local.zone_prefix}.${local.root_domain}
write_files:
- content: |
    ${base64encode(templatefile("${path.module}/configs/sssd/sssd.conf.tftpl",
    {
      domains                       = local.sssd_global_config.domains
      ldap_default_bind_dn          = local.sssd_global_config.ldap_default_bind_dn
      ldap_default_authtok_type     = local.sssd_global_config.ldap_default_authtok_type
      ldap_default_authtok          = local.sssd_global_config.ldap_default_authtok
      nrgenergy_domain              = local.sssd_global_config.nrgenergy.domain
      nrgenergy_ldap_search_base    = local.sssd_global_config.nrgenergy.ldap_search_base
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_dispatcher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_dispatcher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/apache/dispatcher.conf.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/httpd/conf.modules.d/01-dispatcher.conf
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/dispatcher/webops-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_dispatcher.sudo_groups.power_user, ", ", ",")
      webops_user  = local.aem_www_dispatcher.webops_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-webops
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/dispatcher/webops-sudo.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/webops-sudo
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_dispatcher.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/polkit/dispatcher/10-webops.rules.tftpl",
    {
      webops_user = local.aem_www_dispatcher.webops_user
    }
))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-webops.rules
  permissions: '0644'
  defer: false
EOF    
}

# Run script to install Dynatrace OneAgent
part {
  filename     = "1.install_dynatrace_one_agent.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/install_dynatrace_one_agent.sh.tftpl",
    {
      network_zone        = local.dynatrace_oneagent_config.network_zone
      host_group          = local.dynatrace_oneagent_config.host_group
      installation_script = local.dynatrace_oneagent_config.installation_script
      api_token           = local.dynatrace_digital_api_token
      dt_ca_cert_url      = local.dynatrace_oneagent_config.dt_ca_cert_url
      download_dir        = local.download_directory
      logs_directory      = local.logs_directory
  })
}
# Run script to create Route 53 records
part {
  filename     = "2.create_route53_record.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/create_route53_record.sh.tftpl",
    {
      hosted_zone_domain = "${local.zone_prefix}.${local.root_domain}."
      logs_directory     = local.logs_directory
  })
}
# Run script to download www dispatcher configs from s3 bucket.
part {
  filename     = "3.download_aem_www_dispatcher_config.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_www_dispatcher_config.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory
      httpd_docroot_dirs                = join(" ", local.httpd_docroot_dirs)
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_config_path = local.s3_aem_stage_www_dispatcher_config_path
      logs_directory                    = local.httpd_logs_directory
      publisher_fqdn                    = "${local.aem_www_publisher.hostname_pub4_az2}.${local.zone_prefix}.${local.root_domain}"
  })
}
# Run script to download www dispatcher module from s3 bucket 
part {
  filename     = "4.download_aem_dispatcher_module.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_dispatcher_module.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory      
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_module_path = local.s3_aem_stage_dispatcher_module_path
      logs_directory                    = local.httpd_logs_directory
      module_name                       = local.aem_dispatcher_module_name      
  })
}
}

####################
# Create Launch Template for NRG AEM Project www4 Dispatcher Servers in AZ2
####################
resource "aws_launch_template" "nrg_aem_mb_www4_dispatcher_asg_template" {
  name          = "${local.common_name_prefix}-www4-dispatcher-template"
  image_id      = local.aem_www_dispatcher.autoscale_config.ami
  instance_type = local.aem_www_dispatcher.autoscale_config.instance_type
  key_name      = local.aem_www_dispatcher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.www_dispatcher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_www_dispatcher.autoscale_config.root_volume_size
      encrypted   = local.aem_www_dispatcher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_www_dispatcher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 1)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_mb_www4_dispatcher_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www4-dispatcher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www4-dispatcher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AWS www4 Dispatcher servers in AZ2
####################
resource "aws_autoscaling_group" "nrg_aem_mb_www4_dispatcher_asg" {
  name                = "${local.common_name_prefix}-www4-dispatcher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 1)]
  desired_capacity    = local.aem_www_dispatcher.autoscale_config.desired_capacity
  max_size            = local.aem_www_dispatcher.autoscale_config.max_size
  min_size            = local.aem_www_dispatcher.autoscale_config.min_size
  health_check_type   = local.aem_www_dispatcher.autoscale_config.asg_health_check_type
  target_group_arns = [
    aws_lb_target_group.nrg_stage_www_dispatcher_tg.arn
  ]

  lifecycle {
    ignore_changes = [
      desired_capacity,  # Don't reset ASG size if scaling policies change it
      min_size,          # (optional) if you adjust it outside Terraform
      max_size           # (optional)
    ]
  }
  launch_template {
    id      = aws_launch_template.nrg_aem_mb_www4_dispatcher_asg_template.id
    version = "$Latest"
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-web-asg"))}"

}
//

####################
# Create AWS Certificate Manager for NRG AEM WWW Dispatcher server
####################
# resource "aws_acm_certificate" "nrg_aem_www_dispatcher_cert" {
#   domain_name       = "${local.project}-www-dispatcher.${local.zone_prefix}.${local.root_domain}"
#   validation_method = "DNS"

#   tags = merge(
#     local.common_tags,
#     {
#       Name           = "${local.common_name_prefix}-nrg-aem-www-dispatcher-cert"
#       OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-aem-www-dispatcher-cert"
#     }
#   )

#   lifecycle {
#     create_before_destroy = true
#   }
# }

####################
# Create AWS Certificate Validation for NRG AEM WWW Dispatcher server
####################
# resource "aws_acm_certificate_validation" "nrg_aem_www_dispatcher_cert" {
#   certificate_arn = aws_acm_certificate.nrg_aem_www_dispatcher_cert.arn

#   timeouts {
#     create = "5m"
#   }
# }

####################
# Create AWS Route 53 Zone Record for AEM Project WWW Default Site
####################
resource "aws_route53_record" "nrg_aem_www_dispatcher" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_stage_private_zone_id
  name            = local.project
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_stage_www_dispatcher_lb.dns_name
    zone_id                = aws_alb.nrg_stage_www_dispatcher_lb.zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Route 53 Zone Record for Cloudfront
####################
resource "aws_route53_record" "nrg_aem_domains" {
  for_each = toset(local.aem_public_domains)

  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_stage_private_zone_id
  name            = each.key
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_stage_www_dispatcher_lb.dns_name
    zone_id                = aws_alb.nrg_stage_www_dispatcher_lb.zone_id
    evaluate_target_health = true
  }
}
