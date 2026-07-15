####################
# Create Application Load Balancer NRG AEM Author Dispatcher
####################
resource "aws_alb" "nrg_sandbox_author_dispatcher_lb" {
  name               = "${local.common_name_prefix}-author-disp-lb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.aem_app_alb_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.aem_app_subnets), 0, local.aem_author_dispatcher.autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-author-disp-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-author-disp-lb"
    }
  )
}

####################
# Create Application Load Balancer Target Group for NRG AEM Author Dispatcher
####################
resource "aws_lb_target_group" "nrg_sandbox_author_dispatcher_tg" {
  name                 = "${local.common_name_prefix}-author-disp-tg"
  deregistration_delay = local.aem_author_dispatcher.autoscale_config.deregistration_delay
  port                 = local.aem_author_dispatcher.autoscale_config.web_port_http
  protocol             = "HTTP"
  target_type          = local.aem_author_dispatcher.autoscale_config.target_type
  vpc_id               = data.aws_vpc.nrg_sandbox_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-author-disp-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-author-disp-tg"
    }
  )

  health_check {
    interval = local.aem_author_dispatcher.autoscale_config.health_check_interval
    path     = local.aem_author_dispatcher.autoscale_config.health_check_path
    port     = local.aem_author_dispatcher.autoscale_config.web_port_http
    protocol = "HTTP"
  }
}

####################
# Create Application Load Balancer HTTP Listener for NRG AEM Author Dispatcher
####################
resource "aws_lb_listener" "nrg_sandbox_author_dispatcher_http_listener" {
  load_balancer_arn = aws_alb.nrg_sandbox_author_dispatcher_lb.arn
  port              = local.aem_author_dispatcher.autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = local.aem_author_dispatcher.autoscale_config.web_port_https
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

####################
# Create Application Load Balancer HTTPS Listener for NRG AEM Author Dispatcher (CMS)
####################
resource "aws_lb_listener" "author_dispatcher_https_listener" {
  load_balancer_arn = aws_alb.nrg_sandbox_author_dispatcher_lb.arn
  port              = local.aem_author_dispatcher.autoscale_config.web_port_https
  protocol          = "HTTPS"
  ssl_policy        = local.aem_author_dispatcher.autoscale_config.ssl_policy
  certificate_arn   = aws_acm_certificate_validation.nrg_aem_cms_disp_cert.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_sandbox_author_dispatcher_tg.arn
  }
}

####################
# Get reference to AMI
####################
data "aws_ami" "author_dispatcher_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.aem_author_dispatcher.autoscale_config.ami]
  }
}

####################
# Create Author Dispatcher cloud-init script to be passed as user-data
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_author_dispatcher_init" {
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
  - systemctl start httpd
  - sudo nft add rule inet filter input tcp dport 80 accept
  - sudo nft add rule inet filter input tcp dport 443 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables
hostname: ${local.aem_author_dispatcher.hostname}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_author_dispatcher.hostname}.${local.zone_prefix}.${local.root_domain}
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
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_author_dispatcher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_author_dispatcher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/apache/httpd.conf.tftpl",
    {
      dispatcher_type = "author"
    }))}
  encoding: b64
  owner: root:root
  path: /etc/httpd/conf/httpd.conf
  permissions: '0644'
  defer: false  
- content: |
    ${base64encode(templatefile("${path.module}/configs/apache/httpd-dispatcher.conf.tftpl",
    {
      dispatcher_type = "author"
    }))}
  encoding: b64
  owner: root:root
  path: /etc/httpd/conf.d/httpd-dispatcher.conf
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/apache/dispatcher.any.tftpl",
    {
      dispatcher_type = "author"
      publisher_fqdn  = "${local.aem_author_publisher.hostname}.${local.zone_prefix}.${local.root_domain}"
      publisher_port  = local.aem_author_publisher.aem_port
    }))}
  encoding: b64
  owner: root:root
  path: /etc/httpd/conf/author-dispatcher.any
  permissions: '0644'
  defer: false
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
      ad_groups    = replace(local.aem_author_dispatcher.sudo_groups.power_user, ", ", ",")
      webops_user  = local.aem_author_dispatcher.webops_user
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
      ad_groups    = replace(local.aem_author_dispatcher.sudo_groups.admin_user, ", ", ",")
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
      webops_user = local.aem_author_dispatcher.webops_user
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
  filename     = "4.install_dynatrace_one_agent.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/install_dynatrace_one_agent.sh.tftpl",
    {
      network_zone        = local.dynatrace_oneagent_config.network_zone
      host_group          = local.dynatrace_oneagent_config.host_group
      installation_script = local.dynatrace_oneagent_config.installation_script
      api_token           = local.dynatrace_oneagent_config.api_token
      dt_ca_cert_url      = local.dynatrace_oneagent_config.dt_ca_cert_url
      download_dir        = local.download_directory
      logs_directory      = local.logs_directory
  })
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
# Run script to download www dispatcher module from s3 bucket 
part {
  filename     = "3.download_aem_dispatcher_module.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_dispatcher_module.sh.tftpl",
    {
      httpd_dir                         = local.httpd_directory      
      s3_bucket                         = local.aem_software_s3_bucket
      s3_aem_www_dispatcher_module_path = local.s3_aem_sandbox_dispatcher_module_path
      logs_directory                    = local.httpd_logs_directory
      module_name                       = local.aem_dispatcher_module_name      
  })
}
}

####################
# Create Launch Template for NRG AEM Project Author Dispatcher Servers
####################
resource "aws_launch_template" "nrg_aem_author_dispatcher_asg_template" {
  name                   = "${local.common_name_prefix}-author-dispatcher-template"
  image_id               = local.aem_author_dispatcher.autoscale_config.ami
  instance_type          = local.aem_author_dispatcher.autoscale_config.instance_type
  vpc_security_group_ids = [aws_security_group.aem_app_sg.id]
  key_name               = local.aem_author_dispatcher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.author_dispatcher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_author_dispatcher.autoscale_config.root_volume_size
      encrypted   = local.aem_author_dispatcher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_author_dispatcher.autoscale_config.detailed_monitoring
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_author_dispatcher_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name           = "${local.common_name_prefix}-author-dispatcher-instance"
      OWResourceName = "${local.common_name_prefix}-author-dispatcher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name           = "${local.common_name_prefix}-author-dispatcher-volume"
      OWResourceName = "${local.common_name_prefix}-author-dispatcher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AWS Author Dispatcher servers
####################
resource "aws_autoscaling_group" "nrg_aem_author_dispatcher_asg" {
  name                = "${local.common_name_prefix}-author-dispatcher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.aem_app_subnets), 0)]
  desired_capacity    = local.aem_author_dispatcher.autoscale_config.desired_capacity
  max_size            = local.aem_author_dispatcher.autoscale_config.max_size
  min_size            = local.aem_author_dispatcher.autoscale_config.min_size
  health_check_type   = local.aem_author_dispatcher.autoscale_config.asg_health_check_type
  target_group_arns = [
    aws_lb_target_group.nrg_sandbox_author_dispatcher_tg.arn
  ]

  launch_template {
    id      = aws_launch_template.nrg_aem_author_dispatcher_asg_template.id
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
# Create AWS Certificate Manager for NRG AEM Author Dispatcher server (CMS)
####################
resource "aws_acm_certificate" "nrg_aem_cms_disp_cert" {
  domain_name       = "${local.project}-cms.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-aem-author-disp-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-aem-author-disp-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG AEM Author Dispatcher server
####################
resource "aws_acm_certificate_validation" "nrg_aem_cms_disp_cert" {
  certificate_arn = aws_acm_certificate.nrg_aem_cms_disp_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for AEM CMS
####################
resource "aws_route53_record" "nrg_aem_author_dispatcher" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_sandbox_private_zone_id
  name            = "aem-cms"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_sandbox_author_dispatcher_lb.dns_name
    zone_id                = aws_alb.nrg_sandbox_author_dispatcher_lb.zone_id
    evaluate_target_health = true
  }
}
