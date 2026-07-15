##############################
# Create aws datasync agent resource for agent activaton
##############################
## Commenting below section as Agent needs to be created and activiated from AWS console. This agent ec2 is on a private IP address which will not be accessible from terraform cloud.
/* resource "aws_datasync_agent" "nrg_pci_prod_aws_datasync_agent1" {  
  depends_on = [aws_launch_template.nrg_pci_dev_aws_datasync_agent1_asg_template]

  ip_address            = "${local.aws_datasync_ami_data_host_configs.autoscale_config.datasync_agent1_ip_az1}"
  name                  = "${local.common_name_prefix}-aws-datasync-agent1"  
  subnet_arns           = [aws_network_interface.aws_datasync_agent1.arn]
  vpc_endpoint_id       = aws_vpc_endpoint.nrg_pci_aws_datasync_vpc_endpoint.id
  private_link_endpoint = data.aws_network_interface.nrg_pci_aws_datasync_vpc_endpoint_interface.private_ip

  lifecycle {
    create_before_destroy = false
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-agent1"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-agent1"
    }
  )

}
 */
##############################
# Creating various SOURCES to pull call recording data from.
##############################
resource "aws_datasync_location_smb" "source_smb_verint" {
  server_hostname = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_server
  subdirectory    = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_subdirectory

  user     = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_user
  password = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_password

  agent_arns = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:agent/${local.aws_datasync_agent1_agent_id}"]
}

resource "aws_datasync_location_smb" "source_smb_btverint" {
  server_hostname = jsondecode(local.aws_datasync_source_secrets_kv).btverint_smb_server
  subdirectory    = jsondecode(local.aws_datasync_source_secrets_kv).btverint_smb_subdirectory

  user     = jsondecode(local.aws_datasync_source_secrets_kv).btverint_smb_user
  password = jsondecode(local.aws_datasync_source_secrets_kv).btverint_smb_password

  agent_arns = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:agent/${local.aws_datasync_agent2_agent_id}"]
}

resource "aws_datasync_location_azure_blob" "source_azure_blob_voxai" {
  agent_arns          = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:agent/${local.aws_datasync_agent1_agent_id}"]
  authentication_type = "SAS"
  container_url       = jsondecode(local.aws_datasync_source_secrets_kv).voxai_container_url

  sas_configuration {
    token = jsondecode(local.aws_datasync_source_secrets_kv).voxai_sas_token
  }
}

resource "aws_datasync_location_smb" "source_smb_verint_loc2" {
  server_hostname = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_server
  subdirectory    = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_subdirectory2

  user     = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_user
  password = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_password

  agent_arns = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:agent/${local.aws_datasync_agent1_agent_id}"]
}

resource "aws_datasync_location_smb" "source_smb_verint_loc3" {
  server_hostname = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_server
  subdirectory    = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_subdirectory3

  user     = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_user
  password = jsondecode(local.aws_datasync_source_secrets_kv).verint_smb_password

  agent_arns = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:agent/${local.aws_datasync_agent2_agent_id}"]
}

resource "aws_datasync_location_smb" "source_smb_calabrio" {
  server_hostname = jsondecode(local.aws_datasync_source_secrets_kv).calabrio_smb_server
  subdirectory    = jsondecode(local.aws_datasync_source_secrets_kv).calabrio_smb_subdirectory

  user     = jsondecode(local.aws_datasync_source_secrets_kv).calabrio_smb_user
  password = jsondecode(local.aws_datasync_source_secrets_kv).calabrio_smb_password

  agent_arns = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:agent/${local.aws_datasync_agent2_agent_id}"]
}


resource "aws_datasync_location_smb" "source_smb_cxone" {
  server_hostname = jsondecode(local.aws_datasync_source_secrets_kv).cxone_smb_server
  subdirectory    = jsondecode(local.aws_datasync_source_secrets_kv).cxone_smb_subdirectory

  user     = jsondecode(local.aws_datasync_source_secrets_kv).cxone_smb_user
  password = jsondecode(local.aws_datasync_source_secrets_kv).cxone_smb_password

  agent_arns = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:agent/${local.aws_datasync_agent1_agent_id}"]
}

/*
resource "aws_datasync_location_s3" "source_aws_s3_cxone" {
  agent_arns          = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:agent/${local.aws_datasync_agent3_agent_id}"]
  s3_bucket_arn       = jsondecode(local.aws_datasync_source_secrets_kv).cxone_aws_s3_bucket_location 
  subdirectory        = "/"


 s3_config {
    bucket_access_role_arn = aws_iam_role.example.arn
  }
}
*/

##############################
# Creating various DESTINATION s3 buckets to put call recording data pulled from various sources.
##############################

resource "aws_datasync_location_s3" "destination_s3_verint" {
  depends_on = [aws_launch_template.nrg_pci_prod_aws_datasync_agent1_asg_template]

  s3_bucket_arn = module.call_recordings_archival_s3s["verint"].arn
  subdirectory  = "/"

  s3_config {
    bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-destination-s3-verint"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-destination-s3-verint"
    }
  )
}

resource "aws_datasync_location_s3" "destination_s3_btverint" {
  depends_on = [aws_launch_template.nrg_pci_prod_aws_datasync_agent1_asg_template]

  s3_bucket_arn = module.call_recordings_archival_s3s["btverint"].arn
  subdirectory  = "/"

  s3_config {
    bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-destination-s3-btverint"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-destination-s3-btverint"
    }
  )
}

resource "aws_datasync_location_s3" "destination_s3_voxai" {
  depends_on = [aws_launch_template.nrg_pci_prod_aws_datasync_agent1_asg_template]

  s3_bucket_arn = module.call_recordings_archival_s3s["voxai"].arn
  subdirectory  = "/"

  s3_config {
    bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-destination-s3-voxai"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-destination-s3-voxai"
    }
  )
}

resource "aws_datasync_location_s3" "destination_s3_calabrio" {
  depends_on = [aws_launch_template.nrg_pci_prod_aws_datasync_agent1_asg_template]

  s3_bucket_arn = module.call_recordings_archival_s3s["calabrio"].arn
  subdirectory  = "/"

  s3_config {
    bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-destination-s3-calabrio"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-destination-s3-calabrio"
    }
  )
}



resource "aws_datasync_location_s3" "destination_s3_cxone" {
  depends_on = [aws_launch_template.nrg_pci_prod_aws_datasync_agent1_asg_template]

  s3_bucket_arn = module.call_recordings_archival_s3s["cxone"].arn
  subdirectory  = "/audio_files_datasync/"

  s3_config {
    bucket_access_role_arn = "${module.aws_datasync_s3_access_role.role_arn}"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-destination-s3-cxone"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-destination-s3-cxone"
    }
  )
}


##############################
# AWS Datasync tasks for each source-destination combination
##############################

resource "aws_datasync_task" "nrg_pci_aws_datasync_task_verint" {
  name                     = "${local.common_name_prefix}-aws-datasync-task-verint"
  source_location_arn      = aws_datasync_location_smb.source_smb_verint.arn
  destination_location_arn = aws_datasync_location_s3.destination_s3_verint.arn
  cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second  = -1
    log_level         = "BASIC"
    posix_permissions = "NONE"
    uid               = "NONE"
    gid               = "NONE"
    verify_mode       = "ONLY_FILES_TRANSFERRED"
    transfer_mode     = "ALL"
  }
  task_report_config {
    s3_destination {
      bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
      s3_bucket_arn          = module.logs_s3.arn
      subdirectory           = local.s3_logs_datasync_task_reports_folder
    }
    s3_object_versioning = "INCLUDE"
    output_type          = "STANDARD"
    report_level         = "SUCCESSES_AND_ERRORS"

  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task-verint"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task-verint"
    }
  )
}



resource "aws_datasync_task" "nrg_pci_aws_datasync_task2_verint" {
  name                     = "${local.common_name_prefix}-aws-datasync-task2-verint"
  source_location_arn      = aws_datasync_location_smb.source_smb_verint_loc2.arn
  destination_location_arn = aws_datasync_location_s3.destination_s3_verint.arn
  cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second  = -1
    log_level         = "BASIC"
    posix_permissions = "NONE"
    uid               = "NONE"
    gid               = "NONE"
    verify_mode       = "ONLY_FILES_TRANSFERRED"
    transfer_mode     = "ALL"
  }
  task_report_config {
    s3_destination {
      bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
      s3_bucket_arn          = module.logs_s3.arn
      subdirectory           = local.s3_logs_datasync_task_reports_folder
    }
    s3_object_versioning = "INCLUDE"
    output_type          = "STANDARD"
    report_level         = "SUCCESSES_AND_ERRORS"

  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task2-verint"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task2-verint"
    }
  )
}

resource "aws_datasync_task" "nrg_pci_aws_datasync_task3_verint" {
  name                     = "${local.common_name_prefix}-aws-datasync-task3-verint"
  source_location_arn      = aws_datasync_location_smb.source_smb_verint_loc3.arn
  destination_location_arn = aws_datasync_location_s3.destination_s3_verint.arn
  cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second  = -1
    log_level         = "BASIC"
    posix_permissions = "NONE"
    uid               = "NONE"
    gid               = "NONE"
    verify_mode       = "ONLY_FILES_TRANSFERRED"
    transfer_mode     = "ALL"
  }
  task_report_config {
    s3_destination {
      bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
      s3_bucket_arn          = module.logs_s3.arn
      subdirectory           = local.s3_logs_datasync_task_reports_folder
    }
    s3_object_versioning = "INCLUDE"
    output_type          = "STANDARD"
    report_level         = "SUCCESSES_AND_ERRORS"

  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task3-verint"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task3-verint"
    }
  )
}


resource "aws_datasync_task" "nrg_pci_aws_datasync_task_btverint" {
  name                     = "${local.common_name_prefix}-aws-datasync-task-btverint"
  source_location_arn      = aws_datasync_location_smb.source_smb_btverint.arn
  destination_location_arn = aws_datasync_location_s3.destination_s3_btverint.arn
  cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second  = -1
    log_level         = "BASIC"
    posix_permissions = "NONE"
    uid               = "NONE"
    gid               = "NONE"
    verify_mode       = "ONLY_FILES_TRANSFERRED"
    transfer_mode     = "ALL"
  }
  task_report_config {
    s3_destination {
      bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
      s3_bucket_arn          = module.logs_s3.arn
      subdirectory           = local.s3_logs_datasync_task_reports_folder
    }
    s3_object_versioning = "INCLUDE"
    output_type          = "STANDARD"
    report_level         = "SUCCESSES_AND_ERRORS"

  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task-btverint"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task-btverint"
    }
  )
}


/* Commenting this task as it is not required for now. This should free up ip address for other tasks.

 resource "aws_datasync_task" "nrg_pci_aws_datasync_task_voxai" {
  name                     = "${local.common_name_prefix}-aws-datasync-task-voxai"
  source_location_arn      = aws_datasync_location_azure_blob.source_azure_blob_voxai.arn
  destination_location_arn = aws_datasync_location_s3.destination_s3_voxai.arn
  cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second  = -1
    log_level         = "BASIC"
    posix_permissions = "NONE"
    uid               = "NONE"
    gid               = "NONE"
    verify_mode       = "ONLY_FILES_TRANSFERRED"
    transfer_mode     = "ALL"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task-voxai"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task-voxai"
    }
  )
} */

resource "aws_datasync_task" "nrg_pci_aws_datasync_task_calabrio" {
  name                     = "${local.common_name_prefix}-aws-datasync-task-calabrio"
  source_location_arn      = aws_datasync_location_smb.source_smb_calabrio.arn
  destination_location_arn = aws_datasync_location_s3.destination_s3_calabrio.arn
  cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second  = -1
    log_level         = "BASIC"
    posix_permissions = "NONE"
    uid               = "NONE"
    gid               = "NONE"
    verify_mode       = "ONLY_FILES_TRANSFERRED"
    transfer_mode     = "ALL"
  }
  task_report_config {
    s3_destination {
      bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
      s3_bucket_arn          = module.logs_s3.arn
      subdirectory           = local.s3_logs_datasync_task_reports_folder
    }
    s3_object_versioning = "INCLUDE"
    output_type          = "STANDARD"
    report_level         = "SUCCESSES_AND_ERRORS"

  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task-calabrio"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task-calabrio"
    }
  )
}


resource "aws_datasync_task" "nrg_pci_aws_datasync_task_cxone" {
  name                     = "${local.common_name_prefix}-aws-datasync-task-cxone"
  source_location_arn      = aws_datasync_location_smb.source_smb_cxone.arn
  destination_location_arn = aws_datasync_location_s3.destination_s3_cxone.arn
  cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second  = -1
    log_level         = "BASIC"
    posix_permissions = "NONE"
    uid               = "NONE"
    gid               = "NONE"
    verify_mode       = "ONLY_FILES_TRANSFERRED"
    transfer_mode     = "ALL"
  }
  task_report_config {
    s3_destination {
      bucket_access_role_arn = module.aws_datasync_s3_access_role.role_arn
      s3_bucket_arn          = module.logs_s3.arn
      subdirectory           = local.s3_logs_datasync_task_reports_folder
    }
    s3_object_versioning = "INCLUDE"
    output_type          = "STANDARD"
    report_level         = "SUCCESSES_AND_ERRORS"

  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task-cxone"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task-cxone"
    }
  )
}


/*
resource "aws_datasync_task" "nrg_pci_aws_datasync_task_cxone" {
  name                     = "${local.common_name_prefix}-aws-datasync-task-cxone"
  source_location_arn      = "${aws_datasync_location_s3.source_aws_s3_cxone.arn}"
  destination_location_arn = "${aws_datasync_location_s3.destination_s3_cxone.arn}"
  cloudwatch_log_group_arn = "${aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn}"

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second       = -1
    log_level              = "BASIC"     
    posix_permissions      = "NONE"
    uid                    = "NONE"
    gid                    = "NONE"
    verify_mode            = "ONLY_FILES_TRANSFERRED"
    transfer_mode          = "ALL"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task-cxone"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task-cxone"
    }
  )
}
*/
