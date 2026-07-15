locals {
  aws_region = "us-east-1"

  # CCoE Naming Standards
  site = "awu1"

  aws_account_id = {
    cni_dev                   = "304290274547"
    cni_stage                 = "800960598020"
    cni_prod                  = "093770558507"
    ee_dev                    = "516766560851"
    ee_stage                  = "193192731455"
    ee_prod                   = "256785994672"
    gmd_dev                   = "334511024431"
    identity                  = "554569679915"
    nei_dev                   = "869161966180"
    nei_prod                  = "668134750218"
    nei_stage                 = "630148108362"
    nrg_datalake_dev          = "125501863445"
    nrg_datalake_prod         = "558224281434"
    nrg_datalake_sandbox      = "688747297709"
    nrg_datalake_stage        = "330491591159"
    nrg_sandbox               = "584304440172"
    nrg_dev                   = "637526694717"
    nrg_pci_dev               = "132995725112"
    nrg_pci_stage             = "014981965549"
    nrg_pci_prelive           = "273221498527"
    nrg_pci_prod              = "523045131764"
    nrg_stage                 = "225754802699"
    nrg_prelive               = "388794519493"
    nrg_prod                  = "696972039301"
    reliant_dev               = "238455410366"
    reliant_prelive           = "906035210033"
    reliant_prod              = "712690437286"
    reliant_sandbox           = "750089980934"
    reliant_stage             = "954395512151"
    nrg_vdi_dr                = "787205648225"
    nrg_sap_finance           = "626199284241"
    ne_retail_dev             = "389410116134"
    ne_retail_stage           = "709159888633"
    ne_retail_prod            = "115460861271"
    nrg_archive               = "491492812201"
    homeprotection_dev        = "490244157609"
    homeprotection_stage      = "729259867350"
    homeprotection_prod       = "484809419074"
    de_canada_dev             = "193241385549"
    de_canada_stage           = "988316026609"
    de_canada_prelive         = "576696469393"
    de_canada_prod            = "512713925502"
    nrg_shared_infra_dev      = "411441956033"
    nrg_shared_infra_prod     = "883476370907"
    dehq_dev                  = "883240998200"
    nrg_api_dev               = "883240998200"
    nrg_api_stage             = "130766781326"
    nrg_api_prelive           = "654654333095"
    nrg_api_prod              = "746885600131"
    nrg_ccr_dev               = "631825484016"
    nrg_ccr_stage             = "013386291780"
    nrg_ccr_prod              = "816353946394"
    nrg_shared_tooling_dev    = "683617076577"
    nrg_shared_tooling_prod   = "093085101558"
    gme_dev                   = "265357431303"
    gme_stage                 = "520547606145"
    gme_prelive               = "627895539472"
    gme_prod                  = "378089717335"
    de_dev                    = "555145400920"
    de_stage                  = "262262043861"
    de_prelive                = "834019731457"
    de_prod                   = "623893955691"
    nrg_datalake_tools_dev    = "883342541022"
    nrg_datalake_tools_prod   = "680359174418"
    nrg_east_dev              = "993641892324"
    nrg_east_stage            = "995485478168"
    nrg_east_prelive          = "093917372856"
    nrg_east_prod             = "329470834093"
    nrg_business_oam_dev      = "533267187124"
    nrg_business_oam_stage    = "339713164837"
    nrg_business_oam_prod     = "381492288811"
    nrg_vpp_registration_dev  = "533267072225"
    dptx_dev                  = "339713022096"    
    dptx_stage                = "590184045627"
    dptx_prelive              = "590183696527"
    dptx_prod                 = "058264450259"
    de_nadecorp_prod          = "216250514325"
    digital_marketing_stage   = "863429051581"
    digital_marketing_prod    = "298483610099"
    nrg_shared_network        = "957172867324"
  }

  policy_type = "AWS"


  aws_credentials_dev = {
    access_key_id     = var.aws_access_key_id_dev
    secret_access_key = var.aws_secret_access_key_dev
  }
  aws_credentials_stage = {
    access_key_id     = var.aws_access_key_id_stage
    secret_access_key = var.aws_secret_access_key_stage
  }
  aws_credentials_prelive = {
    access_key_id     = var.aws_access_key_id_prelive
    secret_access_key = var.aws_secret_access_key_prelive
  }
  aws_credentials_prod = {
    access_key_id     = var.aws_access_key_id_prod
    secret_access_key = var.aws_secret_access_key_prod
  }

  environment_account_managed_policies = [
    "service-role/AWSLambdaVPCAccessExecutionRole"
  ]

  # Settings used to define custom IAM policies for IAM Policy Documents

  airflow_full_access = [
    "airflow:*"
  ]

  apigateway_full_access = [
    "apigateway:*"
  ]
  apigateway_put_access = [
    "apigateway:PUT",
    "apigateway:PATCH",
    "apigateway:GET",
    "apigateway:POST",
    "apigateway:UpdateRestApiPolicy",
    "apigateway:DELETE"

  ]

  apigateway_manage_actions = [
    "apigateway:DELETE",
    "apigateway:GET",
    "apigateway:PATCH",
    "apigateway:POST"
  ]

  apigateway_manage_webacl_actions = [
    "apigateway:SetWebACL",
    "wafv2:AssociateWebACL",
    "wafv2:GetWebACLForResource",
    "wafv2:GetWebACL"
  ]

  application_autoscaling_full_access = [
    "application-autoscaling:*"
  ]

  application_autoscaling_read_access = [
    "application-autoscaling:Describe*"
  ]

  appmesh_full_access = [
    "appmesh:*"
  ]

  athena_full_access = [
    "athena:*"
  ]

  athena_all_workgroups = [
    "athena:ListWorkGroups",
    "athena:GetExecutionEngine",
    "athena:GetExecutionEngines",
    "athena:GetNamespace",
    "athena:GetCatalogs",
    "athena:GetNamespaces",
    "athena:GetTables",
    "athena:GetTable"
  ]

  athena_workgroup_specific = [
    "athena:StartQueryExecution",
    "athena:GetQueryResults",
    "athena:DeleteNamedQuery",
    "athena:GetNamedQuery",
    "athena:ListQueryExecutions",
    "athena:StopQueryExecution",
    "athena:GetQueryResultsStream",
    "athena:ListNamedQueries",
    "athena:CreateNamedQuery",
    "athena:GetQueryExecution",
    "athena:BatchGetNamedQuery",
    "athena:BatchGetQueryExecution",
    "athena:GetWorkGroup"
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

  batch_full_access = [
    "batch:*"
  ]

  cost_explorer_full_access = [
    "ce:*"
  ]

  cloudformation_full_access = [
    "cloudformation:*"
  ]

  cloudformation_read_actions = [
    "cloudformation:Describe*",
    "cloudformation:GetTemplateSummary",
    "cloudformation:List*"
  ]

  cloudformation_write_actions = [
    "cloudformation:CreateChangeSet",
    "cloudformation:CreateStack",
    "cloudformation:DeleteStack",
    "cloudformation:ExecuteChangeSet",
    "cloudformation:GetTemplate",
    "cloudformation:UpdateStack",
    "cloudformation:ValidateTemplate",
    "cloudformation:TagResource",
    "cloudformation:CancelUpdateStack",
    "cloudformation:DeleteChangeSet"
  ]

  cloudfront_read_actions = [
    "cloudfront:GetDistributionConfig"
  ]

  cloudfront_write_actions = [
    "cloudfront:CreateInvalidation",
    "cloudfront:UpdateDistribution"
  ]

  cloudfront_rw_actions = [
    "cloudfront:GetDistributionConfig",
    "cloudfront:CreateInvalidation",
    "cloudfront:UpdateDistribution"
  ]

  cloudtrail_full_access = [
    "cloudtrail:*"
  ]

  cloudtrail_read_actions = [
    "cloudtrail:DescribeTrails",
    "cloudtrail:Get*",
    "cloudtrail:List*",
    "cloudtrail:LookupEvents"
  ]

  cloudwatch_alarms_manage_actions = [
    "cloudwatch:DeleteAlarms",
    "cloudwatch:DescribeAlarms",
    "cloudwatch:DescribeAlarmsForMetric",
    "cloudwatch:PutMetricAlarm"
  ]

  cloudwatch_events_manage_actions = [
    "events:DeleteRule",
    "events:DescribeRule",
    "events:PutRule",
    "events:PutTargets",
    "events:RemoveTargets"
  ]

  cloudwatch_full_access = [
    "cloudwatch:*"
  ]

  cloudwatch_logs_full_access = [
    "logs:*"
  ]

  cloudwatch_logs_filters_manage_actions = [
    "logs:DeleteMetricFilter",
    "logs:DescribeMetricFilters",
    "logs:PutMetricFilter"
  ]

  cloudwatch_logs_queries_manage_actions = [
    "logs:PutQueryDefinition",
    "logs:DeleteQueryDefinition",
    "logs:DescribeQueryDefinitions"
  ]

  cloudwatch_logs_manage_access = [
    "logs:CreateExportTask",
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:DescribeDestinations",
    "logs:DescribeExportTasks",
    "logs:DescribeLogGroups",
    "logs:FilterLogEvents",
    "logs:PutDestination",
    "logs:PutDestinationPolicy",
    "logs:PutLogEvents",
    "logs:PutMetricFilter",
    "logs:PutRetentionPolicy"
  ]

  cloudwatch_logs_limited_access = [
    "logs:CreateLogDelivery",
    "logs:DescribeLogGroups"
  ]

  comprehend_full_access = [
    "comprehend:*"
  ]

  cognito_read_actions = [
    "cognito-idp:ListUserPools",
    "cognito-idp:ListUserPoolClients",
    "cognito-idp:ListUsers",
    "cognito-idp:AdminGetUser",
    "cognito-idp:Describe*"

  ]

  cognito_write_actions = [
    "cognito-idp:AdminDeleteUserAttributes",
    "cognito-idp:AdminCreateUser",
    "cognito-idp:AdminDeleteUser",
    "cognito-idp:AdminSetUserPassword",
    "cognito-idp:AdminUpdateUserAttributes"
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

  dynamodb_read_actions = [
    "dynamodb:BatchGetItem",
    "dynamodb:Describe*",
    "dynamodb:GetItem",
    "dynamodb:List*",
    "dynamodb:Query",
    "dynamodb:Scan"
  ]

  dynamodb_write_actions = [
    "dynamodb:BatchWriteItem",
    "dynamodb:CreateGlobalTable",
    "dynamodb:CreateTable",
    "dynamodb:DeleteTable",
    "dynamodb:PutItem"
  ]

  dynamodb_manage_actions = [
    "dynamodb:DescribeContinuousBackups",
    "dynamodb:TagResource",
    "dynamodb:UntagResource",
    "dynamodb:UpdateContinuousBackups",
    "dynamodb:UpdateItem",
    "dynamodb:UpdateTable",
    "dynamodb:UpdateTimeToLive"
  ]

  dynamodb_manage_items = [
    "dynamodb:DeleteItem"
  ]

  dynamodb_developer_actions = [
    "dynamodb:PartiQLUpdate",
    "dynamodb:PartiQLSelect",
    "dynamodb:PartiQLInsert",
    "dynamodb:PartiQLDelete",
    "dynamodb:BatchExecuteStatement"
  ]

  dynamodb_streams_actions = [
    "dynamodb:ListStreams",
    "dynamodb:GetShardIterator",
    "dynamodb:GetRecords",
    "dynamodb:DescribeStream"
  ]

  dynamodb_rw_actions = [
    "dynamodb:BatchGetItem",
    "dynamodb:Describe*",
    "dynamodb:GetItem",
    "dynamodb:List*",
    "dynamodb:Query",
    "dynamodb:Scan",
    "dynamodb:BatchWriteItem",
    "dynamodb:CreateGlobalTable",
    "dynamodb:CreateTable",
    "dynamodb:DeleteTable",
    "dynamodb:PutItem",
    "dynamodb:TagResource",
    "dynamodb:UntagResource",
    "dynamodb:UpdateContinuousBackups",
    "dynamodb:UpdateItem",
    "dynamodb:UpdateTable",
    "dynamodb:UpdateTimeToLive"
  ]

  ec2_full_access = [
    "ec2:*"
  ]

  ec2_manage_actions = [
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
    "ec2:CreateTags",
    "ec2:CreateVolume",
    "ec2:DeleteKeyPair",
    "ec2:DeleteLaunchTemplate",
    "ec2:DeleteLaunchTemplateVersions",
    "ec2:DeleteSnapshot",
    "ec2:DeleteVolume",
    "ec2:DeregisterImage",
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
    "ec2:RegisterImage",
    "ec2:ReplaceIamInstanceProfileAssociation",
    "ec2:RequestSpotFleet",
    "ec2:RequestSpotInstances",
    "ec2:RunInstances",
    "ec2:RunScheduledInstances",
    "ec2:StartInstances",
    "ec2:StopInstances",
    "ec2:TerminateInstances"
  ]

  ec2_read_actions = [
    "ec2:Describe*"
  ]

  ecs_full_access = [
    "ecs:*"
  ]

  ecs_manage_access = [
    "ecs:CreateService",
    "ecs:DeleteService",
    "ecs:DeleteTaskSet",
    "ecs:DeregisterContainerInstance",
    "ecs:StartTask",
    "ecs:StopTask",
    "ecs:RunTask",
    "ecs:UpdateService",
    "ecs:UpdateServicePrimaryTaskSet",
    "ecs:UpdateTaskSet",
    "ecs:TagResource",
    "ecs:ExecuteCommand",
    "ecs:StartTelemetrySession",
    "ecs:Submit*",
    "ecs:UpdateContainerInstancesState",
    "ecs:UpdateCapacityProvider",
    "ecs:UpdateContainerAgent",
    "ecs:PutClusterCapacityProviders",
    "ecs:Describe*",
    "ecs:List*"
  ]

  ecs_task_access = [
    "ecs:CreateTaskSet",
    "ecs:DeregisterTaskDefinition",
    "ecs:RegisterTaskDefinition",
    "ecs:CreateCapacityProvider",
    "ecs:List*",
    "ecs:Describe*"
  ]

  combined_generic_access = [
    "ecs:CreateTaskSet",
    "ecs:DeregisterTaskDefinition",
    "ecs:RegisterTaskDefinition",
    "ecs:CreateCapacityProvider",
    "ecs:List*",
    "ecs:Describe*",
    "elasticloadbalancing:RegisterTargets",
    "elasticloadbalancing:DeRegisterTargets",
    "elasticloadbalancing:Describe*",
    "elasticloadbalancing:AddTags",
    "elasticloadbalancing:CreateRule",
    "elasticloadbalancing:CreateTargetGroup",
    "elasticloadbalancing:Modify*",
    "elasticloadbalancing:SetRulePriorities",
    "application-autoscaling:*",
    "cloudwatch:GetMetricStatistics",
    "cloudwatch:ListMetrics",
    "cloudwatch:DescribeAlarmsForMetric",
    "ecr:createRepository",
    "ecr:TagResource",
    "ecr:Describe*",
    "ecr:Put*",
    "ecr:Get*",
    "ecr:StartLifecyclePolicyPreview",
    "ecr:SetRepositoryPolicy",
    "ecr:CompleteLayerUpload",
    "ecr:UploadLayerPart",
    "ecr:InitiateLayerUpload",
    "ecr:BatchGetImage",
    "ecr:BatchCheckLayerAvailability",
    "sns:Subscribe",
    "sns:Unsubscribe",
    "sns:ListSubscriptionsByTopic",
    "scheduler:*",
    "SES:CreateTemplate",
    "SES:GetTemplate",
    "SES:ListTemplates",
    "SES:UpdateTemplate",
    "SES:DeleteTemplate"   
  ]

   scheduler_actions = [
    "scheduler:GetSchedule",
    "scheduler:CreateSchedule"
  ]


  cloudwatch_alarm_access = [
    "cloudwatch:Describe*",
    "cloudwatch:PutMetricAlarm",
    "cloudwatch:DeleteAlarms",
    "cloudwatch:DisableAlarmActions",
    "cloudwatch:EnableAlarmActions"
  ]
  ## TODO: Delete the below one as on one is using (has small typo too)
  ecs_autoscaling_cloudwtsch_metrics_access = [
    "cloudwatch:GetMetricStatistics",
    "cloudwatch:ListMetrics",
    "cloudwatch:DescribeAlarmsForMetric"
  ]

  elastic_load_balancing_access = [
    "elasticloadbalancing:CreateListener",
    "elasticloadbalancing:ModifyListener",
    "elasticloadbalancing:DeleteListener",
    "elasticloadbalancing:CreateRule",
    "elasticloadbalancing:ModifyRule",
    "elasticloadbalancing:DeleteRule",
    "elasticloadbalancing:DescribeLoadBalancers",
    "elasticloadbalancing:DescribeListeners",
    "elasticloadbalancing:DescribeListenerCertificates",
    "elasticloadbalancing:DescribeRules",
    "elasticloadbalancing:DescribeTargetGroups",
    "elasticloadbalancing:DescribeTargetHealth",
    "elasticloadbalancing:AddTags",
    "elasticloadbalancing:RemoveTags",
    "elasticloadbalancing:DescribeListenerCertificates",
    "elasticloadbalancing:AddListenerCertificates",
    "elasticloadbalancing:RemoveListenerCertificates"
  ]

  ecs_untag_access = [
    "ecs:UntagResource"
  ]

  elasticache_full_access = [
    "elasticache:*"
  ]

  elastic_filesystem_full_access = [
    "elasticfilesystem:*"
  ]

  elastic_loadbalancing_full_access = [
    "elasticloadbalancing:*"
  ]

  elastic_loadbalancing_manage_access = [
    "elasticloadbalancing:RegisterTargets",
    "elasticloadbalancing:DeRegisterTargets",
    "elasticloadbalancing:Describe*",
    "elasticloadbalancing:AddTags",
    "elasticloadbalancing:CreateRule",
    "elasticloadbalancing:CreateTargetGroup",
    "elasticloadbalancing:Modify*",
    "elasticloadbalancing:SetRulePriorities"
  ]

  elastic_map_reduce_full_access = [
    "elasticmapreduce:*"
  ]

  elastic_map_reduce_read_actions = [
    "elasticmapreduce:Describe*",
    "elasticmapreduce:Get*",
    "elasticmapreduce:List*",
    "elasticmapreduce:ViewEventsFromAllClustersInConsole"
  ]

  elastic_map_reduce_write_actions = [
    "elasticmapreduce:TerminateJobFlows"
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

  glue_read_access = [
    "glue:SearchTables",
    "glue:GetCrawler",
    "glue:GetDataCatalogEncryptionSettings",
    "glue:BatchGetDevEndpoints",
    "glue:CheckSchemaVersionValidity",
    "glue:GetTableVersions",
    "glue:GetPartitions",
    "glue:GetMLTransform",
    "glue:GetWorkflowRunProperties",
    "glue:GetSchema",
    "glue:GetDevEndpoint",
    "glue:GetSecurityConfiguration",
    "glue:GetResourcePolicy",
    "glue:GetTrigger",
    "glue:GetUserDefinedFunction",
    "glue:GetJobRun",
    "glue:GetResourcePolicies",
    "glue:GetUserDefinedFunctions",
    "glue:GetClassifier",
    "glue:GetSchemaByDefinition",
    "glue:ListWorkflows",
    "glue:GetJobs",
    "glue:GetTables",
    "glue:GetSchemaVersionsDiff",
    "glue:GetTriggers",
    "glue:GetWorkflowRun",
    "glue:GetMapping",
    "glue:GetPartition",
    "glue:GetDevEndpoints",
    "glue:BatchGetWorkflows",
    "glue:ListDevEndpoints",
    "glue:BatchGetJobs",
    "glue:ListRegistries",
    "glue:GetJob",
    "glue:GetWorkflow",
    "glue:ListSchemaVersions",
    "glue:GetConnections",
    "glue:GetCrawlers",
    "glue:GetClassifiers",
    "glue:GetCatalogImportStatus",
    "glue:GetTableVersion",
    "glue:GetConnection",
    "glue:ListMLTransforms",
    "glue:ListSchemas",
    "glue:GetJobBookmark",
    "glue:GetMLTransforms",
    "glue:GetRegistry",
    "glue:BatchGetPartition",
    "glue:GetMLTaskRuns",
    "glue:GetSecurityConfigurations",
    "glue:ListTriggers",
    "glue:GetDatabases",
    "glue:ListJobs",
    "glue:GetTags",
    "glue:GetTable",
    "glue:GetDatabase",
    "glue:GetMLTaskRun",
    "glue:GetDataflowGraph",
    "glue:BatchGetCrawlers",
    "glue:GetSchemaVersion",
    "glue:QuerySchemaVersionMetadata",
    "glue:BatchGetTriggers",
    "glue:GetWorkflowRuns",
    "glue:GetPlan",
    "glue:ListCrawlers",
    "glue:GetCrawlerMetrics",
    "glue:GetJobRuns"
  ]

  health_full_access = [
    "health:*"
  ]

  iam_attach_roles_actions = [
    "iam:AttachRolePolicy"
  ]

  iam_read_actions = [
    "iam:Get*",
    "iam:List*"
  ]

  iam_read_roles_actions = [
    "iam:ListAttachedRolePolicies",
    "iam:ListInstanceProfilesForRole",
    "iam:ListRolePolicies",
    "iam:ListRoleTags",
    "iam:GetRole",
    "iam:GetRolePolicy",
    "iam:GetServiceLinkedRoleDeletionStatus",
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

  kms_deployment_actions = [
    "kms:CreateGrant"
  ]

  kms_full_access = [
    "kms:*"
  ]

  lakeformation_read_actions = [
    "lakeformation:DescribeResource",
    "lakeformation:GetDataLakeSettings",
    "lakeformation:GetEffectivePermissionsForPath",
    "lakeformation:ListPermissions",
    "lakeformation:ListResources"
  ]

  lakeformation_full_access = [
    "lakeformation:*"
  ]

  lambda_manage_actions = [
    "lambda:AddPermission",
    "lambda:CreateAlias",
    "lambda:CreateFunction",
    "lambda:DeleteAlias",
    "lambda:DeleteFunction",
    "lambda:DeleteLayerVersion",
    "lambda:DeleteProvisionedConcurrencyConfig",
    "lambda:EnableReplication*",
    "lambda:GetFunction",
    "lambda:GetAlias",
    "lambda:GetFunctionConfiguration",
    "lambda:GetLayerVersion",
    "lambda:GetProvisionedConcurrencyConfig",
    "lambda:InvokeFunction",
    "lambda:ListProvisionedConcurrencyConfigs",
    "lambda:ListTags",
    "lambda:ListVersionsByFunction",
    "lambda:PublishLayerVersion",
    "lambda:PublishVersion",
    "lambda:PutProvisionedConcurrencyConfig",
    "lambda:RemovePermission",
    "lambda:TagResource",
    "lambda:UntagResource",
    "lambda:UpdateAlias",
    "lambda:UpdateFunctionCode",
    "lambda:UpdateFunctionConfiguration",
    "lambda:DeleteFunctionEventInvokeConfig"
  ]

  lambda_eventsource_actions = [
    "lambda:CreateEventSourceMapping",
    "lambda:DeleteEventSourceMapping",
    "lambda:GetEventSourceMapping",
    "lambda:UpdateEventSourceMapping"
  ]

  state_machine_manage_actions = [
    "states:ListStateMachines",
    "states:ListActivities",
    "states:CreateStateMachine",
    "states:CreateActivity",
    "states:TagResource",
    "states:DescribeStateMachine",
    "states:DeleteStateMachine",
    "states:UpdateStateMachine"
  ]

  pass_role = [
    "iam:PassRole",
    "iam:ListRoles",
    "iam:GetRole"
  ]


  lambda_full_access = [
    "lambda:*"
  ]

  rds_full_access = [
    "rds:*"
  ]

  redshift_full_access = [
    "redshift:*"
  ]

  s3_filebased_ingestion_read_actions = [
    "s3:GetBucketLocation",
    "s3:GetAccountPublicAccessBlock",
    "s3:GetAccessPoint",
    "s3:ListAllMyBuckets",
    "s3:ListJobs",
    "s3:ListAccessPoints"
  ]

  s3_explicit_read_actions = [
    "s3:GetAccountPublicAccessBlock",
    "s3:GetBucketAcl",
    "s3:GetBucketLocation",
    "s3:GetBucketPolicyStatus",
    "s3:GetBucketPublicAccessBlock",
    "s3:GetAccessPoint",
    "s3:GetBucketPolicy",
    "s3:ListAllMyBuckets",
    "s3:ListJobs",
    "s3:ListAccessPoints"
  ]

  s3_get_info = [
    "s3:GetBucket*",
    "s3:GetEncryptionConfiguration"
  ]

  s3_list_bucket = [
    "s3:ListBucket"
  ]


  s3_read_actions = [
    "s3:Get*",
    "s3:List*"
  ]

  s3_write_actions = [
    "s3:Put*",
    "s3:Restore"
  ]

  s3_lrw_actions = [
    "s3:ListBucket",
    "s3:Get*",
    "s3:List*",
    "s3:Put*",
    "s3:Restore"
  ]

  s3_read_object_actions = [
    "s3:GetObject",
    "s3:GetObjectAcl",
    "s3:GetObjectLegalHold",
    "s3:GetObjectRetention",
    "s3:GetObjectTagging",
    "s3:GetObjectTorrent",
    "s3:GetObjectVersion",
    "s3:GetObjectVersionAcl",
    "s3:GetObjectVersionForReplication",
    "s3:GetObjectVersionTagging",
    "s3:GetObjectVersionTorrent",
    "s3:ListMultipartUploadParts"
  ]

  s3_read_write_actions = [
    "s3:PutObject*",
    "s3:GetObject*",
    "s3:DeleteObject*"
  ]

  s3_write_object_actions = [
    "s3:AbortMultipartUpload",
    "s3:DeleteObject",
    "s3:DeleteObjectVersion",
    "s3:PutObject",
    "s3:PutObjectLegalHold",
    "s3:PutObjectRetention",
    "s3:ReplicateDelete",
    "s3:ReplicateObject",
    "s3:RestoreObject"
  ]

  s3_rw_object_actions = [
    "s3:GetObject",
    "s3:GetObjectAcl",
    "s3:GetObjectLegalHold",
    "s3:GetObjectRetention",
    "s3:GetObjectTagging",
    "s3:GetObjectTorrent",
    "s3:GetObjectVersion",
    "s3:GetObjectVersionAcl",
    "s3:GetObjectVersionForReplication",
    "s3:GetObjectVersionTagging",
    "s3:GetObjectVersionTorrent",
    "s3:ListMultipartUploadParts",
    "s3:ListBucket",
    "s3:AbortMultipartUpload",
    "s3:DeleteObject",
    "s3:DeleteObjectVersion",
    "s3:PutObject",
    "s3:PutObjectLegalHold",
    "s3:PutObjectRetention",
    "s3:ReplicateDelete",
    "s3:ReplicateObject",
    "s3:RestoreObject"
  ]

s3_rw_object_condensed_actions = [
    "s3:GetObject*",
    "s3:ListMultipartUploadParts",
    "s3:ListBucket",
    "s3:AbortMultipartUpload",
    "s3:DeleteObject",
    "s3:DeleteObjectVersion",
    "s3:PutObject",
    "s3:PutObjectLegalHold",
    "s3:PutObjectRetention",
    "s3:ReplicateDelete",
    "s3:ReplicateObject",
    "s3:RestoreObject"
]

  s3_manage_bucket_actions = [
    "s3:CreateBucket",
    "s3:Get*",
    "s3:List*",
    "s3:Put*"
  ]

  s3_file_edi = [
    "s3:ListJobs",
    "s3:ListAllMyBuckets",
    "s3:ListAccessPoints",
    "s3:GetBucketLocation",
    "s3:GetAccountPublicAccessBlock",
    "s3:GetAccessPoint"

  ]
  sagemaker_full_access = [
    "sagemaker:*"
  ]

  sagemaker_manage_access = [
    "sagemaker:CreateModel",
    "sagemaker:CreateEndpointConfig",
    "sagemaker:CreateEndpoint",
    "sagemaker:DeleteEndpointConfig",
    "sagemaker:DeleteModel",
    "sagemaker:DeleteEndpoint"
  ]

  sagemaker_read_actions = [
    "sagemaker:Describe*",
    "sagemaker:Get*",
    "sagemaker:List*"
  ]

  secretsmanager_full_access = [
    "secretsmanager:*"
  ]

  secretsmanager_read_actions = [
    "secretsmanager:Describe*",
    "secretsmanager:Get*",
    "secretsmanager:List*"
  ]

  service_catalog_full_access = [
    "servicecatalog:*"
  ]

  service_catalog_manage_actions = [
    "servicecatalog:ProvisionProduct",
    "servicecatalog:TerminateProvisionedProduct"
  ]

  service_quotas_full_access = [
    "servicequotas:*"
  ]

  sns_full_access = [
    "sns:*"
  ]

  sns_manage_actions = [
    "sns:CreateTopic",
    "sns:DeleteTopic",
    "sns:GetTopicAttributes",
    "sns:ListSubscriptionsByTopic",
    "sns:SetTopicAttributes",
    "sns:Subscribe",
    "sns:Unsubscribe",
    "sns:TagResource"
  ]

  sns_read_actions = [
    "sns:Subscribe",
    "sns:CreateTopic",
    "sns:ListTopics",
    "sns:GetTopicAttributes"
  ]

  sns_subscribe_actions = [
    "sns:Subscribe",
    "sns:Unsubscribe"
  ]

  sqs_full_access = [
    "sqs:*"
  ]

  sqs_manage_actions = [
    "sqs:CreateQueue",
    "sqs:DeleteQueue",
    "sqs:GetQueueAttributes",
    "sqs:ListQueue",
    "sqs:SetQueueAttributes",
    "sqs:tagqueue"
  ]

  sqs_manage_actions_sap = [
    "sqs:ChangeMessageVisibility",
    "sqs:ChangeMessageVisibilityBatch",
    "sqs:DeleteMessage",
    "sqs:DeleteMessageBatch",
    "sqs:GetQueueAttributes",
    "sqs:ReceiveMessage",
    "sqs:SendMessage"
  ]

  ssm_full_access = [
    "ssm:*"
  ]

  states_full_access = [
    "states:*"
  ]

  ssm_parameterstore_read_actions = [
    "ssm:DescribeParameters",
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath"
  ]

  ssm_parameterstore_manage_actions = [
    "ssm:DeleteParameter",
    "ssm:DeleteParameters",
    "ssm:DescribeParameters",
    "ssm:GetParameter",
    "ssm:GetParameterHistory",
    "ssm:GetParameters",
    "ssm:GetParametersByPath",
    "ssm:PutParameter"
  ]

  ssm_parameterstore_rm_actions = [
    "ssm:DescribeParameters",
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DeleteParameter",
    "ssm:DeleteParameters",
    "ssm:GetParameterHistory",
    "ssm:PutParameter"
  ]

  support_full_access = [
    "support:*"
  ]

  tag_full_access = [
    "tag:*"
  ]

  waf_webacl_list_actions = [
    "wafv2:GetWebACLForResource",
    "wafv2:ListWebACLs"
  ]

  waf_webacl_manage_actions = [
    "wafv2:AssociateWebACL",
    "wafv2:GetWebACL"
  ]
  
  xray_full_access = [
    "xray:*"
  ]

  ecr_full_access = [
    "ecr:*"
  ]

  ecr_manage_access = [
    "ecr:createRepository",
    "ecr:TagResource",
    "ecr:Describe*",
    "ecr:Put*",
    "ecr:Get*",
    "ecr:StartLifecyclePolicyPreview",
    "ecr:SetRepositoryPolicy",
    "ecr:CompleteLayerUpload",
    "ecr:UploadLayerPart",
    "ecr:InitiateLayerUpload",
    "ecr:BatchGetImage",
    "ecr:BatchCheckLayerAvailability"
  ]

  ecr_deploy_actions = [
    "ecr:BatchGetImage",
    "ecr:BatchCheckLayerAvailability",
    "ecr:CompleteLayerUpload",
    "ecr:Describe*",
    "ecr:GetDownloadUrlForLayer",
    "ecr:InitiateLayerUpload",
    "ecr:ListImages",
    "ecr:PutImage",
    "ecr:UploadLayerPart"
  ]

  ecr_auth_actions = [
    "ecr:GetAuthorizationToken"
  ]

  elasticbeanstalk_env_actions = [
    "elasticbeanstalk:DescribeEnvironments",
    "elasticbeanstalk:CreateEnvironment",
    "elasticbeanstalk:UpdateEnvironment",
    "elasticbeanstalk:DeleteApplicationVersion"
  ]

  elasticbeanstalk_general_actions = [
    "elasticbeanstalk:CreateApplicationVersion",
    "elasticbeanstalk:CreateStorageLocation",
    "elasticbeanstalk:DescribeApplications",
    "elasticbeanstalk:DescribeEvents"
  ]

  elasticbeanstalk_allnonresourcecalls_actions = [
    "elasticbeanstalk:CheckDNSAvailability",
    "elasticbeanstalk:CreateStorageLocation"
  ]

  cohesity_actions = [
    "cloudformation:UpdateStack",
    "cloudformation:ListStackResources",
    "cloudformation:CreateStack",
    "cloudformation:GetTemplate",
    "cloudformation:DeleteStack",
    "cloudformation:DescribeStacks",
    "cloudformation:ValidateTemplate",
    "cloudformation:DescribeStackEvents",
    "ec2:DescribeInstances",
    "ec2:DeleteTags",
    "ec2:DescribeRegions",
    "ec2:DeleteVolume",
    "ec2:DescribeNetworkInterfaces",
    "ec2:StartInstances",
    "ec2:DescribeVolumes",
    "ec2:AttachVolume",
    "ec2:DescribeInstanceStatus",
    "ec2:DetachVolume",
    "ec2:DetachNetworkInterface",
    "ec2:TerminateInstances",
    "ec2:ModifyVolumeAttribute",
    "ec2:CreateTags",
    "ec2:ModifyNetworkInterfaceAttribute",
    "ec2:DeleteNetworkInterface",
    "ec2:RunInstances",
    "ec2:StopInstances",
    "ec2:CreateVolume",
    "ec2:CreateNetworkInterface",
    "ec2:AttachNetworkInterface",
    "ec2:DescribeSubnets",
    "ec2:AuthorizeSecurityGroupIngress",
    "ec2:RevokeSecurityGroupEgress",
    "ec2:RevokeSecurityGroupIngress",
    "ec2:DescribeAvailabilityZones",
    "ec2:CreateSecurityGroup",
    "ec2:AuthorizeSecurityGroupEgress",
    "ec2:DescribeSecurityGroups",
    "ec2:DescribeVpcs",
    "ec2:DeleteSecurityGroup",
    "ssm:SendCommand",
    "ssm:GetCommandInvocation",
    "s3:CreateBucket",
    "s3:GetObject",
    "s3:PutObject",
    "s3:DeleteObject",
    "s3:DeleteBucket"
  ]

  cognito_deploy_actions = [
    "cognito-idp:UpdateUserPool"
  ]

  
  ses_send_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"  
  ]

  ses_mail_actions = [
    "SES:CreateTemplate",
    "SES:GetTemplate",
    "SES:ListTemplates",
    "SES:UpdateTemplate",
    "SES:DeleteTemplate"
  ]

  ses_send_templated_email_actions = [
    "ses:SendTemplatedEmail",
    "ses:GetTemplate"
  ]

  eventbridge_scheduler_access = [
    "scheduler:*"
  ]

  dynatrace_aws_monitoring_actions = [
    "acm-pca:ListCertificateAuthorities",
    "apigateway:GET",
    "apprunner:ListServices",
    "appstream:DescribeFleets",
    "appsync:ListGraphqlApis",
    "athena:ListWorkGroups",
    "autoscaling:DescribeAutoScalingGroups",
    "cloudformation:ListStackResources",
    "cloudfront:ListDistributions",
    "cloudhsm:DescribeClusters",
    "cloudsearch:DescribeDomains",
    "cloudwatch:GetMetricData",
    "cloudwatch:GetMetricStatistics",
    "cloudwatch:ListMetrics",
    "codebuild:ListProjects",
    "datasync:ListTasks",
    "dax:DescribeClusters",
    "directconnect:DescribeConnections",
    "dms:DescribeReplicationInstances",
    "dynamodb:ListTables",
    "dynamodb:ListTagsOfResource",
    "ec2:DescribeAvailabilityZones",
    "ec2:DescribeInstances",
    "ec2:DescribeNatGateways",
    "ec2:DescribeSpotFleetRequests",
    "ec2:DescribeTransitGateways",
    "ec2:DescribeVolumes",
    "ec2:DescribeVpnConnections",
    "ecs:ListClusters",
    "eks:ListClusters",
    "elasticache:DescribeCacheClusters",
    "elasticbeanstalk:DescribeEnvironmentResources",
    "elasticbeanstalk:DescribeEnvironments",
    "elasticfilesystem:DescribeFileSystems",
    "elasticloadbalancing:DescribeInstanceHealth",
    "elasticloadbalancing:DescribeListeners",
    "elasticloadbalancing:DescribeLoadBalancers",
    "elasticloadbalancing:DescribeRules",
    "elasticloadbalancing:DescribeTags",
    "elasticloadbalancing:DescribeTargetHealth",
    "elasticmapreduce:ListClusters",
    "elastictranscoder:ListPipelines",
    "es:ListDomainNames",
    "events:ListEventBuses",
    "firehose:ListDeliveryStreams",
    "fsx:DescribeFileSystems",
    "gamelift:ListFleets",
    "glue:GetJobs",
    "inspector:ListAssessmentTemplates",
    "kafka:ListClusters",
    "kinesis:ListStreams",
    "kinesisanalytics:ListApplications",
    "kinesisvideo:ListStreams",
    "lambda:ListFunctions",
    "lambda:ListTags",
    "lex:GetBots",
    "logs:DescribeLogGroups",
    "mediaconnect:ListFlows",
    "mediaconvert:DescribeEndpoints",
    "mediapackage-vod:ListPackagingConfigurations",
    "mediapackage:ListChannels",
    "mediatailor:ListPlaybackConfigurations",
    "opsworks:DescribeStacks",
    "qldb:ListLedgers",
    "rds:DescribeDBClusters",
    "rds:DescribeDBInstances",
    "rds:DescribeEvents",
    "rds:ListTagsForResource",
    "redshift:DescribeClusters",
    "robomaker:ListSimulationJobs",
    "route53:ListHostedZones",
    "route53resolver:ListResolverEndpoints",
    "s3:ListAllMyBuckets",
    "sagemaker:ListEndpoints",
    "sns:ListTopics",
    "sqs:ListQueues",
    "storagegateway:ListGateways",
    "sts:GetCallerIdentity",
    "swf:ListDomains",
    "tag:GetResources",
    "tag:GetTagKeys",
    "transfer:ListServers",
    "workmail:ListOrganizations",
    "workspaces:DescribeWorkspaces"
  ]

  cloudfront_cache_actions = [
    "cloudfront:CreateInvalidation"
  ]

    databricks_gcp_airflow = [
    "lambda:InvokeFunction",
    "sns:publish"
  ]

  kinesis_monitron = [
    "kinesis:ListShards",
    "kinesis:GetShardIterator",
    "kinesis:GetRecords",
    "kinesis:DescribeStreamConsumer",
    "kinesis:SubscribeToShard"
  ]
  codedeploy_actions = [
    "codedeploy:CreateDeployment",
    "codedeploy:GetDeployment",
    "codedeploy:ListDeployments",
    "codedeploy:GetDeploymentGroup",
    "codedeploy:ListDeploymentGroups",
    "codedeploy:GetApplication",
    "codedeploy:ListApplications",
    "codedeploy:BatchGetDeploymentGroups",
    "codedeploy:BatchGetApplications",
    "codedeploy:BatchGetDeployments",
    "codedeploy:GetApplicationRevision",
    "codedeploy:GetDeploymentConfig",
    "codedeploy:RegisterApplicationRevision",
    "codedeploy:GetDeploymentInstance"
  ]
  codedeploy_instance_actions = [
    "ec2:DescribeInstances",
    "ec2:DescribeInstanceStatus",
    "autoscaling:DescribeAutoScalingGroups",
    "autoscaling:DescribeScalingActivities",
    "autoscaling:DescribeLoadBalancerTargetGroups",
    "autoscaling:DescribePolicies"
  ]
}