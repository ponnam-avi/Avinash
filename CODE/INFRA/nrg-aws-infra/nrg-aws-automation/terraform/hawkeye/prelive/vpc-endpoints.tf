####################
# Create VPC Endpoint for accessing S3 private buckets from VPC
####################
resource "aws_vpc_endpoint" "hawkeye_prelive_s3_endpoint" {
  vpc_id            = data.terraform_remote_state.nrg-hawkeye-prelive_infrastructure_workspace.outputs.vpc_id
  service_name      = "com.amazonaws.${local.aws_region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [data.terraform_remote_state.nrg-hawkeye-prelive_infrastructure_workspace.outputs.vpc_default_route_table_id]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-vpc-endpoint-s3"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpc-endpoint-s3"
    }
  )
}
#############################
#Create a vpc endpoint policy
#############################
resource "aws_vpc_endpoint_policy" "hawkeye_prelive_s3_endpointpolicy" {
  vpc_endpoint_id = aws_vpc_endpoint.hawkeye_prelive_s3_endpoint.id
  policy = <<POLICY
  {
    "Version": "2012-10-17",
	"Statement": [
		{
			"Effect": "Allow",
			"Principal": "*",
			"Action": "s3:*",
			"Resource": [
				"arn:aws:s3:::awue1-s3-nrg-prelive-commissions-api-hawkeye-statements",
				"arn:aws:s3:::awue1-s3-nrg-prelive-commissions-api-hawkeye-statements/*"
			]
		}
	]
  }
  POLICY
}