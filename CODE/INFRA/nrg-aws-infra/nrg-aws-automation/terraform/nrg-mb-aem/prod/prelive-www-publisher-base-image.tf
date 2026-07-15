####################
# Create initial Base Image www Publisher cloud-init script to be passed as user-data 
# Only 1 www publisher is needed to setup initial base images
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_base_image_prelive_www_publisher_init" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
packages:
  - sssd
  - sssd-client
  - oddjob
  - oddjob-mkhomedir
  - openldap-clients
  - sssd-tools
  - unzip
runcmd:
  - update-ca-trust extract
  - authconfig --enablesssd --enablesssdauth --enablelocauthorize --enablemkhomedir --update
  - systemctl start sssd
  - service awslogs start
  - chkconfig awslogs on
  - systemctl daemon-reload
  - systemctl enable aem.service
  - rm -rf ${local.aem_author_publisher.base_dir}
hostname: ${local.aem_prelive_www_publisher.hostname_pub1_az1}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_prelive_www_publisher.hostname_pub1_az1}.${local.zone_prefix}.${local.root_domain}
write_files:
- content: |
    ${base64encode(templatefile("${path.module}/configs/sssd/ldap.conf.tftpl",
    {
      tls_cacertdir = local.sssd_global_config.tls_cacertdir
      tls_reqcert   = local.sssd_global_config.tls_reqcert
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/openldap/ldap.conf
  permissions: '0644'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/sssd/sssd.conf.tftpl",
    {
      domains                       = local.sssd_global_config.domains
      ldap_default_bind_dn          = local.sssd_global_config.ldap_default_bind_dn
      ldap_default_authtok_type     = local.sssd_global_config.ldap_default_authtok_type
      ldap_default_authtok          = local.sssd_global_config.ldap_default_authtok
      nrgenergy_domain              = local.sssd_global_config.nrgenergy.domain
      nrgenergy_ldap_search_base    = local.sssd_global_config.nrgenergy.ldap_search_base
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_prelive_www_publisher.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_prelive_www_publisher.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(local.nrg_ad_root_ca_secret)}
  encoding: b64
  owner: root:root
  path: /etc/pki/ca-trust/source/anchors/nrgROOTca.pem
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/awslogs/sssd-awslogs.conf.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /var/awslogs/etc/awslogs.conf
  permissions: '0600'
  append: true
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/awslogs/aem-publisher-awslogs.config.tftpl",
    {
      dispatcher_type = "www"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /var/awslogs/etc/awslogs.conf
  permissions: '0600'
  append: true
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/publisher/aem-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_prelive_www_publisher.sudo_groups.power_user, ", ", ",")
      aem_user     = local.aem_prelive_www_publisher.aem_user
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
      ad_groups    = replace(local.aem_prelive_www_publisher.sudo_groups.admin_user, ", ", ",")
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
      aem_user = local.aem_prelive_www_publisher.aem_user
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
      aem_user = local.aem_prelive_www_publisher.aem_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/polkit-1/rules.d/10-aem.rules
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/aem/publisher/aem-init.tftpl",
    {
      aem_root = local.aem_prelive_www_publisher.base_dir
    }))}
  encoding: b64
  owner: root:root
  path: /usr/bin/aem
  permissions: '0755'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/aem/publisher/aem.service.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /etc/systemd/system/aem.service
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/aem/publisher/aem-start.tftpl",
    {
      aem_cq_port        = local.aem_prelive_www_publisher.aem_start_parameters.cq_port
      aem_cq_runmode     = local.aem_prelive_www_publisher.aem_start_parameters.cq_run_mode
      max_heap_size      = local.aem_prelive_www_publisher.aem_start_parameters.max_heap_size
      cq_file_size_limit = local.aem_prelive_www_publisher.aem_start_parameters.cq_file_size_limit
    }))}
  encoding: b64
  owner: ${local.aem_prelive_www_publisher.aem_user}:${local.aem_prelive_www_publisher.aem_user}
  path: ${local.aem_prelive_www_publisher.base_dir}/crx-quickstart/bin/start
  permissions: '0775'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/aem/publisher/aem-configs.json.tftpl",
    {
      aem_config_json = jsonencode({ "aem_configs" : local.aem_configs })
}))}
  encoding: b64
  owner: root:root
  path: ${local.aem_software_directory}/aem-configs.json
  permissions: '0644'
  defer: false
- content: |
    ${base64encode(local.non_prod_license_key)}
  encoding: b64
  owner: ${local.aem_prelive_www_publisher.aem_user}:${local.aem_prelive_www_publisher.aem_user}
  path: ${local.aem_prelive_www_publisher.base_dir}/${local.aem_configs.license_filename}
  permissions: '0644'
  defer: false
EOF    
}
# Instal AWS CLI
part {
  filename     = "1.install_aws_cli.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/install_aws_cli.sh.tftpl",
    {
      awscli_url      = local.aws_cli_config.awscli_url
      awscli_filename = local.aws_cli_config.awscli_filename
      download_dir    = local.download_directory
      logs_directory  = local.logs_directory
    }
  )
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
# Run script to download AEM packages
part {
  filename     = "3.download_aem_packages.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/download_aem_packages.sh.tftpl",
    {
      download_dir     = local.download_directory
      s3_bucket        = local.aem_software_s3_bucket
      s3_software_path = local.s3_aem_software_path
      logs_directory   = local.logs_directory
  })
}
# Run script to install AEM packages
part {
  filename     = "4.install_aem_packages.py"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/install_aem_packages.py.tftpl",
    {
      aem_instance_type = "publisher"
      package_base_dir  = "${local.aem_software_directory}"
      logs_directory    = local.logs_directory
  })
}
}

####################
# Create initial Base Image Launch Template for NRG AEM www Publisher Server
####################
resource "aws_launch_template" "nrg_prod_aem_base_image_prelive_www_publisher_template" {
  name          = "${local.common_name_prefix}-base-image-prelive-www-publisher-template"
  image_id      = local.aem_base_image_ami.publisher
  instance_type = local.aem_prelive_www_publisher.autoscale_config.instance_type
  key_name      = local.aem_prelive_www_publisher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.prelive_www_publisher_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_prelive_www_publisher.autoscale_config.root_volume_size
      encrypted   = local.aem_prelive_www_publisher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_prelive_www_publisher.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_base_image_prelive_www_publisher_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-base-image-prelive-www-publisher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-base-image-prelive-www-publisher-volume"
    })
  }
}
