####################
# Moved blocks to rename target group and listener rule for partner-demand-response
####################
moved {
  from = module.reliant_application.module.app_cloudfronts["oam"].module.terraform_aws_digital_alb["partner-demand-response-alb"].aws_lb_target_group.this["nrg-dp-demand-response-tg"]
  to   = module.reliant_application.module.app_cloudfronts["oam"].module.terraform_aws_digital_alb["partner-demand-response-alb"].aws_lb_target_group.this["nrg-digital-partner-dmd-resp-tg"]
}

moved {
  from = module.reliant_application.module.app_cloudfronts["oam"].module.terraform_aws_digital_alb["partner-demand-response-alb"].aws_lb_listener_rule.forward_to_respective_svc_tg["nrg-dp-demand-response-tg"]
  to   = module.reliant_application.module.app_cloudfronts["oam"].module.terraform_aws_digital_alb["partner-demand-response-alb"].aws_lb_listener_rule.forward_to_respective_svc_tg["nrg-digital-partner-dmd-resp-tg"]
}
