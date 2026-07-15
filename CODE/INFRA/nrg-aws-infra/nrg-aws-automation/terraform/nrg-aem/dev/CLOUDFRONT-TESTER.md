# CloudFront Edge Function Tester - Manual Console Testing

## 📋 Quick Start

### 1. Deploy Infrastructure
```bash
terraform init
terraform plan
terraform apply
```

### 2. Configure Lambda in AWS Console
1. Open AWS Lambda Console
2. Find function: `${prefix}-cloudfront-edge-tester-function`
3. Go to Configuration → Environment variables
4. Add: `CF_DOMAIN = your-distribution.cloudfront.net`
5. Save changes

### 3. Test Manually
```bash
# Get function name from output
FUNCTION_NAME=$(terraform output -raw cloudfront_tester_function_name)

# Manual test
aws lambda invoke \
  --function-name $FUNCTION_NAME \
  --payload '{}' \
  result.json && cat result.json | jq '.summary'

# View logs
LOG_GROUP=$(terraform output -raw cloudfront_tester_log_group)
aws logs tail $LOG_GROUP --follow
```

## 🏗️ Architecture Integration

The CloudFront Edge Tester is integrated into the existing `lambda_at_edge.tf` infrastructure:

- **Template File**: `nrg-digital-commons/lambdas/source/lae-cloudfront-edge-tester.js.tftpl`
- **Archive**: Created automatically in `nrg-digital-commons/lambdas/archive/`
- **Runtime**: Node.js 22.x
- **Type**: Regular Lambda (NOT Lambda@Edge)
- **Purpose**: Tests existing Lambda@Edge functions
- **Configuration**: Manual setup via AWS Lambda Console

## 🔧 Configuration in AWS Console

### Required Environment Variables
Set these in the Lambda function's environment variables:
- `CF_DOMAIN`: Your CloudFront distribution domain (e.g., `d1234567890.cloudfront.net`)

### Optional Environment Variables  
- `DEBUG`: Set to `true` for verbose logging (default: `true`)
- `TIMEOUT_MS`: HTTP request timeout in milliseconds (default: `15000`)

## 📊 Test Results

The Lambda function tests your existing Lambda@Edge functions:
- ✅ Viewer request handling (maintenance, redirects, robots.txt, favicon)
- ✅ Origin response processing (security headers)
- ✅ Static file delivery
- ✅ AEM-specific endpoints (/system/health)
- ✅ Performance metrics

## 🚨 Monitoring

- CloudWatch logs: `/aws/lambda/${function_name}`
- Manual triggering for testing
- Detailed pass/fail status for each test
- Integration with existing NRG monitoring

## 📞 Support

- Team: nrg-infrastructure  
- Slack: #nrg-infrastructure
- Uses existing IAM roles and tagging standards