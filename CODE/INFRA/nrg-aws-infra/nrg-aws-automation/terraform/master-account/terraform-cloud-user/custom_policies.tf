data "aws_iam_policy_document" "security_baseline_access" {
  statement {
    sid = "ManageS3PublicAccess"
    actions = [
      "s3:GetAccountPublicAccessBlock",
      "s3:PutAccountPublicAccessBlock"
    ]
    resources = ["*"]
  }

  statement {
    sid = "ManageEBSDefaultEncryption"
    actions = [
      "ec2:EnableEbsEncryptionByDefault",
      "ec2:DisableEbsEncryptionByDefault",
      "ec2:GetEbsEncryptionByDefault",
      "ec2:DescribeAccountAttributes"
    ]
    resources = ["*"]
  }

  statement {
    sid = "ManageAccountPasswordPolicy"
    actions = [
      "iam:GetAccountPasswordPolicy",
      "iam:UpdateAccountPasswordPolicy",
      "iam:DeleteAccountPasswordPolicy"
    ]
    resources = ["*"]
  }

  statement {
    sid = "ReadCloudWatchLogFiltersAndAlarms"
    actions = [
      "sns:ListTopics",
      "cloudwatch:DescribeAlarms",
      "cloudwatch:DescribeAlarmsForMetric",
      "cloudwatch:ListTagsForResource",
      "logs:DescribeMetricFilters"
    ]
    resources = ["*"]
  }

  statement {
    sid = "ManageCISCloudWatchLogFiltersAndAlarms"
    actions = [
      "cloudwatch:PutMetricAlarm",
      "logs:PutMetricFilter"
    ]
    resources = [
      "arn:aws:cloudwatch:*:*:alarm:CIS-*",
      "arn:aws:logs:*:*:log-group:aws-controltower/CloudTrailLogs",
      "arn:aws:logs:*:*:log-group:aws-controltower/CloudTrailLogs:log-stream:*"
    ]
  }
}

data "aws_iam_policy_document" "s3_log_bucket_management" {
  statement {
    sid = "S3ReadBucket"
    actions = [
      "s3:ListBucket",
      "s3:GetAccelerateConfiguration",
      "s3:GetAnalyticsConfiguration",
      "s3:GetBucketAcl",
      "s3:GetBucketCORS",
      "s3:GetBucketLocation",
      "s3:GetBucketLogging",
      "s3:GetBucketNotification",
      "s3:GetBucketObjectLockConfiguration",
      "s3:GetBucketPolicy",
      "s3:GetBucketPolicyStatus",
      "s3:GetBucketPublicAccessBlock",
      "s3:GetBucketRequestPayment",
      "s3:GetBucketTagging",
      "s3:GetBucketVersioning",
      "s3:GetBucketWebsite",
      "s3:GetEncryptionConfiguration",
      "s3:GetInventoryConfiguration",
      "s3:GetLifecycleConfiguration",
      "s3:GetMetricsConfiguration",
      "s3:GetReplicationConfiguration",
      "s3:ListBucketVersions"
    ]
    resources = ["arn:aws:s3:::nrg-aws-logs-us-east-1*"]
  }

  statement {
    sid = "S3WriteBucket"
    actions = [
      "s3:CreateBucket",
      "s3:DeleteBucket",
      "s3:PutAccelerateConfiguration",
      "s3:PutAnalyticsConfiguration",
      "s3:PutBucketCORS",
      "s3:PutBucketLogging",
      "s3:PutBucketNotification",
      "s3:PutBucketObjectLockConfiguration",
      "s3:PutBucketRequestPayment",
      "s3:PutBucketVersioning",
      "s3:PutEncryptionConfiguration",
      "s3:PutInventoryConfiguration",
      "s3:PutLifecycleConfiguration",
      "s3:PutMetricsConfiguration",
      "s3:PutReplicationConfiguration"
    ]
    resources = ["arn:aws:s3:::nrg-aws-logs-us-east-1*"]
  }

  statement {
    sid = "S3PermissionsManagementBucket"
    actions = [
      "s3:DeleteBucketPolicy",
      "s3:PutBucketAcl",
      "s3:PutBucketPolicy",
      "s3:PutBucketPublicAccessBlock",
      "s3:PutBucketTagging"
    ]
    resources = ["arn:aws:s3:::nrg-aws-logs-us-east-1*"]
  }
}

data "aws_iam_policy_document" "manage_service_accounts" {
  statement {
    sid    = "IamGlobalPermissions"
    effect = "Allow"
    actions = [
      "iam:GetAccountAuthorizationDetails",
      "iam:GetAccountSummary",
      "iam:ListGroups",
      "iam:ListPolicies",
      "iam:ListPoliciesGrantingServiceAccess",
      "iam:ListRoles",
      "iam:ListUsers",
      "iam:ListVirtualMFADevices"
    ]
    resources = ["*"]
  }

  statement {
    sid    = "IamReadUser"
    effect = "Allow"
    actions = [
      "iam:GetAccessKeyLastUsed",
      "iam:GetContextKeysForPrincipalPolicy",
      "iam:GetSSHPublicKey",
      "iam:GetUser",
      "iam:GetUserPolicy",
      "iam:SimulatePrincipalPolicy",
      "iam:GetLoginProfile",
      "iam:ListAccessKeys",
      "iam:ListAttachedUserPolicies",
      "iam:ListGroupsForUser",
      "iam:ListMFADevices",
      "iam:ListSSHPublicKeys",
      "iam:ListServiceSpecificCredentials",
      "iam:ListSigningCertificates",
      "iam:ListUserPolicies",
      "iam:ListUserTags"
    ]
    resources = ["arn:aws:iam::*:user/svc-*"]
  }

  statement {
    sid    = "IamPermissionsManagementUser"
    effect = "Allow"
    actions = [
      "iam:AttachUserPolicy",
      "iam:CreateAccessKey",
      "iam:CreateUser",
      "iam:DeleteAccessKey",
      "iam:DeleteUser",
      "iam:DeleteUserPermissionsBoundary",
      "iam:DeleteUserPolicy",
      "iam:DetachUserPolicy",
      "iam:PutUserPermissionsBoundary",
      "iam:PutUserPolicy",
      "iam:UpdateAccessKey",
      "iam:UpdateUser",
    ]
    resources = ["arn:aws:iam::*:user/svc-*"]
  }

  statement {
    sid    = "IamReadRole"
    effect = "Allow"
    actions = [
      "iam:ListAttachedRolePolicies",
      "iam:ListInstanceProfilesForRole",
      "iam:ListRolePolicies",
      "iam:ListRoleTags",
      "iam:GetRole",
      "iam:GetRolePolicy",
      "iam:GetServiceLinkedRoleDeletionStatus"
    ]
    resources = ["arn:aws:iam::*:role/svc-*"]
  }

  statement {
    sid    = "IamPermissionsManagementRole"
    effect = "Allow"
    actions = [
      "iam:AttachRolePolicy",
      "iam:CreateRole",
      "iam:CreateServiceLinkedRole",
      "iam:DeleteRole",
      "iam:DeleteRolePermissionsBoundary",
      "iam:DeleteRolePolicy",
      "iam:DeleteServiceLinkedRole",
      "iam:DetachRolePolicy",
      "iam:PassRole",
      "iam:PutRolePermissionsBoundary",
      "iam:PutRolePolicy",
      "iam:TagRole",
      "iam:UpdateAssumeRolePolicy",
      "iam:UpdateRole",
      "iam:UpdateRoleDescription"
    ]
    resources = ["arn:aws:iam::*:role/svc-*"]
  }

  statement {
    sid = "CreateServiceLinkedRoles"
    actions = [
      "iam:CreateServiceLinkedRole"
    ]
    resources = [
      "arn:aws:iam::*:role/aws-service-role/*"
    ]
  }
}

data "aws_iam_policy_document" "kms_access" {
  statement {
    sid = "LaunchEncryptedInstances"
    actions = [
      "kms:DescribeKey",
      "kms:ReEncrypt*",
      "kms:CreateGrant",
      "kms:Decrypt"
    ]
    resources = [
      "arn:aws:kms:*:*:alias/aws/ebs"
    ]
  }
}

data "aws_iam_policy_document" "sso_management" {
  statement {
    sid = "ManageAWSSSO"
    actions = [
      "sso:*"
    ]
    resources = [
      "*"
    ]
  }

  statement {
    sid = "ReadIdentityStore"
    actions = [
      "identitystore:DescribeGroup",
      "identitystore:DescribeUser",
      "identitystore:ListGroups",
      "identitystore:Listusers"
    ]
    resources = [
      "*"
    ]
  }
}
