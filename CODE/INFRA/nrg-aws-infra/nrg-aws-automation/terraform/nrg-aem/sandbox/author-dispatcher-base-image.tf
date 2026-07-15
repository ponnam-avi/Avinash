####################
# Create initial Base Image Author Dispatcher cloud-init script to be passed as user-data
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "nrg_aem_base_image_author_dispatcher_init" {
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
  - chown -R apache:apache /var/www/html
  - systemctl enable httpd
  - systemctl start httpd
  - service awslogs start
  - chkconfig awslogs on
  - chmod o+x /var/log/httpd
hostname: ${local.aem_author_dispatcher.hostname}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_author_dispatcher.hostname}.${local.zone_prefix}.${local.root_domain}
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
    ${base64encode(local.nrg_ad_root_ca_secret)}
  encoding: b64
  owner: root:root
  path: /etc/pki/ca-trust/source/anchors/nrgROOTca.pem
  permissions: '0644'
  defer: false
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
    ${base64encode(templatefile("${path.module}/configs/awslogs/sssd-awslogs.conf.tftpl", {}))}
  encoding: b64
  owner: root:root
  path: /var/awslogs/etc/awslogs.conf
  permissions: '0600'
  append: true
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/awslogs/apache-awslogs.config.tftpl",
    {
      dispatcher_type = "author"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /var/awslogs/etc/awslogs.conf
  permissions: '0600'
  append: true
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
}

####################
# Create initial Base Image Launch Template for NRG AEM Project Author Dispatcher Servers
####################
resource "aws_launch_template" "nrg_aem_author_base_install_dispatcher_asg_template" {
  name                   = "${local.common_name_prefix}-base-image-author-dispatcher-template"
  image_id               = local.aem_base_image_ami.dispatcher
  instance_type          = local.aem_author_dispatcher.autoscale_config.instance_type
  #vpc_security_group_ids = [aws_security_group.aem_app_sg.id]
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

  network_interfaces {
    security_groups = [aws_security_group.aem_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.aem_app_subnets), 0)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.nrg_aem_base_image_author_dispatcher_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name           = "${local.common_name_prefix}-base-image-author-dispatcher-instance"
      OWResourceName = "${local.common_name_prefix}-base-image-author-dispatcher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name           = "${local.common_name_prefix}-base-image-author-dispatcher-volume"
      OWResourceName = "${local.common_name_prefix}-base-image-author-dispatcher-volume"
    })
  }
}
