data "aws_iam_policy_document" "splunk_policy_access" {
  version = "2012-10-17"

  statement {
    effect = "Allow"

    actions = [
      "sqs:GetQueueAttributes",
      "sqs:ListQueues",
      "sqs:ReceiveMessage",
      "sqs:GetQueueUrl",
      "sqs:SendMessage",
      "sqs:DeleteMessage",
      "s3:ListBucket",
      "s3:GetObject",
      "s3:GetBucketLocation",
      "s3:ListAllMyBuckets",
      "s3:GetBucketTagging",
      "s3:GetAccelerateConfiguration",
      "s3:GetBucketLogging",
      "s3:GetLifecycleConfiguration",
      "s3:GetBucketCORS",
      "config:DeliverConfigSnapshot",
      "config:DescribeConfigRules",
      "config:DescribeConfigRuleEvaluationStatus",
      "config:GetComplianceDetailsByConfigRule",
      "config:GetComplianceSummaryByConfigRule",
      "iam:GetUser",
      "iam:ListUsers",
      "iam:GetAccountPasswordPolicy",
      "iam:ListAccessKeys",
      "iam:GetAccessKeyLastUsed",
      "autoscaling:Describe*",
      "cloudwatch:Describe*",
      "cloudwatch:Get*",
      "cloudwatch:List*",
      "sns:Get*",
      "sns:List*",
      "sns:Publish",
      "logs:DescribeLogGroups",
      "logs:DescribeLogStreams",
      "logs:GetLogEvents",
      "ec2:DescribeInstances",
      "ec2:DescribeReservedInstances",
      "ec2:DescribeSnapshots",
      "ec2:DescribeRegions",
      "ec2:DescribeKeyPairs",
      "ec2:DescribeNetworkAcls",
      "ec2:DescribeSecurityGroups",
      "ec2:DescribeSubnets",
      "ec2:DescribeVolumes",
      "ec2:DescribeVpcs",
      "ec2:DescribeImages",
      "ec2:DescribeAddresses",
      "lambda:ListFunctions",
      "rds:DescribeDBInstances",
      "cloudfront:ListDistributions",
      "elasticloadbalancing:DescribeLoadBalancers",
      "elasticloadbalancing:DescribeInstanceHealth",
      "elasticloadbalancing:DescribeTags",
      "elasticloadbalancing:DescribeTargetGroups",
      "elasticloadbalancing:DescribeTargetHealth",
      "elasticloadbalancing:DescribeListeners",
      "inspector:Describe*",
      "inspector:List*",
      "kinesis:Get*",
      "kinesis:DescribeStream",
      "kinesis:ListStreams",
      "kms:Decrypt"
    ]

    resources = ["*"]
  }
}




####################
# Setup App Service Account for allowing uploads/updates to file on Ops s3 bucket
####################
resource "aws_iam_user" "svc_splunk_nrg_shared_network_user" {
  name = "svc-splunk-nrg-shared-network"
}

module "terraform_cloud_svc_splunk_nrg_shared_network" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_shared_network
  }
  role_name            = "svc-splunk-nrg-shared-network"
  role_description     = "Cross-account Role for splunk access"
  trusted_arns         = [aws_iam_user.svc_splunk_nrg_shared_network_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    network_splunk_access = data.aws_iam_policy_document.splunk_policy_access.json
  }
}



resource "aws_iam_user_policy" "svc_splunk_nrg_shared_network_user_assume_role_policy" {
  user = aws_iam_user.svc_splunk_nrg_shared_network_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_svc_splunk_nrg_shared_network.role_arn}"
        ]
      }
    }
  POLICY
}