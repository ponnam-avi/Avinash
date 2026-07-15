####################
# Defining locals common to ne-retail project used across multiple terraform files.
# The file locals.tf should be reserved for global variables scoped to all resources only.
####################
locals {
  svc_acct_ne_retail_dev_all_buckets = [
    "arn:aws:s3:::awu1-s3-dev-nrgretail-*",
    "arn:aws:s3:::elasticbeanstalk-*"
  ]

  svc_acct_ne_retail_prod_all_buckets = [
    "arn:aws:s3:::awu1-s3-prod-nrgretail-*",
    "arn:aws:s3:::elasticbeanstalk-*"
  ]

  svc_acct_ne_retail_stage_all_buckets = [
    "arn:aws:s3:::awu1-s3-stage-nrgretail-*",
    "arn:aws:s3:::awu1-s3-qa-nrgretail-*",
    "arn:aws:s3:::awu1-s3-pt-nrgretail-*",
    "arn:aws:s3:::awu1-s3-uat-nrgretail-*",
    "arn:aws:s3:::elasticbeanstalk-*"
  ]

  svc_acct_ne_retail_beanstalk_sns = [
    "arn:aws:sns:us-east-1::ElasticBeanstalkNotifications*"
  ]

  #   svc_acct_ne_retail_beanstalk_cloudwatch = [
  #     "arn:aws:logs:*:*:log-group:/aws/elasticbeanstalk/*"
  #  ] 
}