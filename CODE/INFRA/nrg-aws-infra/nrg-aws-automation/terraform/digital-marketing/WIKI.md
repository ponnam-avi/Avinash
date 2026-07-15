# NRG Digital Marketing — AWS Infrastructure

[[_TOC_]]

---

## Architecture Diagram

![NRG Digital-Home : Digital Marketing Sites](/.attachments/digital-marketing-architecture.png)

---

## AWS Services

- CloudFront
- WAFv2
- Application Load Balancer (ALB)
- ECS Fargate
- Lambda@Edge
- Aurora MySQL Serverless v2 (RDS)
- RDS Proxy
- S3
- Secrets Manager
- SSM Parameter Store
- ACM (Certificate Manager)
- SES (Simple Email Service)
- VPC Endpoints
- CloudWatch
- IAM

---

## Environments

We have two environments, each in its own AWS account:

| Environment | AWS Account | TFC Workspace |
|---|---|---|
| **Stage** | `863429051581` | `nrg-digital-marketing-stage` |
| **Prod** | `298483610099` | `nrg-digital-marketing-prod` |

Both environments share the same infrastructure structure (CloudFront → ALB → ECS → RDS). Stage uses `stg-` prefixed domain aliases.

---

## Migration Summary

Quick overview of all applications and where they stand in the migration to the new AWS account.

| Application | ECS Onboarded | DB Migration (Stage) | DB Migration (Prod) | DNS Flip | Live in New Account |
|---|---|---|---|---|---|
| **Wheelock** | ❌ Not started | ❌ | ❌ | ❌ | ❌ |
| **TCG (Tracking Codes)** | ✅ | ✅ Completed | ❌ Pending | N/A (new domain) | ⏳ Stage only |
| **CMP** | ✅ | ✅ Completed | ❌ Pending | ⏳ Required | ❌ |
| **CEP (Reliant CEP)** | ✅ | ✅ Completed & validated | ✅ Copied — cutover pending | ❌ Not done | ⏳ Stage only |
| **Backend CEP** | ✅ | N/A | N/A | ✅ Completed | ✅ |
| **Backend CMP** | ✅ | N/A | N/A | ✅ Completed | ✅ |

---

## CloudFront Distributions

### Wheelock

**Prod:** `wheelock.nrg.com`  
**Stage:** `stg-wheelock.nrg.com`

> ⚠️ **Not yet migrated.** Wheelock has not been onboarded to ECS. Migration is pending.

### Marketing Microsites

**Prod:**
`leads.nrg.com` · `trackingcodes.myreliant.com` · `static.myreliant.com` · `billcredit.myreliant.com` · `google.myreliant.com` · `cmp.myreliant.com` · `google.greenmountainenergy.com` · `reliantcep.com` · `scholarship.myreliantenergy.com` · `reliantrealtorreferral.com` · `backend.reliantcep.com` · `backend-cmp.myreliant.com`

**Stage:**
`stg-leads.nrg.com` · `stg2-trackingcodes.myreliant.com` · `stg-static.myreliant.com` · `stg-billcredit.myreliant.com` · `stg-google.myreliant.com` · `stg-cmp.myreliant.com` · `stg-google.greenmountainenergy.com` · `stg-www.reliantcep.com` · `stg-scholarship.myreliantenergy.com` · `stg-www.reliantrealtorreferral.com` · `stg-backend.reliantcep.com` · `stg-backend-cmp.myreliant.com`

---

## ECS Onboarded Applications — Migration Status

These are the applications currently onboarded to ECS Fargate with their migration progress.

---

### CEP (Reliant CEP)

Customer Enrollment Portal — handles Reliant customer sign-up and energy plan enrollment.

| Item | Stage | Prod |
|---|---|---|
| ECS onboarded | ✅ | ✅ |
| DB migration | ✅ Completed & validated | ✅ Copied — cutover pending |
| DNS flip | ✅ Completed | ❌ Not completed |
| Cutover | ✅ Completed | ❌ Pending |

> Stage migration is fully completed and validated. In production, the database has been copied to the new account for verification purposes; however, the traffic cutover and DNS flip to the new AWS account remain pending.

---

### TCG (Tracking Codes)

Marketing tracking code management — captures and routes campaign/attribution data for Reliant digital marketing.

| Item | Stage | Prod |
|---|---|---|
| ECS onboarded | ✅ | ✅ |
| DB migration | ✅ Completed | ❌ Pending |
| DNS flip | N/A | N/A |

> TCG was launched on a new domain, eliminating any dependency on a DNS flip from the legacy account. Stage database migration is complete. Production database migration is currently in progress and pending completion.

---

### CMP

Comparison/Choice portal — allows customers to compare Reliant energy plans and make selections.

| Item | Stage | Prod |
|---|---|---|
| ECS onboarded | ✅ | ✅ |
| DB migration | ✅ Completed | ❌ Pending |
| DNS flip | ⏳ Required | ⏳ Required |

> Stage database migration is complete. Production database migration has not yet commenced. A DNS flip is required in both environments to redirect traffic from the legacy account to the new AWS account upon cutover.

---

### Backend CEP

API backend powering the CEP frontend — handles business logic and data layer for customer enrollment.

| Item | Stage | Prod |
|---|---|---|
| ECS onboarded | ✅ | ✅ |
| DNS flip | ✅ Completed | ✅ Completed |

---

### Backend CMP

API backend powering the CMP frontend — serves plan data and handles customer selections.

| Item | Stage | Prod |
|---|---|---|
| ECS onboarded | ✅ | ✅ |
| DNS flip | ✅ Completed | ✅ Completed |
