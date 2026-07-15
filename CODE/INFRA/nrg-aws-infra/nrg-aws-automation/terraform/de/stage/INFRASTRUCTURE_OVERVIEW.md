# DE (Direct Energy) — Stage Environment Infrastructure Overview

> All account-specific names, domain names, brand identifiers, and credentials are masked. This document focuses on **architectural decisions** — why each service and configuration was chosen over available alternatives.

---

## Traffic Flow Summary

```
User Request
    │
    ▼
CloudFront Distribution (Shop / Shop2 / Signup / Signup2 / OAM / Account / Account2)
    │                    ← 7 separate distributions, each independently WAF-protected
    ├── Lambda@Edge (viewer-request)
    │       ├── Maintenance & Redirects (all paths)
    │       └── CF Post Handler (agent-login path only — reads POST body)
    │
    ├── Lambda@Edge (origin-request)
    │       └── Index Rewrite (SPA routing)
    │
    ├── Lambda@Edge (origin-response)
    │       └── Security Headers injection
    │
    ▼
S3 Origin(s) per CloudFront                ← static assets, ops config; no servers needed
    │
    ▼
API Gateway (OE / OAM — Regional)          ← managed REST entry point for backend APIs
    │
    ▼
(Handled by shared nrg-digital-brand-oe-oam-app module)
    │
    ├── Aurora Serverless v2 (RDS)  via RDS Proxy
    ├── Cognito User Pools (TX OAM / East Account)
    ├── SQS Queue (forgot-username workflow)
    └── SNS Topic (OAM ops alerts)
```

---

## 1. Shared Application Module Pattern

### What we did
Rather than writing every CloudFront, API Gateway, Cognito, SQS, SNS, and VPC endpoint resource inline, the stack delegates to an internal Terraform Registry module (`nrg-digital-brand-oe-oam-app`). This module encapsulates the standard pattern for all DE brand applications.

### Why this approach over alternatives

| Alternative | Why not chosen |
|---|---|
| Inline all resources in this repo | Duplicates hundreds of lines of Terraform across every brand (DE, DE Canada, etc.) — any standard change must be made in every repo independently |
| Copy-paste from another brand's stage | Creates drift the moment one brand makes a fix that others don't pick up. The shared module ensures all brands inherit the same baseline automatically |
| Separate Terraform state per sub-app | Each CloudFront, Cognito pool, API Gateway would need its own Terraform workspace. The module bundles them into one plan, keeping the full application stack in sync |

This pattern is also how Lambda@Edge functions are provisioned — through a separate `digital-lae-ops` Terraform Registry module, so LAE packaging, versioning, and role wiring is standardised across all brands.

---

## 2. CloudFront Distributions

### What we did
Seven CloudFront distributions are provisioned: **Shop**, **Shop2**, **Signup**, **Signup2**, **OAM**, **Account**, and **Account2**. Each has its own S3 origin(s), cache policy, Lambda@Edge associations, and custom error response. Signup and Signup2 additionally have a **secondary east S3 origin** for `/usn/*` path traffic.

### Why seven distributions (not one)

| Alternative | Why not chosen |
|---|---|
| Single distribution with path routing | One distribution cannot attach different WAF rules, certificates, or Lambda@Edge function versions per sub-app. A bad deploy to Shop would require coordinating OAM and Account at the same time |
| One distribution per brand (Shop + OAM only) | TX (shop/signup) and east (account) sub-brands have different regulatory and operational requirements. Signup has a dual-region S3 origin pattern that would be impossible to express cleanly in a shared distribution |
| CloudFront with API Gateway origins | DE's frontend is entirely static (S3 + SPA) — CloudFront → S3 is the correct and lowest-cost path for content delivery |

### Why Signup and Signup2 have a dual S3 origin
The `/usn/*` path (username recovery flow) serves assets from the **east** S3 bucket, while `/tx/*` and default traffic serve from the **primary** bucket. This is a geographic/regulatory split — east-specific flows must be isolated to their own asset set to allow independent deployments and content control without affecting the TX path.

### Why the `/agent-login` path uses `caching_disabled` policy instead of the standard cache policy
Agent login is a **POST-based authentication flow**. POST requests must never be cached — caching a login response would serve one agent's session data to a different agent. All other paths use the standard 30-minute TTL S3 cache policy.

### Why 30-minute TTL (not longer or no cache)
Stage receives frequent code deployments. A 30-minute TTL means the worst-case stale asset window is 30 minutes — acceptable for testing without requiring a manual cache invalidation after every build. Production TTLs can be tuned independently.

### Why cookies are forwarded in the cache key (unlike DE Canada)
The DE cache policy whitelists specific cookies (`de_business`, `de_state`, `language`, `loggedInUser`, `isLoggedIn`, `tdspCookie`, `swapEligible`, `isCustomer`) in the cache key. This is required because the Shop SPA personalises content based on login state and state/business flags — different cookie values must hit different cached responses. DE Canada did not have this requirement and forwarded no cookies.

### Why query strings are forwarded (`all`)
The Shop SPA uses query parameters for plan selection flows and deep-linking. Caching must vary by query string — otherwise `/enroll?plan=A` and `/enroll?plan=B` would serve the same cached page.

### Custom Error Response (404 → index.html)
Shop, Shop2, Signup, Signup2 return HTTP 200 with `index.html` on 404 — standard SPA pattern, the JavaScript router handles all paths. OAM, Account, Account2 return HTTP **404** with `index.html` — a deliberate difference. Account portals expose a distinct error page rather than silently re-rendering the SPA on unknown paths, which aids debugging and avoids masking broken deep links.

---

## 3. Lambda@Edge Functions

### What we did
Lambda@Edge functions are provisioned via the `digital-lae-ops` Terraform Registry module using `for_each` over a map of sub-app/path combinations. Each combination gets its own isolated Lambda version. One additional function (`lae-cf-post-handler`) is provisioned directly (not via module) because it requires POST body access and a brand-specific redirect URL injected at build time.

### Why the `digital-lae-ops` module pattern over individual resources

| Alternative | Why not chosen |
|---|---|
| `aws_lambda_function` resources per sub-app (as in DE Canada) | DE has 7 distributions × 3 standard functions = 21+ Lambda resources. Writing each individually creates a maintenance burden. The module standardises packaging, handler naming, role wiring, and versioning |
| Shared Lambda ARN across all distributions | Each distribution needs its own Lambda version so that a config change for Shop does not redeploy to Signup. The `for_each` pattern guarantees isolation |

### Why `lae-cf-post-handler` is provisioned directly (not via module)
This function is unique: it intercepts **POST requests** on the `/agent-login` path and redirects to the plan-selection URL with transaction context. The redirect URL (`/tx/plan-selection`) is brand-specific and injected at Terraform build time via `templatefile`. The `digital-lae-ops` module handles stateless functions with no brand-specific templating — this function's template dependency requires direct resource management.

Two variants are created — one for Shop (TX redirect domain) and one for Shop2 — because they redirect to different external domains.

### Why `include_body = true` for the post handler only
Lambda@Edge can access the HTTP request body only if `include_body = true` is set. The post handler must read the form submission data to construct the redirect. All other functions only inspect headers and paths — setting `include_body` unnecessarily would increase memory consumption and Lambda billing.

### Why event types are split the way they are

| Event | Function | Reason |
|---|---|---|
| viewer-request | Maintenance & Redirects / Post Handler | Must run before cache check — maintenance mode must block cached responses from being served |
| origin-request | Index Rewrite | Path must be rewritten before CloudFront forwards to S3, after cache key is computed |
| origin-response | Security Headers | Headers are injected on the origin response — cached responses then carry the headers automatically on subsequent cache hits |

---

## 4. S3 Buckets

### What we did
Each CloudFront distribution has a dedicated S3 static assets bucket. Signup and Signup2 additionally have a separate **east** S3 bucket as a second origin for the `/usn/*` path. All buckets use OAC (Origin Access Control) with sigv4 signing. Bucket policies restrict access to the specific CloudFront distribution ARN (not just any CloudFront).

### Why per-distribution buckets (not shared)

| Alternative | Why not chosen |
|---|---|
| One bucket for all apps | A single deployment pipeline error affecting one app's assets could overwrite another app's content. Per-bucket isolation means Shop's CI/CD pipeline has no write access to Signup's bucket |
| S3 with public access | No custom domain HTTPS, no OAC protection — every asset URL is publicly guessable without going through CloudFront |

### Why the bucket policy uses `aws:sourcearn` condition (not just CloudFront service principal)
Using only `"Service": "cloudfront.amazonaws.com"` as the principal would allow **any** CloudFront distribution in any AWS account to read the bucket. The `aws:sourcearn` condition pins the policy to the specific distribution ARN — only that distribution can read these assets.

### Why east-specific buckets for Signup `/usn/*`
Username recovery (`/usn/*`) is an east-region user flow that requires separate assets from the TX (`/tx/*`) flow. Keeping them in separate buckets allows:
- Independent CI/CD pipelines per region
- Different CloudFront behaviours pointing to different origins
- No cross-contamination if one region's build fails

---

## 5. API Gateway (Regional)

### What we did
Two Regional REST API Gateways are created via the shared module: one for OE (online enrollment) and one for OAM (online account management). Both are Regional endpoints with ACM certificates and Route 53 aliases.

### Why Regional (not Edge-Optimised)
An edge-optimised API Gateway routes through AWS's own internal CloudFront infrastructure. DE already has its own CloudFront distributions with attached WAF ACLs. Using edge-optimised would introduce a second uncontrolled CloudFront layer between the user and the API — WAF rules would not apply correctly, and traffic would traverse two CDN hops unnecessarily.

### Why two API Gateways (OE and OAM) instead of one
OE (enrollment) and OAM (account management) have different:
- Auth requirements — OAM requires Cognito JWT authorisation; OE may have different auth flows
- WAF rules — transaction flows and account management flows have different rate limiting needs
- Versioning cadence — one can be updated independently of the other

Separating them avoids a shared blast radius — an OAM API misconfiguration does not affect enrollment flows.

---

## 6. Aurora Serverless v2 + RDS Proxy

### What we did
An **Aurora Serverless v2** cluster is provisioned instead of a fixed-instance Aurora cluster. RDS Proxy sits in front with **four separate authentication entries** (app user, refresh user, read-only user, perf monitor user). Enhanced Monitoring is enabled with a dedicated IAM role. Performance Insights is enabled. Engine version changes are lifecycle-ignored on instances.

### Why Aurora Serverless v2 over alternatives

| Alternative | Why not chosen |
|---|---|
| Standard Aurora with fixed instances | Fixed instances must be right-sized in advance. Stage traffic is bursty and unpredictable — Serverless v2 scales ACU (Aurora Capacity Units) up and down automatically, paying only for actual compute used |
| Aurora Serverless v1 | v1 has cold-start latency (scales from zero, takes seconds to warm up), no support for RDS Proxy with all auth types, and limited instance-level features. v2 scales smoothly with no cold-start |
| RDS MySQL on EC2 | Full operational burden: patching, HA, backups — all manual |
| DynamoDB | Enrollment, account, and billing data is relational with foreign key constraints. DynamoDB cannot express relational integrity |

### Why four proxy auth entries (not one)
The RDS Proxy has separate auth blocks for:
1. **App user** — standard read/write for application services
2. **Refresh user** (`de_db_refresh_rwd`) — used by data refresh scripts, separate credential scope
3. **Read-only user** (`devqa_readonly`) — development and QA teams query the DB without write risk
4. **Perf monitor user** — performance monitoring tools authenticate with their own credential

Using a single credential for all would violate least-privilege — if the app credential is rotated or leaked, it would also invalidate the monitoring and read-only access. Separate credentials can be rotated independently.

### Why `MYSQL_NATIVE_PASSWORD` auth type on the proxy
Aurora MySQL with Serverless v2 requires `MYSQL_NATIVE_PASSWORD` for RDS Proxy compatibility when not using IAM auth. IAM auth is not used here because the application uses Secrets Manager credential rotation, which works more reliably with native password auth in this configuration.

### Why Enhanced Monitoring and Performance Insights are enabled
- **Enhanced Monitoring**: Publishes OS-level metrics (CPU steal, memory, I/O) at 1-second granularity to CloudWatch. Standard RDS metrics are only at 1-minute granularity and do not surface OS-level bottlenecks
- **Performance Insights**: Captures per-query, per-wait-event performance data. When a slow query degrades the application, Performance Insights pinpoints the exact SQL statement — without it, diagnosis requires connecting directly and running EXPLAIN

### Why `engine_version` is in the `lifecycle { ignore_changes }` block on instances
Aurora Serverless v2 cluster-level engine version changes automatically propagate to instances. If Terraform tracks `engine_version` on instances, it detects drift after an AWS-managed minor version update and tries to recreate instances — causing unnecessary downtime. Ignoring engine_version on instances lets the cluster manage upgrades while Terraform manages instance count and class.

### Why `availability_zones` and `master_username/password` are also ignored on the cluster
AWS sometimes reorders availability zone assignments in the API response — Terraform detects this as a diff and attempts a cluster replace (destructive). Ignoring it prevents false-positive replacement plans. Master credentials are seeded once at cluster creation and then rotated outside Terraform — tracking them would cause Terraform to overwrite rotated credentials.

---

## 7. Secrets Manager

### What we did
Four separate secrets are provisioned in Secrets Manager:
1. **Admin secret** — RDS master credentials (used only at cluster creation)
2. **App DB secret** — application read/write credentials (used by RDS Proxy)
3. **Refresh RWD secret** — data refresh script credentials
4. **DevQA read secret** — read-only credentials for dev/QA queries

A 10-day recovery window is set on all secrets.

### Why separate secrets per credential type

| Alternative | Why not chosen |
|---|---|
| One secret with all credentials | Rotating one credential would require updating a shared secret — any service reading the secret must handle the transition. Separate secrets allow independent rotation with no cross-service impact |
| SSM Parameter Store (SecureString) | SSM Parameter Store has lower size limits and weaker secret rotation integration. Secrets Manager supports automatic rotation with Lambda and native RDS credential rotation, which SSM does not |
| Hardcoded in Terraform locals | Credentials in Terraform state are stored in plaintext in the Terraform Cloud backend. Secrets Manager encrypts at rest with KMS and provides auditable access logs |

### Why a 10-day recovery window (not 0 / immediate delete)
AWS Secrets Manager requires a minimum 7-day recovery window if set. 10 days gives enough time to detect and roll back an accidental `terraform destroy` before the secret is permanently deleted and all credentials are lost.

---

## 8. Cognito User Pools

### What we did
Two Cognito User Pools are provisioned via the shared module: one for **TX OAM** (Texas online account management) and one for **East Account** (east region account portal). Both use SES in DEVELOPER mode as the email sender. Lambda triggers are conditionally attached for pre-auth, post-auth, custom message, and post-confirmation events. Custom attributes extend the standard user schema.

### Why two separate pools (TX OAM vs East Account)

| Alternative | Why not chosen |
|---|---|
| Single pool for all DE users | TX OAM and East Account customers are in different regulatory jurisdictions with different email messaging requirements and potentially different auth trigger logic. A single pool cannot be independently tuned |
| Third-party IdP (Auth0, Okta) | External vendor dependency, higher cost, and no native API Gateway JWT authoriser integration |
| Custom JWT auth server | Full engineering burden to build, maintain, rotate keys, and secure token issuance. Cognito provides all of this managed |

### Why Lambda triggers are conditionally enabled (`is_cognito_trigger_enabled ? ... : null`)
During initial deployment or in lower environments, triggers may not yet be deployed or may cause issues. The conditional allows the infrastructure to be provisioned without a functional Lambda being required — triggers can be enabled once the Lambda is ready, without a separate Terraform configuration block.

### Custom attributes (`person_bp`, `reset_password`, `aliasEmail`, `wasMigrated`)
These store business-domain identity fields that are not in the Cognito standard schema:
- `person_bp` — SAP Business Partner ID, used to correlate Cognito identity with the billing system
- `reset_password` — flag used during forced password reset flows
- `aliasEmail` — stores an alternate email used for account lookup
- `wasMigrated` — tracks whether the user was migrated from a legacy identity system (important during cutover periods)

Storing these in Cognito rather than a separate database avoids a second lookup on every authentication — the claims are available directly in the JWT token.

---

## 9. SES (Simple Email Service)

### What we did
Two SES email identities are provisioned — one for TX OAM Cognito emails and one for East Account Cognito emails.

### Why SES and not Cognito's default email

| Alternative | Why not chosen |
|---|---|
| Cognito built-in email | Hard limit of 50 emails per day — insufficient for any active enrollment or account portal |
| Third-party email (SendGrid) | External dependency; Cognito natively integrates with SES in DEVELOPER mode with no extra code |
| Single SES identity for both pools | TX OAM and East Account must have distinct FROM addresses — using a shared identity would make emails from both pools appear from the same address, breaking email branding and reply routing |

---

## 10. SNS Topic (OAM Ops Alerts)

### What we did
A single SNS topic is provisioned for OAM operational alerts.

### Why SNS over alternatives

| Alternative | Why not chosen |
|---|---|
| CloudWatch Alarm → email directly | Direct email alarms are not fan-out capable — only one endpoint per alarm. SNS allows multiple subscribers (email, Lambda, PagerDuty webhook, SQS) from a single publish |
| EventBridge | Appropriate for cross-account or complex event routing. For a simple ops alert fan-out within the same account, SNS is lighter weight |

---

## 11. SQS Queue (Forgot Username)

### What we did
A single SQS queue is provisioned for the forgot-username workflow with a 300-second visibility timeout.

### Why async queue for forgot-username (not synchronous)
The forgot-username flow sends an email — email delivery can be slow (SES call, retry logic). Doing this synchronously in the API request would:
- Hold the HTTP connection open until email delivery completes
- Fail the entire request if SES is temporarily unavailable

With SQS, the API writes the request to the queue and returns immediately. A background worker (Lambda or ECS) processes the email send asynchronously. If SES is temporarily down, the message is retried without the user seeing an error.

### Why 300-second visibility timeout
Email processing involves an SES API call and potentially retry logic. 300 seconds (5 minutes) gives the worker enough time to complete the send before the message becomes visible again to other workers, preventing double-sends.

---

## 12. IAM Roles

### What we did
Separate roles are provisioned for:
1. **RDS Execution Role** — trusted by `rds.amazonaws.com`, grants Secrets Manager read access scoped to DE-specific secret paths
2. **RDS Enhanced Monitoring Role** — trusted by `monitoring.rds.amazonaws.com`, uses AWS managed policy `AmazonRDSEnhancedMonitoringRole`
3. **Lambda@Edge Execution Role** — trusted by both `lambda.amazonaws.com` and `edgelambda.amazonaws.com`, used by all Lambda@Edge functions

### Why a dedicated RDS Execution Role (separate from Lambda execution)
The RDS Proxy must assume an IAM role to read Secrets Manager credentials. If this role were shared with Lambda, a compromised Lambda function could escalate to RDS credential access. A dedicated role scoped only to `rds.amazonaws.com` trust ensures the database credential path is isolated from the application execution path.

### Why the Enhanced Monitoring role uses the AWS managed policy (not inline)
`AmazonRDSEnhancedMonitoringRole` is a well-known, AWS-maintained managed policy that grants exactly the CloudWatch permissions needed for RDS Enhanced Monitoring. Writing an equivalent inline policy would need to be updated whenever AWS modifies the monitoring API surface — the managed policy tracks these changes automatically.

### Why `edgelambda.amazonaws.com` is required in the Lambda@Edge trust
Lambda@Edge functions are invoked by CloudFront edge nodes, which run under the `edgelambda.amazonaws.com` service principal. Without this trust, CloudFront cannot assume the role at the edge, and the function association will fail at deployment time.

---

## 13. VPC Endpoints

### What we did
Two types of VPC endpoints are configured via the shared module:
- **Gateway endpoint**: S3
- **Interface endpoints**: SSM, Secrets Manager, SNS, CloudWatch Logs

### Why Gateway endpoint for S3 (not Interface)
S3 Gateway endpoints are free and route S3 traffic through the AWS backbone without leaving the VPC. Interface endpoints for S3 exist but are charged per hour and per GB. For high-volume S3 access (Lambda@Edge config reads, static asset management), a Gateway endpoint is the cost-correct choice.

### Why Interface endpoints for SSM, Secrets Manager, SNS, Logs

| Without VPC Endpoint | With VPC Endpoint |
|---|---|
| Lambda/ECS calls SSM/Secrets Manager via public internet | Traffic stays entirely within AWS network |
| Requires NAT Gateway (hourly + per-GB charge) for private subnet egress | No NAT Gateway needed for these service calls |
| Increased latency for secret reads | Lower latency, consistent performance |
| Public egress surface for credential retrieval | No public internet exposure for sensitive credential lookups |

---

## 14. Networking & Security Groups

### What we did
A dedicated security group for the RDS cluster allows MySQL (port 3306) inbound from two sources: the VPC CIDR block (for ECS/Lambda traffic within the VPC) and the corporate NRG network CIDR (`10.0.0.0/8` — for developer and operations access).

### Why the DB security group allows both VPC CIDR and corporate CIDR

| Rule | Reason |
|---|---|
| VPC CIDR → port 3306 | Application services (ECS Fargate tasks, Lambda functions) running in private subnets need to reach the RDS Proxy on the database port |
| Corporate CIDR → port 3306 | DBAs and developers need direct database access from corporate laptops via VPN for schema changes, debugging, and data validation. Restricting to VPC CIDR only would prevent this |

### Why CIDR-based rules here (unlike DE Canada's SG-to-SG rules)
DE's database tier is accessed both by application services and by human operators over VPN. SG-to-SG rules work for service-to-service traffic but cannot express "allow traffic from humans on VPN" — VPN traffic enters through the corporate CIDR. A CIDR-based rule is required for the operator access path.

---

## Service Dependency Summary

```
Route 53
  └──► CloudFront (Shop / Shop2 / Signup / Signup2 / OAM / Account / Account2)
            ├── WAF ACL per distribution (IP allowlist)
            ├── ACM Certificate per distribution
            ├── Lambda@Edge (via digital-lae-ops module, for_each per sub-app/path)
            │       ├── Maintenance/Redirects — ops config from S3
            │       ├── Index Rewrite — SPA routing fix
            │       ├── Security Headers — compliance headers
            │       └── CF Post Handler — agent-login POST redirect (Shop / Shop2 only)
            └── S3 Origins
                    ├── Primary app bucket per distribution (OAC, sigv4)
                    └── East bucket (Signup / Signup2 /usn/* path only)

Route 53
  └──► API Gateway (OE / OAM — Regional)
            ├── WAF ACL (Regional)
            ├── ACM Certificate
            └──► (Application backend — shared module)
                      ├──► Aurora Serverless v2 via RDS Proxy
                      │         ├── 4 auth entries (app / refresh / readonly / perf)
                      │         └── Enhanced Monitoring + Performance Insights
                      ├──► Cognito User Pools
                      │         ├── TX OAM pool (SES sender, Lambda triggers)
                      │         └── East Account pool (SES sender, Lambda triggers)
                      ├──► SQS (forgot-username async email dispatch)
                      └──► SNS (OAM ops alerts fan-out)

IAM Roles (least-privilege)
  ├── RDS Execution Role (trusted by rds.amazonaws.com — Secrets Manager read only)
  ├── RDS Enhanced Monitoring Role (trusted by monitoring.rds.amazonaws.com)
  └── Lambda@Edge Execution Role (trusted by lambda + edgelambda)

Networking
  └── VPC (from shared infrastructure remote state)
        ├── DB Security Group (port 3306: VPC CIDR + corporate CIDR)
        ├── VPC Gateway Endpoint — S3 (free, no NAT needed for S3 access)
        └── VPC Interface Endpoints — SSM, Secrets Manager, SNS, CloudWatch Logs
                (keep credential and config lookups off public internet)
```
