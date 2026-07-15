resource "aws_secretsmanager_secret" "nrg_ccr_ccaas_dev_common_secret" {
  name                    = "secrets/kv/ccaas/common"
  description             = "NRG CCR CCAAS DEV Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret" "nrg_pci_dev_common_secret" {
  name                    = "secrets/kv/cybersource-proxy/common-creds"
  description             = "NRG PCI 4.0 DEV Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-pci-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-common-secret"
    }
  )
}