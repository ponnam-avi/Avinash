# resource "aws_cloudwatch_log_group" "ec2_audit" {
#   name              = "/var/log/audit"
#   retention_in_days = local.log_group.default_retention

#   tags = merge(
#     local.common_tags,
#     {
#       Name           = "${local.common_name_prefix}-ec2-audit-logs"
#       OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ec2-audit-logs"
#     }
#   )
# }

# resource "aws_cloudwatch_log_group" "ec2_messages" {
#   name              = "/var/log/messages"
#   retention_in_days = local.log_group.default_retention

#   tags = merge(
#     local.common_tags,
#     {
#       Name           = "${local.common_name_prefix}-ec2-messages-logs"
#       OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ec2-messages-logs"
#     }
#   )
# }

resource "aws_cloudwatch_log_group" "zookeeper" {
  name              = "/var/log/zookeeper/zookeeper.log"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-zookeeper-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper-logs"
    }
  )
}

resource "aws_cloudwatch_log_group" "zookeeper_trace" {
  name              = "/var/log/zookeeper/zookeeper_trace.log"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-zookeeper-trace-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper-trace-logs"
    }
  )
}

resource "aws_cloudwatch_log_group" "zookeeper_out" {
  name              = "/var/log/zookeeper/zookeeper.out"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-zookeeper-out-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper-out-logs"
    }
  )
}

resource "aws_cloudwatch_log_group" "solr" {
  name              = "/var/solr/logs/solr.log"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-solr-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solr-logs"
    }
  )
}

resource "aws_cloudwatch_log_group" "solr_console" {
  name              = "/var/solr/logs/solr-8983-console.log"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-solr-console-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solr-console-logs"
    }
  )
}

resource "aws_cloudwatch_log_group" "solr_slow" {
  name              = "/var/solr/logs/solr_slow_requests.log"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-solr-slow-req-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solr-slow-req-logs"
    }
  )
}
