##############################
# Create aws datasync agent resource for agent activaton
##############################
## Commenting below section as Agent needs to be created and activiated from AWS console. This agent ec2 is on a private IP address which will not be accessible from terraform cloud.
/* resource "aws_datasync_agent" "nrg_pci_dev_aws_datasync_agent1" {  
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
# Creating various SOURCES to pull call recording data from
##############################
resource "aws_datasync_location_azure_blob" "source_azure_blob_voxai" {
  agent_arns          = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_dev}:agent/agent-0baf8554401603293"]
  authentication_type = "SAS"
  container_url       = jsondecode(local.aws_datasync_source_secrets_kv).voxai_container_url

  sas_configuration {
    token = jsondecode(local.aws_datasync_source_secrets_kv).voxai_sas_token
  }
}



##############################
# Creating various DESTINATION s3 buckets to put call recording data pulled from various sources.
##############################
resource "aws_datasync_location_s3" "destination_s3_voxai" {
  depends_on = [aws_launch_template.nrg_pci_dev_aws_datasync_agent1_asg_template]

  s3_bucket_arn = module.call_recordings_archival_s3s["voxai"].arn
  subdirectory  = "/"

  s3_config {
    bucket_access_role_arn = "${module.aws_datasync_s3_access_role.role_arn}"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-destination-s3-voxai"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-destination-s3-voxai"
    }
  )
}

##############################
# AWS Datasync tasks for each source-destination combination
##############################
resource "aws_datasync_task" "nrg_pci_aws_datasync_task_voxai" {
  name                     = "${local.common_name_prefix}-aws-datasync-task-voxai"
  source_location_arn      = "${aws_datasync_location_azure_blob.source_azure_blob_voxai.arn}"
  destination_location_arn = "${aws_datasync_location_s3.destination_s3_voxai.arn}"
  cloudwatch_log_group_arn = "${aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn}"

  # Refer for options configurations : https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/datasync_task#options 
  options {
    bytes_per_second       = -1
    log_level              = "BASIC"     
    posix_permissions      = "NONE"
    uid                    = "NONE"
    gid                    = "NONE"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aws-datasync-task-voxai"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aws-datasync-task-voxai"
    }
  )
}
