####################
# Create Lambda function to stop/start ec2 instances. 
####################

data "archive_file" "pb_aem_author_change_asg_capacity_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/la-pb-aem-author-change-asg-capacity.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/la-ec2-change-asg-capacity.py.tftpl",
    {
      autoscaling_group_name1 = "${local.common_name_prefix}-author-publisher-asg"
      autoscaling_group_name2 = "${local.common_name_prefix}-author-dispatcher-asg"
  })
  filename = "../../nrg-digital-commons/lambdas/source/la-pb-aem-author-change-asg-capacity.py"
  }
}

resource "aws_lambda_function" "pb_aem_author_change_asg_capacity_fn" {
  filename         = data.archive_file.pb_aem_author_change_asg_capacity_zip.output_path
  function_name    = "${local.common_name_prefix}-author-change-asg-capacity-fn"
  role             = module.aem_ec2_iam_role_sandbox.role_arn
  handler          = "la-pb-aem-author-change-asg-capacity.handler"
  runtime          = "python3.13"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pb_aem_author_change_asg_capacity_zip.output_base64sha256
  timeout          = 5
  environment {
    variables = {
      MinSize = "0",
      DesiredCapacity = "0"
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-author-change-asg-capacity-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-author-change-asg-capacity-fn"
    }
  )
}

####################
# Create Lambda function to stop/start www ec2 instances. 
####################

data "archive_file" "pb_aem_www_change_asg_capacity_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/la-pb-aem-www-change-asg-capacity.zip"
  source {
    content = templatefile("../../nrg-digital-commons/lambdas/source/la-ec2-change-asg-capacity.py.tftpl",
    {
      autoscaling_group_name1 = "${local.common_name_prefix}-www1-publisher-asg"
      autoscaling_group_name2 = "${local.common_name_prefix}-www1-dispatcher-asg"
      autoscaling_group_name2 = "${local.common_name_prefix}-www2-dispatcher-asg"
      autoscaling_group_name1 = "${local.common_name_prefix}-www2-publisher-asg"
  })
  filename = "../../nrg-digital-commons/lambdas/source/la-pb-aem-www-change-asg-capacity.py"
  }
}

resource "aws_lambda_function" "pb_aem_www_change_asg_capacity_fn" {
  filename         = data.archive_file.pb_aem_www_change_asg_capacity_zip.output_path
  function_name    = "${local.common_name_prefix}-www-change-asg-capacity-fn"
  role             = module.aem_ec2_iam_role_sandbox.role_arn
  handler          = "la-pb-aem-www-change-asg-capacity.handler"
  runtime          = "python3.13"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.pb_aem_www_change_asg_capacity_zip.output_base64sha256
  timeout          = 5
  environment {
    variables = {
      MinSize = "0",
      DesiredCapacity = "0"
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-www-change-asg-capacity-fn"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-www-change-asg-capacity-fn"
    }
  )
}
