module "index_search_sns" {
  source  = "terraform-aws-modules/sns/aws"
  version = "5.0.1"
  name    = local.sns_topics.oe_index_topic_name
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.sns_topics.oe_index_topic_name}"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sns_topics.oe_index_topic_name}"
  })
}

module "oe_ops_sns" {
  source  = "terraform-aws-modules/sns/aws"
  version = "5.0.1"
  name    = local.sns_topics.oe_ops_topic_name
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.sns_topics.oe_ops_topic_name}"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sns_topics.oe_ops_topic_name}"
  })
}

module "mobile_apis_sns" {
  source  = "terraform-aws-modules/sns/aws"
  version = "5.0.1"
  name    = "${local.common_name_prefix}-${local.sns_topics.mobile_api_topic_name}"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.sns_topics.mobile_api_topic_name}"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.sns_topics.mobile_api_topic_name}"
  })
}