###  wheelock.nrg.com
- A standalone distribution for the Wheelock brand.

### 2. leads.nrg.com
- A multi-tenant distribution for 11 marketing microsites.
- Microsites are served as domain aliases under this CloudFront.
- Each microsite has a dedicated ECS Fargate backend and ALB target group.

### CloudFront Distributions
- 1 for "wheelock.nrg.com"
- 1 for "leads.nrg.com" (shared by 11 microsites)

### Each domain is routed via:
- Route 53 A records
- CloudFront aliases
- ALB listener rules → ECS target groups

### ALB & ECS
- Shared Application Load Balancer routes requests based on domain
- Each microsite has a separate ECS Fargate service and ALB target group

### S3 Buckets
- CloudFront logging per distribution
- Lambda@Edge deployment packages
- Maintenance and vanity URL files

### Security & IAM
- Lambda@Edge roles include:
  - CloudWatch Logs write access
  - Read-only access to S3 for maintenance files
- S3 encryption, versioning, and lifecycle rules enabled
- AWS WAF Web ACLs attached per CloudFront distribution

### Monitoring & Logging
- CloudFront logs → S3
- Lambda@Edge logs → CloudWatch Logs
- ECS service logs → CloudWatch
- VPC endpoints for secure S3 access
