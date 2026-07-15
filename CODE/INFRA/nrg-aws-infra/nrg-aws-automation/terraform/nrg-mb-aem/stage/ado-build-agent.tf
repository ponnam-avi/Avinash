####################
# Get reference to AMI
####################
data "aws_ami" "utility_server_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.aem_utility_server.autoscale_config.ami]
  }
}

####################
# Create Build Agent cloud-init script to be passed as user-data
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "aem_utility_server_init" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - systemctl restart sssd
hostname: ${local.aem_utility_server.hostname}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.aem_utility_server.hostname}.${local.zone_prefix}.${local.root_domain}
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
      nrgenergy_simple_allow_groups = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.nrgenergy.simple_allow_groups, " ", "")), split(",", replace(local.aem_utility_server.sssd_config.nrgenergy.simple_allow_groups, " ", ""))))))
      retail_domain                 = local.sssd_global_config.retail.domain
      retail_ldap_search_base       = local.sssd_global_config.retail.ldap_search_base
      retail_simple_allow_groups    = join(", ", distinct(compact(concat(split(",", replace(local.sssd_global_config.retail.simple_allow_groups, " ", "")), split(",", replace(local.aem_utility_server.sssd_config.retail.simple_allow_groups, " ", ""))))))
    }))}
  encoding: b64
  owner: root:root
  path: /etc/sssd/sssd.conf
  permissions: '0600'
  defer: true
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/build-agent/devops-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_utility_server.sudo_groups.power_user, ", ", ",")
      ado_user     = local.aem_utility_server.ado_config.ado_user
      special_char = "%"
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-devops
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/build-agent/webops-sudo.tftpl",
    {
      ado_agent_dir_prefix = local.aem_utility_server.ado_config.ado_agent_dir_prefix
      ado_base_dir         = local.aem_utility_server.ado_config.ado_base_dir
      ado_user             = local.aem_utility_server.ado_config.ado_user
    }
    ))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/${local.aem_utility_server.ado_config.ado_user}
  permissions: '0440'
  defer: false
- content: |
    ${base64encode(templatefile("${path.module}/configs/sudo/root-sudoers.tftpl",
    {
      ad_groups    = replace(local.aem_utility_server.sudo_groups.admin_user, ", ", ",")
      special_char = "%"
    }
))}
  encoding: b64
  owner: root:root
  path: /etc/sudoers.d/nrg-admin-users
  permissions: '0440'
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
      api_token           = local.dynatrace_oneagent_config.api_token
      dt_ca_cert_url      = local.dynatrace_oneagent_config.dt_ca_cert_url
      download_dir        = local.download_directory
      logs_directory      = local.logs_directory
  })
}
# ADO Agent
part {
  filename     = "2.install_ado_agent.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/install_ado_agent.sh.tftpl",
    {
      ado_agent_fqdn          = local.aem_utility_server.ado_config.ado_agent_fqdn
      ado_agent_version       = local.aem_utility_server.ado_config.ado_agent_version
      ado_agent_filename_base = local.aem_utility_server.ado_config.ado_agent_filename_base
      ado_agent_dir_prefix    = local.aem_utility_server.ado_config.ado_agent_dir_prefix
      ado_agent_count         = local.aem_utility_server.ado_config.ado_agent_count
      ado_base_dir            = local.aem_utility_server.ado_config.ado_base_dir
      ado_user                = local.aem_utility_server.ado_config.ado_user
      ado_pat_token           = local.aem_utility_server.ado_config.ado_pat_token
      ado_agent_pool          = local.aem_utility_server.ado_config.ado_agent_pool
      ado_url                 = local.aem_utility_server.ado_config.ado_url
      ado_organization        = local.aem_utility_server.ado_config.ado_organization
      download_dir            = local.download_directory
      logs_directory          = local.logs_directory
  })
}
# Route 53 records
part {
  filename     = "3.create_route53_record.sh"
  content_type = "text/x-shellscript"
  content = templatefile("${path.module}/scripts/create_route53_record.sh.tftpl",
    {
      hosted_zone_domain = "${local.zone_prefix}.${local.root_domain}."
      logs_directory     = local.logs_directory
  })
}
}

####################
# Create Launch Template for NRG AEM Project Utility/Build Agent Server
####################
resource "aws_launch_template" "nrg_aem_mb_utility_server_asg_template" {
  name                   = "${local.common_name_prefix}-utility-server-template"
  image_id               = local.aem_utility_server.autoscale_config.ami
  instance_type          = local.aem_utility_server.autoscale_config.instance_type
  vpc_security_group_ids = [aws_security_group.aem_app_sg.id]
  key_name               = local.aem_utility_server.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.utility_server_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.aem_utility_server.autoscale_config.root_volume_size
      encrypted   = local.aem_utility_server.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.aem_app.arn
  }

  monitoring {
    enabled = local.aem_utility_server.autoscale_config.detailed_monitoring
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.aem_utility_server_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name           = "${local.common_name_prefix}-utility-server-instance"
      OWResourceName = "${local.common_name_prefix}-utility-server-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name           = "${local.common_name_prefix}-utility-server-volume"
      OWResourceName = "${local.common_name_prefix}-utility-server-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AEM Project Utility/Build Agent Server
####################
resource "aws_autoscaling_group" "nrg_aem_mb_utility_server_asg" {
  name                = "${local.common_name_prefix}-utility-server-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_mb_app_subnets), 0)]
  desired_capacity    = local.aem_utility_server.autoscale_config.desired_capacity
  max_size            = local.aem_utility_server.autoscale_config.max_size
  min_size            = local.aem_utility_server.autoscale_config.min_size
  health_check_type   = local.aem_utility_server.autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_aem_mb_utility_server_asg_template.id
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

  depends_on = [
    aws_lambda_function.nrg_aem_stage_asg_trigger
  ]
}

####################
# Create Auto Scaling Group Life Cycle Hook got get notification for Instance Launch & Terminate events for NRG AEM Project Utility/Build Agent Server
####################
resource "aws_autoscaling_lifecycle_hook" "nrg_aem_mb_utility_server_asg_launch_lifecycle_hook" {
  name                   = "${local.common_name_prefix}-utility-server-asg-lifecycle-hook"
  autoscaling_group_name = aws_autoscaling_group.nrg_aem_mb_utility_server_asg.name
  default_result         = "ABANDON"
  heartbeat_timeout      = 300
  lifecycle_transition   = "autoscaling:EC2_INSTANCE_TERMINATING"

  depends_on = [
    aws_lambda_function.nrg_aem_stage_asg_trigger
  ]
}
