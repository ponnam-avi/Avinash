# NRG Digital Marketing — Stage Infrastructure

**Account:** `863429051581` (nrg-digital-marketing-stage)
**Region:** `us-east-1`
**Managed by:** Terraform Cloud (`infrastructure-nrg-digital-marketing-stage` workspace)

---

## Request Flow Overview

```
User Browser
    │
    ▼
WAF (CloudFront-scoped) ── blocks bad IPs / bots / SQLi / geo
    │
    ▼
CloudFront Distribution
  ├── Marketing Microsites  (stg-leads.nrg.com, stg-cmp.myreliant.com, etc.)
  └── Wheelock              (stg-wheelock.nrg.com)
    │
    ├──[viewer-request]──► Lambda@Edge: Maintenance & Redirects
    │                         reads maintenance.conf / redirects.conf from S3 Ops Bucket
    │                         → returns 503 if site in maintenance, else redirects apply
    │
    ├──[/robots.txt]──────► Lambda@Edge: Search Engine Robots
    │                         serves robots.txt from S3 Ops Bucket
    │
    ├──[/favicon.ico]─────► Lambda@Edge: Serve Favicon
    │                         serves favicon.ico from S3 Ops Bucket
    │
    │    (passes through to origin)
    ▼
Application Load Balancer (ALB) — external, HTTPS-only
    │
    ├──[origin-response]──► Lambda@Edge: Add Security Headers
    │                         reads http_headers.conf from S3 Ops Bucket
    │                         → injects HSTS, CSP, X-Frame, etc. into response
    │
    ▼
WAF (Regional-scoped) ── second layer for ALB
    │
    ▼
ECS Fargate Cluster ── runs containerised application services
    │
    ├── Reads secrets / config from Secrets Manager (via VPC Endpoint)
    ├── Reads SSM Parameter Store (via VPC Endpoint)
    ├── Pulls container images from ECR (via VPC Endpoint)
    └── Reads static assets from S3 (via VPC Endpoint)
    │
    ▼
RDS Proxy ── connection pooling, credential management
    │
    ▼
Aurora MySQL v2 Serverless Cluster
  ├── CEP database
  ├── TCG database
  └── CMP database
```

---

## 1. SSL / TLS Certificates (AWS ACM)

Two external certificates are imported into ACM and attached to CloudFront and the ALB HTTPS listener.

| Certificate | Domain | Used on |
|---|---|---|
| `stg_leads_nrg_com_cert` | `stg-leads.nrg.com` (CN) + all marketing microsites SANs | Marketing Microsites CloudFront + ALB HTTPS Listener (primary) |
| `stg_wheelock_nrg_com_cert` | `stg-wheelock.nrg.com` | Wheelock CloudFront + ALB HTTPS Listener (additional via listener certificate) |

> Certificates are stored as secrets in the **nrg-shared-network** AWS account and pulled into this account via Secrets Manager at apply time. `create_before_destroy` is enabled to avoid downtime during cert rotation.

---

## 2. WAF — Web Application Firewall

Two WAF ACLs are deployed: one for CloudFront (global) and one for regional resources (ALB).

### 2a. CloudFront WAF ACL — `digital-cloudfront-waf-acl`

- **Scope:** CLOUDFRONT (global, deployed in us-east-1)
- **Mode:** `BLOCK` — actively blocks matched requests (not just monitoring)
- **ACL Type:** `private` (stage environment restricts to internal IPs only; prod would be `public`)
- **Attached to:** Both CloudFront distributions

**Rules applied:**
| Rule | Purpose |
|---|---|
| NRG IP Allow List | Allows known NRG internal IP addresses |
| Blacklisted IP Block | Blocks explicitly blacklisted IPs |
| Geo Location | Blocks requests from non-permitted countries |
| Verified Bots Allow | Allows known good bots (Google, Bing, etc.) |
| Rate Limiting | Throttles high-volume request sources |
| AWS Common Rule Set | Protects against OWASP Top 10 common web attacks |
| AWS SQLi Rule Set | Protects against SQL injection attacks |
| AWS Bot Control Rule Set | Advanced bot detection and management |
| PHP Rule | Blocks PHP-specific attack patterns |

### 2b. Regional WAF ACL — `digital-regional-waf-acl`

- **Scope:** REGIONAL (us-east-1)
- **Mode:** `BLOCK`
- **Attached to:** Application Load Balancer
- Applies the same NRG base rule groups as the CloudFront WAF, providing a second layer of defence at the ALB level.

**WAF Logging:** Both ACLs write logs to dedicated CloudWatch Log Groups. CloudWatch Log Insights queries are pre-configured for WAF log analysis and debugging.

---

## 3. CloudFront Distributions

Two separate CloudFront distributions handle different site families. Both share the same ALB as origin.

### 3a. Marketing Microsites CloudFront

- **Aliases (domains served):**
  - `stg-leads.nrg.com`
  - `stg2-trackingcodes.myreliant.com`
  - `stg-static.myreliant.com`
  - `stg-billcredit.myreliant.com`
  - `stg-google.myreliant.com`
  - `stg-cmp.myreliant.com`
  - `stg-google.greenmountainenergy.com`
  - `stg-www.reliantcep.com`
  - `stg-scholarship.myreliantenergy.com`
  - `stg-www.reliantrealtorreferral.com`
  - `stg-backend.reliantcep.com`
  - `stg-backend-cmp.myreliant.com`
- **SSL Certificate:** `stg-leads.nrg.com` cert (SNI, TLSv1.2_2021 minimum)
- **HTTP Version:** HTTP/2
- **IPv6:** Disabled
- **Price Class:** `PriceClass_100` — North America and Europe edge locations only (cost optimisation)
- **Origin:** ALB (`digital_marketing_alb`) over HTTPS-only, TLSv1.2
- **Default Cache Behaviour:**
  - All HTTP methods allowed (GET, HEAD, OPTIONS, PUT, PATCH, POST, DELETE) — needed for form submissions and API calls
  - Cached methods: GET, HEAD, OPTIONS
  - Viewer protocol: redirect HTTP → HTTPS
  - Compression: enabled
  - Custom cache policy applied
- **Special Path Behaviours:**
  - `/robots.txt` → served by Lambda@Edge (search engine robots function)
  - `/favicon.ico` → served by Lambda@Edge (favicon function)
- **Error Handling:** 404 errors are served as 200 with `/index.html` (SPA single-page app behaviour)
- **Logging:** Access logs stored in `digital_logs_s3` bucket under prefix `cloudfront-marketing_microsites`
- **WAF:** `digital-cloudfront-waf-acl` applied

### 3b. Wheelock CloudFront

- **Aliases (domains served):**
  - `stg-wheelock.nrg.com`
- **SSL Certificate:** `stg-wheelock.nrg.com` cert (SNI, TLSv1.2_2021 minimum)
- **HTTP Version:** HTTP/2
- **Price Class:** `PriceClass_100`
- **Origin:** Same ALB as Marketing Microsites over HTTPS-only, TLSv1.2
- **Default Cache Behaviour:**
  - GET, HEAD, OPTIONS only — Wheelock is a read-only site, no form submissions
  - Custom cache policy applied (separate from marketing microsites)
- **Special Path Behaviours:** Same as Marketing Microsites (`/robots.txt`, `/favicon.ico`)
- **Error Handling:** Same SPA 404 → 200 `/index.html` pattern
- **Logging:** Access logs stored in `digital_logs_s3` bucket under prefix `cloudfront-wheelock`
- **WAF:** `digital-cloudfront-waf-acl` applied

> **Note on Internal ALB:** An external ALB is used here (not internal) because both CloudFront distributions connect to it from the CloudFront edge network — which is outside the VPC. CloudFront cannot reach an internal (private) ALB directly without a VPC Origin configuration. The ALB Security Group restricts inbound traffic to **CloudFront IP prefix list only**, so even though it is external, no traffic reaches it except from CloudFront.

---

## 4. Lambda@Edge Functions

All Lambda@Edge functions are deployed to `us-east-1` and executed at CloudFront edge locations globally. They are deployed using a shared private Terraform module (`app.terraform.io/nrg-digital/digital-lae-ops/aws`). Each function set is created for both `marketing` and `wheelock` distributions.

**Execution Role:** `svc-nrg-marketing-lambda-at-edge-execution-role-stage`
- Trusted by: `lambda.amazonaws.com` and `edgelambda.amazonaws.com`
- Permissions: CloudWatch Logs write access (for edge logs)

### 4a. Maintenance & Redirects (`viewer-request`)

- **Trigger:** Every incoming request (viewer-request), before CloudFront checks its cache
- **What it does:**
  - Reads `maintenance.conf` from the S3 Ops Bucket — if the site is flagged as in maintenance, returns a 503 page (`maintenance.html`) to the user immediately
  - Reads `redirects.conf` — if the request URL matches a redirect rule, returns the redirect response without hitting the origin
  - Reads `vanities.conf` — handles vanity URL rewrites
- **Configuration TTL:** 5000ms (config is cached at edge for 5 seconds)
- **Config source:** S3 Ops Assets Bucket

### 4b. Add Security Headers (`origin-response`)

- **Trigger:** After the ALB returns a response, before CloudFront sends it to the user
- **What it does:** Injects HTTP security headers (HSTS, Content-Security-Policy, X-Frame-Options, X-Content-Type-Options, etc.) defined in `http_headers.conf` stored in the S3 Ops Bucket
- **Why at origin-response:** Headers are added to every response regardless of cache hit/miss

### 4c. Search Engine Robots (`viewer-request` on `/robots.txt`)

- **Trigger:** Only for `/robots.txt` path requests
- **What it does:** Serves the `robots.txt` file directly from the S3 Ops Bucket, controlling how search engines index the site
- **Stage behaviour:** Typically set to `Disallow: /` on stage to prevent search engines from indexing the test environment

### 4d. Serve Favicon (`viewer-request` on `/favicon.ico`)

- **Trigger:** Only for `/favicon.ico` path requests
- **What it does:** Serves the `favicon.ico` file directly from the S3 Ops Bucket, avoiding an unnecessary round-trip to the ALB/ECS

---

## 5. Application Load Balancer (ALB)

- **Name:** `awu1-alb-stage-nrg-digi-mkt`
- **Type:** Application Load Balancer (Layer 7 / HTTP)
- **Scheme:** External (internet-facing)
- **Subnets:** 4 ALB subnets from the shared infrastructure remote state (one per AZ, across 4 availability zones)
- **Security Group:** `digital_marketing_applb_sg` — allows HTTPS (443) inbound **only from CloudFront IP prefix list** — no direct public access possible
- **Deletion Protection:** Enabled — prevents accidental deletion via Terraform or console

### Listeners

| Listener | Port | Protocol | Action |
|---|---|---|---|
| HTTP Listener | 80 | HTTP | Redirect all traffic to HTTPS 443 (HTTP 301) |
| HTTPS Listener | 443 | HTTPS | Default: return 403 Forbidden (no catch-all route) |

**SSL Policy on HTTPS Listener:** `ELBSecurityPolicy-FS-1-2-Res-2020-10` — forward secrecy, TLS 1.2 only, restricted cipher suites.

**Primary Certificate:** `stg-leads.nrg.com` cert
**Additional Certificate:** `stg-wheelock.nrg.com` cert attached via `aws_lb_listener_certificate` — allows the ALB to terminate TLS for both domain families on the same listener.

### Listener Rules (Forward to Target Groups)

Traffic is routed by **host header** — each domain maps to its own ECS target group. Priority is defined per target group configuration. Unmatched requests fall through to the default 403 action, ensuring no unintended traffic is served.

---

## 6. Security Groups

| Security Group | Protects | Inbound Rules | Outbound |
|---|---|---|---|
| `digital_marketing_applb_sg` | ALB | HTTPS (443) from CloudFront prefix list only | All traffic allowed |
| `digital_marketing_ecs_tasks_sg` | ECS Fargate Tasks | Port per service, from ALB SG only | All traffic allowed |
| `digital_marketing_db_sg` | RDS Aurora + RDS Proxy | MySQL (3306) from VPC CIDR + NRG network (10.0.0.0/8) | All traffic allowed |
| `digital_marketing_vpce_sg` | VPC Endpoints | HTTPS (443) from NRG network CIDR | All traffic allowed |

> The chain is strictly enforced: CloudFront → ALB SG → ECS SG → DB SG. Each layer only accepts traffic from the layer directly above it.

---

## 7. ECS Fargate Cluster

- **Cluster Name:** `nrg-nrg-marketing-stage-ecs-cluster`
- **Container Insights:** Enabled — full CloudWatch metrics for CPU, memory, network per task
- **Capacity Provider:** FARGATE (serverless containers, no EC2 instances to manage)
- **Launch Type:** AWS Fargate — NRG does not manage any underlying EC2 infrastructure
- **Default Strategy:** Defined by `ecs_cluster_capacity_providers` local with base and weight settings

**ECS Task Execution Role:** `nrg-nrg-marketing-ecs-task-execution-role-stage`
- Trusted by: `ecs-tasks.amazonaws.com`
- Permissions:
  - `AmazonECSTaskExecutionRolePolicy` (managed) — pull images from ECR, write logs to CloudWatch
  - Secrets Manager read — fetch application secrets at container startup
  - SSM Parameter Store read — fetch config parameters
  - S3 read — access static assets bucket

---

## 8. S3 Buckets

| Bucket (module) | Purpose | Access |
|---|---|---|
| `digital_marketing_static_assets_s3` | Static web assets (HTML, CSS, JS, images) served to end users | Via VPC Endpoint from ECS; also accessible by CloudFront distributions |
| `digital_ops_assets_s3` | Operational config files: `maintenance.conf`, `redirects.conf`, `vanities.conf`, `robots.txt`, `favicon.ico`, `http_headers.conf` | Read by Lambda@Edge execution role |
| `digital_logs_s3` | CloudFront access logs for both distributions | Written by CloudFront |
| `sam_artifacts_s3` | Serverless (SAM) deployment artefacts for Lambda functions | Used by deployment pipelines |

**Static Assets Bucket Policy:** Dual-access policy —
- From within VPC: accessible only via the S3 VPC Endpoint (Gateway type)
- From CloudFront: accessible only if the request originates from the Marketing Microsites or Wheelock CloudFront distribution ARNs

---

## 9. RDS Aurora MySQL v2 Serverless

### Aurora Cluster — `aurora-cluster-nrg-stage`

- **Engine:** Aurora MySQL (compatible with MySQL 8.x)
- **Engine Mode:** Serverless v2 (scales automatically based on load)
- **Database Name:** `nrg_digital_marketing_stage_digital_marketing_db`
- **Availability Zones:** 4 AZs (using dedicated DB subnets from shared infrastructure)
- **Storage:** Encrypted at rest
- **Backup Retention:** Defined by `rds_digital_marketing_cluster.backup_retention_period`
- **Preferred Backup Window:** Off-peak hours, defined in locals
- **CloudWatch Logs:** Cluster-level logs exported to CloudWatch
- **Scaling (Serverless v2):**
  - Min capacity: defined in locals (cost saving during low traffic)
  - Max capacity: defined in locals (handles peak load)
- **Credentials:** Master username/password stored in Secrets Manager (`secrets/kv/digital-marketing/admin`)

### Aurora Instances — `aurora-cluster-stage-db0`, `aurora-cluster-stage-db1`, ...

- **Instance Count:** Defined in `rds_digital_marketing_cluster.instance_count`
- **Instance Class:** Defined in locals (e.g., `db.serverless`)
- **CA Certificate:** Defined in locals — ensures encrypted connections
- **Parameter Groups:** Separate cluster-level and instance-level parameter groups applied

### RDS Proxy — `rds-proxy-nrg-stage`

The RDS Proxy sits between ECS Fargate tasks and the Aurora cluster. It is critical for serverless/containerised workloads.

- **Why RDS Proxy?** ECS Fargate tasks scale up/down rapidly. Each new task opens a new database connection. Without a proxy, the Aurora cluster would be overwhelmed with connection churn. The proxy maintains a persistent connection pool to Aurora and multiplexes thousands of application connections.
- **Engine Family:** MySQL
- **TLS Required:** Yes — all connections to the proxy must use TLS
- **Debug Logging:** Configurable (off in normal operation)
- **Idle Client Timeout:** Defined in locals
- **IAM Auth:** Disabled — authentication is done via Secrets Manager credentials
- **Connection Pool:** Max connections percent, max idle connections, and borrow timeout defined in locals
- **Execution Role:** `svc-nrg-rds-execution-role-stage` — allows RDS Proxy to read credentials from Secrets Manager

**Authentication Entries (per application):**

| App | Auth Scheme | Secret Path |
|---|---|---|
| CEP | Secrets Manager | `secrets/kv/digital-marketing/db/rds-cep-db-user-tf` |
| TCG | Secrets Manager | `secrets/kv/digital-marketing/db/rds-tcg-db-user-tf` |
| CMP | Secrets Manager | `secrets/kv/digital-marketing/db/rds-cmp-db-user-tf` |

---

## 10. Secrets Manager

All sensitive values are stored in AWS Secrets Manager, never hardcoded in Terraform or environment variables.

| Secret Path | Purpose |
|---|---|
| `secrets/kv/digital-marketing/app/{app-name}` | Per-application credentials (CEP, TCG, CMP) — app-level secrets |
| `secrets/kv/digital-marketing/admin` | Master RDS admin username and password |
| `secrets/kv/digital-marketing/db/rds-cep-db-user-tf` | CEP MySQL user credentials for RDS Proxy |
| `secrets/kv/digital-marketing/db/rds-tcg-db-user-tf` | TCG MySQL user credentials for RDS Proxy |
| `secrets/kv/digital-marketing/db/rds-cmp-db-user-tf` | CMP MySQL user credentials for RDS Proxy |
| `secrets/kv/admin/smtp-creds` | SMTP IAM access key and SES password for email sending |
| SSL cert secrets (in shared-network account) | `stg-wheelock.nrg.com` and `stg-leads.nrg.com` cert body, chain, and private key |

- **Recovery Window:** 10 days for app/DB secrets, 30 days for SMTP credentials
- **Rotation:** Initial values set by Terraform as placeholder strings; actual credentials are managed via AWS Console or rotation jobs

---

## 11. VPC Endpoints

VPC Endpoints allow ECS Fargate tasks to communicate with AWS services without traversing the public internet, improving security and reducing data transfer costs.

| Endpoint | Type | AWS Service | Purpose |
|---|---|---|---|
| `digital_marketing_s3` | Gateway | S3 | ECS tasks read static assets; Lambda reads ops config |
| `digital_marketing_ssm` | Interface | SSM Parameter Store | ECS tasks fetch runtime configuration parameters |
| `digital_marketing_secrets_mgr` | Interface | Secrets Manager | ECS tasks fetch application secrets at startup |
| `digital_marketing_ecr_api` | Interface | ECR API | ECS pulls container image metadata |
| `digital_marketing_ecr_dkr` | Interface | ECR Docker | ECS pulls actual container image layers |

- **Gateway type (S3):** Free, routes via route table, no security group required
- **Interface type (all others):** Creates an ENI in each subnet, protected by the `digital_marketing_vpce_sg` (allows HTTPS 443 from NRG network CIDR)
- **Private DNS:** Enabled on all Interface endpoints — AWS SDK calls resolve to private IPs automatically, no code changes needed

---

## 12. IAM Roles

| Role | Trusted By | Purpose | Key Permissions |
|---|---|---|---|
| `svc-nrg-nrg-marketing-lambda-execution-role-stage` | Lambda, EdgeLambda | General Lambda execution | CloudWatch Logs, Secrets Manager, Parameter Store, Lambda invoke |
| `svc-nrg-marketing-lambda-at-edge-execution-role-stage` | Lambda, EdgeLambda | Lambda@Edge execution at CloudFront edge | CloudWatch Logs only (edge functions are minimal) |
| `nrg-nrg-marketing-ecs-task-execution-role-stage` | ECS Tasks | Pull images, start containers, fetch secrets | ECS Task Execution Policy, Secrets Manager, SSM, S3 static assets |
| `svc-nrg-rds-execution-role-stage` | RDS | RDS Proxy secret retrieval | Secrets Manager read |

All roles are created via the internal `cloudops-crossaccount-role` Terraform module with least-privilege inline policies.

---

## 13. SES / SMTP Email

- **Service:** AWS Simple Email Service (SES)
- **IAM User:** `svc-nrg-nrg-marketing-stage-nrg-digital-marketing-stage-smtp-user`
- **Policy:** Allows `ses:SendRawEmail` — application services can send transactional emails via SMTP
- **Credentials:** IAM access key + SES SMTP password stored in Secrets Manager at `secrets/kv/admin/smtp-creds`
- **Use case:** Applications (CEP, TCG, CMP) send emails (confirmations, notifications) via SMTP using the stored credentials

---

## 14. CloudWatch Data Protection

- **Module:** `digital-cw-log-data-protection`
- **Purpose:** Applies a data protection policy across all CloudWatch Log Groups in the account to automatically detect and mask sensitive data patterns (e.g., PII, credit card numbers, SSNs) in logs
- **Scope:** Account-level policy — covers all log groups automatically

---

## 15. Networking (from Shared Infrastructure)

This workspace does **not** create its own VPC or subnets. All networking resources are managed by the `infrastructure-nrg-digital-marketing-stage` Terraform workspace and consumed here via remote state.

| Resource | Source | Used for |
|---|---|---|
| VPC ID | Remote state | All security groups, VPC endpoints |
| ALB Subnets (4 AZs) | Remote state | ALB deployment |
| DB Subnets (4 AZs) | Remote state | RDS cluster and proxy |
| VPC Endpoint Subnets | Remote state | Interface VPC endpoints |
| VPC CIDR Block | Remote state | DB security group inbound rule |
| Default Route Table ID | Remote state | S3 Gateway VPC endpoint |

**NRG Network CIDR:** `10.0.0.0/8` — covers all NRG internal networks allowed to reach the DB and VPCE security groups.

**WAF IP Lists:** Pulled from `infrastructure-nrg-shared-network-core` workspace — centrally managed NRG allowed IP list and blacklisted IP list shared across all NRG digital properties.

---

## Remote State Dependencies

| Workspace | Data consumed |
|---|---|
| `infrastructure-nrg-digital-marketing-stage` | VPC, subnets, route tables |
| `infrastructure-nrg-shared-network-stage` | Shared network resources |
| `infrastructure-nrg-shared-network-core` | WAF IP allow/block lists |
| `nrg-shared-ssl-certs` | SSL certificate bodies stored as secrets |

---

*Document generated from Terraform stage configuration — May 2026*
