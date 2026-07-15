# Module to Create REST API Gateway-edge

## Overview

This Terraform configuration is designed to create and manage resources for an AWS Public API Gateway Domain. 
It includes the creation of an API Gateway, a custom domain for the API Gateway, Route 53 DNS records, and 
AWS Certificate Manager (ACM) certificates for the custom domain.

## Main Resources

1. **AWS API Gateway (Rest API)**
	-Creates the core API endpoint for your service.
	-Configurable endpoint type (currently EDGE for global access).
	-Supports tagging for organization and management.

2. **AWS API Gateway Custom Domain Name**
	-Associates your chosen custom domain (e.g., api.example.com) with the API Gateway.
	-Enforces a specified security policy (default TLS_1_2).
	-Requires a valid ACM certificate.

3. **AWS Route 53 DNS Record**
	-Creates a DNS entry in your Route 53 hosted zone.
	-Points your custom domain to the API Gateway's infrastructure (CloudFront for EDGE).
	-Uses an alias record for optimal routing and health checks.

4. **AWS Certificate Manager (ACM) Certificate**
	-Requests an SSL/TLS certificate for your custom domain.
	-Uses DNS validation to verify domain ownership.
	-Serves as the foundation for secure HTTPS connections.

5. **AWS ACM Certificate Validation**
	-Automates the process of validating the requested ACM certificate.
	-Waits for DNS records to propagate and ACM to confirm validation.
	-Ensures the certificate is ready for use with the custom domain.

## Usage

```hcl
module "aws_api_gateway_domain" {
  source = "./path/to/module"

  api_gw_name          = "example-api-gateway"
  endpoint_type        = "EDGE"
  api_gw_tags          = { Environment = "Production", Project = "ExampleProject" }
  api_gw_domain_name   = "api.example.com"
  security_policy      = "TLS_1_2"
  api_gw_domain_tags   = { Environment = "Production", Project = "ExampleProject" }
  zone_id              = "local.private_zone_id"
  route53_record_type  = "A"
  cert_domain_name     = "example.com"
  api_gw_cert_tags     = { Environment = "Production", Project = "ExampleProject" }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| api\_gw\_name | API Gateway Name | `string` | n/a | yes |
| endpoint\_type | Endpoint Type | `string` | EDGE | no |
| api\_gw\_tags | API Gateway Tags | `map(string)` | n/a | yes |
| api\_gw\_domain\_name | API Gateway Domain Name | `string` | n/a | yes |
| security\_policy | Security Policy | `string` | TLS_1_2 | no |
| api\_gw\_domain\_tags | Tags for API Gateway Domain | `map(string)` | n/a | yes |
| zone\_id | Private Zone ID from NRG Shared Network Infrastructure | `string` | n/a | yes |
| route53\_record\_type | Route 53 Record Type | `string` | A | no |
| cert\_domain\_name | Certificate Domain Name | `string` | n/a | yes |
| api\_gw\_cert\_tags | Tags for API Gateway Certificate | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| id | API Gateway ID |
| domain\_name | API Gateway Domain Name |
| execution\_arn | Execute ARN |