####################
# Create GME Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "gme_common_secret" {
  name                    = "secrets/kv/gme/common"
  description             = "GME Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-common-secret"
    }
  )
}