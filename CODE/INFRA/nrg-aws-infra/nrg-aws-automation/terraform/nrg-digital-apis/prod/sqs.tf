module "sms-online-processing-queue" {
  source           = "terraform-aws-modules/sqs/aws"
  version          = "4.0.1"
  max_message_size = local.sqs_queues.default_max_message_size

  name                       = local.sqs_queues.online_sms_queue_name
  delay_seconds              = local.sqs_queues.queue_delay_seconds
  message_retention_seconds  = local.sqs_queues.queue_message_retention_seconds
  visibility_timeout_seconds = local.sqs_queues.queue_visibility_timeout_seconds
  sqs_managed_sse_enabled    = true

  create_dlq                     = true
  dlq_name                       = local.sqs_queues.online_sms_dlq_name
  dlq_delay_seconds              = local.sqs_queues.queue_delay_seconds
  dlq_message_retention_seconds  = local.sqs_queues.dlq_message_retention_seconds
  dlq_visibility_timeout_seconds = local.sqs_queues.dlq_visibility_timeout_seconds
  dlq_sqs_managed_sse_enabled    = true


  redrive_policy = {
    # default is 5 for this module
    maxReceiveCount = 3
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.online_sms_queue_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.online_sms_queue_name}"
    }
  )

  dlq_tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.online_sms_dlq_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.online_sms_dlq_name}"
    }
  )
}

module "sms_offline_processing_queue" {
  source           = "terraform-aws-modules/sqs/aws"
  version          = "4.0.1"
  max_message_size = local.sqs_queues.default_max_message_size

  name                       = local.sqs_queues.offline_sms_queue_name
  delay_seconds              = local.sqs_queues.queue_delay_seconds
  message_retention_seconds  = local.sqs_queues.queue_message_retention_seconds
  visibility_timeout_seconds = local.sqs_queues.queue_visibility_timeout_seconds
  sqs_managed_sse_enabled    = true

  create_dlq                     = true
  dlq_name                       = local.sqs_queues.offline_sms_dlq_name
  dlq_delay_seconds              = local.sqs_queues.queue_delay_seconds
  dlq_message_retention_seconds  = local.sqs_queues.dlq_message_retention_seconds
  dlq_visibility_timeout_seconds = local.sqs_queues.dlq_visibility_timeout_seconds
  dlq_sqs_managed_sse_enabled    = true


  redrive_policy = {
    # default is 5 for this module
    maxReceiveCount = 3
  }
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.offline_sms_queue_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.offline_sms_queue_name}"
    }
  )

  dlq_tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.offline_sms_dlq_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.offline_sms_dlq_name}"
    }
  )
}

module "sms_optin_processing_queue" {
  source           = "terraform-aws-modules/sqs/aws"
  version          = "4.0.1"
  max_message_size = local.sqs_queues.default_max_message_size

  name                       = local.sqs_queues.optin_sms_queue_name
  delay_seconds              = local.sqs_queues.queue_delay_seconds
  message_retention_seconds  = local.sqs_queues.queue_message_retention_seconds
  visibility_timeout_seconds = local.sqs_queues.queue_visibility_timeout_seconds
  sqs_managed_sse_enabled    = true

  create_dlq                     = true
  dlq_name                       = local.sqs_queues.optin_sms_dlq_name
  dlq_delay_seconds              = local.sqs_queues.queue_delay_seconds
  dlq_message_retention_seconds  = local.sqs_queues.dlq_message_retention_seconds
  dlq_visibility_timeout_seconds = local.sqs_queues.dlq_visibility_timeout_seconds
  dlq_sqs_managed_sse_enabled    = true


  redrive_policy = {
    # default is 5 for this module
    maxReceiveCount = 3
  }
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.optin_sms_queue_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.optin_sms_queue_name}"
    }
  )

  dlq_tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.optin_sms_dlq_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.optin_sms_dlq_name}"
    }
  )
}

module "sms_optout_processing_queue" {
  source           = "terraform-aws-modules/sqs/aws"
  version          = "4.0.1"
  max_message_size = local.sqs_queues.default_max_message_size

  name                       = local.sqs_queues.optout_sms_queue_name
  delay_seconds              = local.sqs_queues.queue_delay_seconds
  message_retention_seconds  = local.sqs_queues.queue_message_retention_seconds
  visibility_timeout_seconds = local.sqs_queues.queue_visibility_timeout_seconds
  sqs_managed_sse_enabled    = true

  create_dlq                     = true
  dlq_name                       = local.sqs_queues.optout_sms_dlq_name
  dlq_delay_seconds              = local.sqs_queues.queue_delay_seconds
  dlq_message_retention_seconds  = local.sqs_queues.dlq_message_retention_seconds
  dlq_visibility_timeout_seconds = local.sqs_queues.dlq_visibility_timeout_seconds
  dlq_sqs_managed_sse_enabled    = true


  redrive_policy = {
    # default is 5 for this module
    maxReceiveCount = 3
  }
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.optout_sms_queue_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.optout_sms_queue_name}"
    }
  )

  dlq_tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.optout_sms_dlq_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.optout_sms_dlq_name}"
    }
  )
}

module "suspicious_login_processing_queue" {
  source           = "terraform-aws-modules/sqs/aws"
  version          = "4.0.1"
  max_message_size = local.sqs_queues.default_max_message_size

  name                       = local.sqs_queues.suspicious_login_queue_name
  delay_seconds              = local.sqs_queues.queue_delay_seconds
  message_retention_seconds  = local.sqs_queues.queue_message_retention_seconds
  visibility_timeout_seconds = local.sqs_queues.queue_visibility_timeout_seconds
  sqs_managed_sse_enabled    = true

  create_dlq                     = true
  dlq_name                       = local.sqs_queues.suspicious_login_dlq_name
  dlq_delay_seconds              = local.sqs_queues.queue_delay_seconds
  dlq_message_retention_seconds  = local.sqs_queues.dlq_message_retention_seconds
  dlq_visibility_timeout_seconds = local.sqs_queues.dlq_visibility_timeout_seconds
  dlq_sqs_managed_sse_enabled    = true


  redrive_policy = {
    # default is 5 for this module
    maxReceiveCount = 3
  }
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.suspicious_login_queue_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.suspicious_login_queue_name}"
    }
  )

  dlq_tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.sqs_queues.suspicious_login_dlq_name}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sqs_queues.suspicious_login_dlq_name}"
    }
  )
}