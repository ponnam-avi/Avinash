output "waf_acl_id" {
  description = "The ID of the WAF WebACL"
  value       = aws_wafv2_web_acl.acl.id
}

output "waf_acl_arn" {
  description = "The arn of the WAF WebACL"
  value       = aws_wafv2_web_acl.acl.arn
}
