####################
# Get reference to AMI
####################
data "aws_ami" "www_publisher_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.aem_www_publisher.autoscale_config.ami]
  }
}

####################
# Create www1 Publisher cloud-init script to be passed as user-data in AZ1
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_www1_publisher_init_az1" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
  - firewall-cmd --permanent --add-port=4503/tcp
  - firewall-cmd --reload
  - mkdir -p /opt/aem/temp
  - chown aem:aem /opt/aem/temp  
  - sudo nft add rule inet filter input tcp dport 4503 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables 
  - su - aem -s /bin/bash -c 'cd /opt/aem/util/filewatcher/scripts/;nohup ./fw_launcher.sh &'
hostname: ${local.aem_www_publisher.hostname_pub1_az1}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_www_publisher.hostname_pub1_az1}.${local.zone_prefix}.${local.root_domain}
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
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_publisher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_publisher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_publisher.sudo_groups.power_user, ", ", ",")
      aem_user     = local.aem_www_publisher.aem_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-power-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_publisher.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudo.tftpl",
    {
      aem_user = local.aem_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/aem-sudo
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/polkit/publisher/10-aem.rules.tftpl",
    {
      aem_user = local.aem_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-aem.rules
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/aem/publisher/aem-start.tftpl",
    {
      aem_cq_port        = local.aem_www_publisher.aem_start_parameters.cq_port
      aem_cq_runmode     = local.aem_www_publisher.aem_start_parameters.cq_run_mode
      max_heap_size      = local.aem_www_publisher.aem_start_parameters.max_heap_size
      cq_file_size_limit = local.aem_www_publisher.aem_start_parameters.cq_file_size_limit
}))}
  encoding: b64
  owner: ${local.aem_www_publisher.aem_user}:${local.aem_www_publisher.aem_user}
  path: ${local.aem_www_publisher.base_dir}/crx-quickstart/bin/start
  permissions: '0775'
  defer: false
- content: |
    ${base64encode(local.prod_license_key)}
  encoding: b64
  owner: ${local.aem_www_publisher.aem_user}:${local.aem_www_publisher.aem_user}
  path: ${local.aem_www_publisher.base_dir}/${local.aem_configs.license_filename}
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
}

####################
# Create Launch Template for NRG AEM www1 Publisher Server in AZ1
####################
resource "aws_launch_template" "nrg_aem_mb_www1_publisher_template_az1" {
  name          = "${local.common_name_prefix}-www1-publisher-template"
  image_id      = local.aem_www_publisher.autoscale_config.ami
  instance_type = local.aem_www_publisher.autoscale_config.instance_type
  key_name      = local.aem_www_publisher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.www_publisher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_www_publisher.autoscale_config.root_volume_size
      encrypted   = local.aem_www_publisher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_www_publisher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_www1_publisher_init_az1.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www1-publisher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www1-publisher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AEM Author Publisher Server in AZ1
####################
resource "aws_autoscaling_group" "nrg_aem_www1_publisher_asg_az1" {
  name                = "${local.common_name_prefix}-www1-publisher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)]
  desired_capacity    = local.aem_www_publisher.autoscale_config.desired_capacity
  max_size            = local.aem_www_publisher.autoscale_config.max_size
  min_size            = local.aem_www_publisher.autoscale_config.min_size
  health_check_type   = local.aem_www_publisher.autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_aem_mb_www1_publisher_template_az1.id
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
# Create www2 Publisher cloud-init script to be passed as user-data in AZ1
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_www2_publisher_init_az1" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
  - firewall-cmd --permanent --add-port=4503/tcp
  - firewall-cmd --reload
  - mkdir -p /opt/aem/temp
  - chown aem:aem /opt/aem/temp  
  - sudo nft add rule inet filter input tcp dport 4503 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables 
  - su - aem -s /bin/bash -c 'cd /opt/aem/util/filewatcher/scripts/;nohup ./fw_launcher.sh &'
hostname: ${local.aem_www_publisher.hostname_pub2_az1}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_www_publisher.hostname_pub2_az1}.${local.zone_prefix}.${local.root_domain}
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
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_publisher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_publisher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_publisher.sudo_groups.power_user, ", ", ",")
      aem_user     = local.aem_www_publisher.aem_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-power-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_publisher.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudo.tftpl",
    {
      aem_user = local.aem_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/aem-sudo
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/polkit/publisher/10-aem.rules.tftpl",
    {
      aem_user = local.aem_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-aem.rules
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/aem/publisher/aem-start.tftpl",
    {
      aem_cq_port        = local.aem_www_publisher.aem_start_parameters.cq_port
      aem_cq_runmode     = local.aem_www_publisher.aem_start_parameters.cq_run_mode
      max_heap_size      = local.aem_www_publisher.aem_start_parameters.max_heap_size
      cq_file_size_limit = local.aem_www_publisher.aem_start_parameters.cq_file_size_limit
}))}
  encoding: b64
  owner: ${local.aem_www_publisher.aem_user}:${local.aem_www_publisher.aem_user}
  path: ${local.aem_www_publisher.base_dir}/crx-quickstart/bin/start
  permissions: '0775'
  defer: false
- content: |
    ${base64encode(local.prod_license_key)}
  encoding: b64
  owner: ${local.aem_www_publisher.aem_user}:${local.aem_www_publisher.aem_user}
  path: ${local.aem_www_publisher.base_dir}/${local.aem_configs.license_filename}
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
}

####################
# Create Launch Template for NRG AEM WWW Publisher Server in AZ1
####################
resource "aws_launch_template" "nrg_aem_mb_www2_publisher_template_az1" {
  name          = "${local.common_name_prefix}-www2-publisher-template"
  image_id      = local.aem_www_publisher.autoscale_config.ami
  instance_type = local.aem_www_publisher.autoscale_config.instance_type
  key_name      = local.aem_www_publisher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.www_publisher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_www_publisher.autoscale_config.root_volume_size
      encrypted   = local.aem_www_publisher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_www_publisher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_www2_publisher_init_az1.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www2-publisher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www2-publisher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AEM Author Publisher Server in AZ1
####################
resource "aws_autoscaling_group" "nrg_aem_www2_publisher_asg_az1" {
  name                = "${local.common_name_prefix}-www2-publisher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)]
  desired_capacity    = local.aem_www_publisher.autoscale_config.desired_capacity
  max_size            = local.aem_www_publisher.autoscale_config.max_size
  min_size            = local.aem_www_publisher.autoscale_config.min_size
  health_check_type   = local.aem_www_publisher.autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_aem_mb_www2_publisher_template_az1.id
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
# Create www3 Publisher cloud-init script to be passed as user-data in AZ2
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_mb_www3_publisher_init_az2" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
  - firewall-cmd --permanent --add-port=4503/tcp
  - firewall-cmd --reload
  - mkdir -p /opt/aem/temp
  - chown aem:aem /opt/aem/temp  
  - sudo nft add rule inet filter input tcp dport 4503 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables 
  - su - aem -s /bin/bash -c 'cd /opt/aem/util/filewatcher/scripts/;nohup ./fw_launcher.sh &'
hostname: ${local.aem_www_publisher.hostname_pub3_az2}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_www_publisher.hostname_pub3_az2}.${local.zone_prefix}.${local.root_domain}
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
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_publisher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_publisher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_publisher.sudo_groups.power_user, ", ", ",")
      aem_user     = local.aem_www_publisher.aem_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-power-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_publisher.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudo.tftpl",
    {
      aem_user = local.aem_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/aem-sudo
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/polkit/publisher/10-aem.rules.tftpl",
    {
      aem_user = local.aem_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-aem.rules
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/aem/publisher/aem-start.tftpl",
    {
      aem_cq_port        = local.aem_www_publisher.aem_start_parameters.cq_port
      aem_cq_runmode     = local.aem_www_publisher.aem_start_parameters.cq_run_mode
      max_heap_size      = local.aem_www_publisher.aem_start_parameters.max_heap_size
      cq_file_size_limit = local.aem_www_publisher.aem_start_parameters.cq_file_size_limit
}))}
  encoding: b64
  owner: ${local.aem_www_publisher.aem_user}:${local.aem_www_publisher.aem_user}
  path: ${local.aem_www_publisher.base_dir}/crx-quickstart/bin/start
  permissions: '0775'
  defer: false
- content: |
    ${base64encode(local.prod_license_key)}
  encoding: b64
  owner: ${local.aem_www_publisher.aem_user}:${local.aem_www_publisher.aem_user}
  path: ${local.aem_www_publisher.base_dir}/${local.aem_configs.license_filename}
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
}

####################
# Create Launch Template for NRG AEM WWW Publisher Server in AZ2
####################
resource "aws_launch_template" "nrg_aem_mb_www3_publisher_template_az2" {
  name          = "${local.common_name_prefix}-www3-publisher-template"
  image_id      = local.aem_www_publisher.autoscale_config.ami
  instance_type = local.aem_www_publisher.autoscale_config.instance_type
  key_name      = local.aem_www_publisher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.www_publisher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_www_publisher.autoscale_config.root_volume_size
      encrypted   = local.aem_www_publisher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_www_publisher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 1)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_mb_www3_publisher_init_az2.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www3-publisher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www3-publisher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AEM Author Publisher Server in AZ2
####################
resource "aws_autoscaling_group" "nrg_aem_mb_www3_publisher_asg_az2" {
  name                = "${local.common_name_prefix}-www3-publisher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 1)]
  desired_capacity    = local.aem_www_publisher.autoscale_config.desired_capacity
  max_size            = local.aem_www_publisher.autoscale_config.max_size
  min_size            = local.aem_www_publisher.autoscale_config.min_size
  health_check_type   = local.aem_www_publisher.autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_aem_mb_www3_publisher_template_az2.id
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
# Create www4 Publisher cloud-init script to be passed as user-data in AZ2
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_mb_www4_publisher_init_az2" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
  - firewall-cmd --permanent --add-port=4503/tcp
  - firewall-cmd --reload
  - mkdir -p /opt/aem/temp
  - chown aem:aem /opt/aem/temp  
  - sudo nft add rule inet filter input tcp dport 4503 accept  
  - nft list ruleset > /etc/nftables/nftables.rules
  - systemctl restart nftables 
  - su - aem -s /bin/bash -c 'cd /opt/aem/util/filewatcher/scripts/;nohup ./fw_launcher.sh &'
hostname: ${local.aem_www_publisher.hostname_pub4_az2}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_www_publisher.hostname_pub4_az2}.${local.zone_prefix}.${local.root_domain}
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
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_publisher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_www_publisher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_publisher.sudo_groups.power_user, ", ", ",")
      aem_user     = local.aem_www_publisher.aem_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-power-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_www_publisher.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudo.tftpl",
    {
      aem_user = local.aem_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/aem-sudo
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/polkit/publisher/10-aem.rules.tftpl",
    {
      aem_user = local.aem_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-aem.rules
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/aem/publisher/aem-start.tftpl",
    {
      aem_cq_port        = local.aem_www_publisher.aem_start_parameters.cq_port
      aem_cq_runmode     = local.aem_www_publisher.aem_start_parameters.cq_run_mode
      max_heap_size      = local.aem_www_publisher.aem_start_parameters.max_heap_size
      cq_file_size_limit = local.aem_www_publisher.aem_start_parameters.cq_file_size_limit
}))}
  encoding: b64
  owner: ${local.aem_www_publisher.aem_user}:${local.aem_www_publisher.aem_user}
  path: ${local.aem_www_publisher.base_dir}/crx-quickstart/bin/start
  permissions: '0775'
  defer: false
- content: |
    ${base64encode(local.prod_license_key)}
  encoding: b64
  owner: ${local.aem_www_publisher.aem_user}:${local.aem_www_publisher.aem_user}
  path: ${local.aem_www_publisher.base_dir}/${local.aem_configs.license_filename}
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
}

####################
# Create Launch Template for NRG AEM WWW Publisher Server in AZ2
####################
resource "aws_launch_template" "nrg_aem_mb_www4_publisher_template_az2" {
  name          = "${local.common_name_prefix}-www4-publisher-template"
  image_id      = local.aem_www_publisher.autoscale_config.ami
  instance_type = local.aem_www_publisher.autoscale_config.instance_type
  key_name      = local.aem_www_publisher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.www_publisher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_www_publisher.autoscale_config.root_volume_size
      encrypted   = local.aem_www_publisher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_www_publisher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 1)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_mb_www4_publisher_init_az2.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www4-publisher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-www4-publisher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AEM Author Publisher Server in AZ2
####################
resource "aws_autoscaling_group" "nrg_aem_mb_www4_publisher_asg_az2" {
  name                = "${local.common_name_prefix}-www4-publisher-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 1)]
  desired_capacity    = local.aem_www_publisher.autoscale_config.desired_capacity
  max_size            = local.aem_www_publisher.autoscale_config.max_size
  min_size            = local.aem_www_publisher.autoscale_config.min_size
  health_check_type   = local.aem_www_publisher.autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_aem_mb_www4_publisher_template_az2.id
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
