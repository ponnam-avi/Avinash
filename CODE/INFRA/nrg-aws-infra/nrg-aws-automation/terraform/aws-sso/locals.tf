
locals {
  aws_region = "us-east-1"
  site       = "awu1"

  aws_account_id = {
    master               = "064447660393"
    cni_prod             = "093770558507"
    ee_dev               = "516766560851"
    ee_prod              = "256785994672"
    ee_stage             = "193192731455"
    nei_prod             = "668134750218"
    nrg_datalake_dev     = "125501863445"
    nrg_datalake_stage   = "330491591159"
    nrg_datalake_prod    = "558224281434"
    nrg_datalake_sandbox = "688747297709"
    nrg_ccoe_governance  = "270022030881"
    nrg_pci_prod         = "523045131764"
    nrg_prod             = "696972039301"
    nrg_stage            = "225754802699"
    reliant_prod         = "712690437286"
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = "aws-sso"
  }

  project_tags = {
    OWRegion      = "us-east-1"
    OWEnvironment = "prod"
    Account       = local.aws_account_id.master
    ManagedBy     = "terraform"
    ADOProject    = "nrg-ccoe"
    Repository    = "nrg-aws-infra"
  }

  # Placeholder for future tags
  audit_tags = {
    Compliance = "N/A"
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags)

  # Settings used to define custom IAM policies for SSO Permission sets

  airflow_full_access = [
    "airflow:*"
  ]
  airflow_read_access = [
    "airflow:ListEnvironments",
    "airflow:GetEnvironment",
    "airflow:ListTagsForResource"
  ]

  apigateway_read_access = [
    "apigateway:GET",
  ]

  apigateway_full_access = [
    "apigateway:*"
  ]

  application_autoscaling_full_access = [
    "application-autoscaling:*"
  ]

  appmesh_full_access = [
    "appmesh:*"
  ]

  athena_full_access = [
    "athena:*"
  ]

  athena_read_access = [
    "athena:ListWorkGroups",
    "athena:GetWorkGroup",
    "athena:BatchGetQueryExecution",
    "athena:ListQueryExecutions",
    "athena:GetExecutionEngine",
    "athena:GetExecutionEngines",
    "athena:GetNamespace",
    "athena:GetCatalogs",
    "athena:GetNamespaces",
    "athena:GetTables",
    "athena:GetTable"
  ]
  athena_workgroup_access = [
    "athena:StartQueryExecution",
    "athena:GetQueryResults",
    "athena:DeleteNamedQuery",
    "athena:GetNamedQuery",
    "athena:StopQueryExecution",
    "athena:GetQueryResultsStream",
    "athena:ListNamedQueries",
    "athena:CreateNamedQuery",
    "athena:GetQueryExecution",
    "athena:BatchGetNamedQuery"
  ]
  autoscaling_full_access = [
    "autoscaling:*"
  ]

  aws_marketplace_full_access = [
    "aws-marketplace:*"
  ]

  aws_portal_full_access = [
    "aws-portal:*"
  ]

  aws_portal_read_access = [
    "aws-portal:ViewAccount",
    "aws-portal:ViewBilling",
    "aws-portal:ViewUsage"
  ]

  batch_full_access = [
    "batch:*"
  ]

  cost_explorer_full_access = [
    "ce:*"
  ]

  cost_explorer_read_access = [
    "ce:Describe*",
    "ce:Get*",
    "ce:List*"
  ]

  cloudformation_full_access = [
    "cloudformation:*"
  ]

  cloudformation_read_access = [
    "cloudformation:Describe*",
    "cloudformation:Detect*",
    "cloudformation:EstimateTemplateCost",
    "cloudformation:Get*",
    "cloudformation:List*",
    "cloudformation:ValidateTemplate"
  ]

  cloudtrail_read_access = [
    "cloudtrail:DescribeTrails",
    "cloudtrail:GetEventSelectors",
    "cloudtrail:GetInsightSelectors",
    "cloudtrail:GetTrail",
    "cloudtrail:GetTrailStatus",
    "cloudtrail:ListPublicKeys",
    "cloudtrail:ListTags",
    "cloudtrail:ListTrails",
    "cloudtrail:LookupEvents"
  ]

  cloudtrail_full_access = [
    "cloudtrail:*"
  ]

  cloudwatch_full_access = [
    "cloudwatch:*"
  ]

  cloudwatch_logs_full_access = [
    "logs:*"
  ]

  comprehend_full_access = [
    "comprehend:*"
  ]

  config_read_access = [
    "config:DescribeConfigurationRecorders"
  ]

  cost_usage_report_full_access = [
    "cur:*"
  ]

  datapipeline_full_access = [
    "datapipeline:*"
  ]

  database_migration_service_full_access = [
    "dms:*"
  ]

  dynamodb_full_access = [
    "dynamodb:*"
  ]

  dynamodb_developer_access = [
    "dynamodb:BatchGetItem",
    "dynamodb:UpdateTimeToLive",
    "dynamodb:ConditionCheckItem",
    "dynamodb:PutItem",
    "dynamodb:List*",
    "dynamodb:DeleteItem",
    "dynamodb:PartiQLUpdate",
    "dynamodb:Scan",
    "dynamodb:Query",
    "dynamodb:UpdateItem",
    "dynamodb:DescribeTimeToLive",
    "dynamodb:PartiQLSelect",
    "dynamodb:DescribeTable",
    "dynamodb:PartiQLInsert",
    "dynamodb:GetItem",
    "dynamodb:DescribeLimits",
    "dynamodb:PartiQLDelete"
  ]

  ec2_full_access = [
    "ec2:*"
  ]

  ec2_manage_access = [
    "ec2:AssignPrivateIpAddresses",
    "ec2:AssociateAddress",
    "ec2:AssociateIamInstanceProfile",
    "ec2:AttachNetworkInterface",
    "ec2:AttachVolume",
    "ec2:AuthorizeSecurityGroupEgress",
    "ec2:CancelSpotFleetRequests",
    "ec2:CancelSpotInstanceRequests",
    "ec2:CopyImage",
    "ec2:CopySnapshot",
    "ec2:CreateFleet",
    "ec2:CreateImage",
    "ec2:CreateKeyPair",
    "ec2:CreateLaunchTemplate",
    "ec2:CreateLaunchTemplateVersion",
    "ec2:CreateVolume",
    "ec2:DeleteKeyPair",
    "ec2:DeleteLaunchTemplate",
    "ec2:DeleteLaunchTemplateVersions",
    "ec2:DeleteSnapshot",
    "ec2:DeleteVolume",
    "ec2:DetachVolume",
    "ec2:DisassociateAddress",
    "ec2:EnableEbsEncryptionByDefault",
    "ec2:ImportKeyPair",
    "ec2:ModifyAddressAttribute",
    "ec2:ModifyAvailabilityZoneGroup",
    "ec2:ModifyCapacityReservation",
    "ec2:ModifyFleet",
    "ec2:ModifyImageAttribute",
    "ec2:ModifyInstanceAttribute",
    "ec2:ModifyLaunchTemplate",
    "ec2:ModifySpotFleetRequest",
    "ec2:ModifyVolume",
    "ec2:ModifyVolumeAttribute",
    "ec2:RebootInstances",
    "ec2:RequestSpotFleet",
    "ec2:RequestSpotInstances",
    "ec2:RunInstances",
    "ec2:RunScheduledInstances",
    "ec2:StartInstances",
    "ec2:StopInstances",
    "ec2:TerminateInstances"
  ]

  ec2_read_access = [
    "ec2:Describe*"
  ]
  ec2_key_access = [
    "ec2:CreateKeyPair",
    "ec2:ImportKeyPair"
  ]

  ec2_restart_access = [
    "ec2:RebootInstances",
    "ec2:StartInstances",
    "ec2:StopInstances"
  ]

  ecs_full_access = [
    "ecs:*"
  ]

  elasticache_full_access = [
    "elasticache:*"
  ]

  elastic_container_registry_read_access = [
    "ecr:Get*",
    "ecr:List*",
    "ecr:Describe*",
    "ecr:Batch*"
  ]

  elastic_container_registry_full_access = [
    "ecr:*"
  ]

  elastic_filesystem_full_access = [
    "elasticfilesystem:*"
  ]

  elastic_loadbalancing_full_access = [
    "elasticloadbalancing:*"
  ]

  elastic_map_reduce_full_access = [
    "elasticmapreduce:*"
  ]

  elastic_map_reduce_read_access = [
    "elasticmapreduce:Describe*",
    "elasticmapreduce:List*",
    "elasticmapreduce:Get*",
    "elasticmapreduce:View*"
  ]

  elastic_map_reduce_editor_access = [
    "elasticmapreduce:CreateEditor",
    "elasticmapreduce:DeleteEditor",
    "elasticmapreduce:OpenEditorInConsole",
    "elasticmapreduce:StartEditor",
    "elasticmapreduce:StopEditor"
  ]

  events_full_access = [
    "events:*"
  ]

  firehose_full_access = [
    "firehose:*"
  ]

  glue_full_access = [
    "glue:*"
  ]

  health_full_access = [
    "health:*"
  ]

  ########
  # Deprecated when retiring Datalake POC SSO Access
  ########
  # iam_read_access = [
  #   "iam:GenerateCredentialReport",
  #   "iam:GenerateServiceLastAccessedDetails",
  #   "iam:SimulateCustomPolicy",
  #   "iam:SimulatePrincipalPolicy",
  #   "iam:Get*",
  #   "iam:List*",
  #   "iam:PassRole"
  # ]

  iam_read_access = [
    "iam:Get*",
    "iam:List*"
  ]

  iam_passroles_access = [
    "iam:GetRole",
    "iam:ListRoles",
    "iam:PassRole"
  ]

  imagebuilder_full_access = [
    "imagebuilder:*"
  ]

  kinesis_full_access = [
    "kinesis:*"
  ]

  kinesis_analytic_full_access = [
    "kinesisanalytic:*"
  ]

  kms_full_access = [
    "kms:*"
  ]

  lakeformation_full_access = [
    "lakeformation:*"
  ]

  lakeformation_read_access = [
    "lakeformation:Describe*",
    "lakeformation:Get*",
    "lakeformation:List*"
  ]

  lambda_full_access = [
    "lambda:*"
  ]

  lambda_invoke_access = [
    "lambda:InvokeFunction"
  ]

  lambda_developer_access = [
    "lambda:Get*",
    "lambda:List*",
    "lambda:InvokeFunction",
    "lambda:UpdateFunctionConfiguration"
  ]

  rds_full_access = [
    "rds:*"
  ]

  rds_manage_access = [
    "rds:CreateDBInstance",
    "rds:CreateDBSnapshot",
    "rds:DeleteDBInstance",
    "rds:ModifyDBInstance"
  ]

  rds_read_access = [
    "rds:Describe*"
  ]

  redshift_full_access = [
    "redshift:*"
  ]

  s3_get_info = [
    "s3:ListBucket",
    "s3:GetBucket*",
    "s3:GetEncryptionConfiguration"
  ]

  s3_read_access = [
    "s3:Get*",
    "s3:List*"
  ]

  s3_write_access = [
    "s3:AbortMultipartUpload",
    "s3:Delete*",
    "s3:Put*",
    "s3:Restore*",
    "s3:List*",
    "s3:Get*"
  ]

  sagemaker_full_access = [
    "sagemaker:*"
  ]

  secretsmanager_full_access = [
    "secretsmanager:*"
  ]

  secretsmanager_read_access = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetResourcePolicy",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets",
    "secretsmanager:ListSecretVersionIds"
  ]

  service_catalog_full_access = [
    "servicecatalog:*"
  ]

  service_catalog_manage_access = [
    "servicecatalog:Provision*",
    "servicecatalog:TerminateProvisionedProduct"
  ]

  service_catalog_read_access = [
    "servicecatalog:Describe*",
    "servicecatalog:List*",
    "servicecatalog:Scan*",
    "servicecatalog:Search*"
  ]

  service_quotas_full_access = [
    "servicequotas:*"
  ]


  sns_developer_access = [
    "sns:ListSubscriptionsByTopic",
    "sns:CreateTopic",
    "sns:SetTopicAttributes",
    "sns:Subscribe",
    "sns:Publish"
  ]

  sns_full_access = [
    "sns:*"
  ]

  ########
  # Deprecated when retiring Datalake POC SSO Access
  ########
  # sns_read_access = [
  #   "sns:Subscribe",
  #   "sns:CreateTopic",
  #   "sns:ListTopics",
  #   "sns:GetTopicAttributes"
  # ]

  sns_read_access = [
    "sns:Get*",
    "sns:List*"
  ]

  sqs_full_access = [
    "sqs:*"
  ]

  sqs_developer_access = [
    "sqs:ChangeMessageVisibility",
    "sqs:ChangeMessageVisibilityBatch",
    "sqs:DeleteMessage",
    "sqs:DeleteMessageBatch",
    "sqs:GetQueueAttributes",
    "sqs:ReceiveMessage",
    "sqs:SendMessage",
    "sqs:GetQueueAttributes",
    "sqs:GetQueueUrl",
    "sqs:ListDeadLetterSourceQueues",
    "sqs:ListQueues"
  ]

  ssm_developer_access = [
    "ssm:DeleteParameter",
    "ssm:DeleteParameters",
    "ssm:DescribeParameters",
    "ssm:GetParameterHistory",
    "ssm:GetParametersByPath",
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:PutParameter"
  ]

  ssm_full_access = [
    "ssm:*"
  ]

  ssm_read_access = [
    "ssm:Describe*",
    "ssm:Get*"
  ]

  ssm_write_access = [
    "ssm:Delete*",
    "ssm:Put*"
  ]

  states_full_access = [
    "states:*"
  ]

  support_full_access = [
    "support:*"
  ]

  tag_full_access = [
    "tag:*"
  ]

  xray_full_access = [
    "xray:*"
  ]

}
