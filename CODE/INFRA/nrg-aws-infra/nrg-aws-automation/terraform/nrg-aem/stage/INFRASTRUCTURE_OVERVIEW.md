# NRG AEM — Stage Infrastructure Overview

> All account IDs, domain names, resource names, secret paths, and brand identifiers are masked throughout.
> This workspace manages the Adobe Experience Manager (AEM) platform serving multiple brand sites across a single shared EC2 tier.

---

## Traffic Flow

```
User Browser
    │
    ▼
CloudFront WAF (shared, global scope)
    │
    ▼
CloudFront Distribution (one per brand+site-type combination — 10 total)
    │
    ├── Lambda@Edge [viewer-request]: Maintenance & Redirects (per brand)
    ├── Lambda@Edge [viewer-request on /robots.txt]: Search Engine Robots (per brand)
    ├── Lambda@Edge [viewer-request on /favicon.ico]: Serve Favicon (per brand)
    └── Lambda@Edge [origin-response]: Add Security Headers (per brand)
    │
    ▼
External ALB (www-dispatcher-lb — shared by 9 distributions)
OR
External ALB (csi-author-lb — dedicated to CSI author distribution)
    │
    └── Default listener action: 403 Forbidden
    └── Listener rule: forward IF request contains secret custom header
    │
    ▼
WWW Dispatcher EC2 (AutoScaling Group, Apache + AEM Dispatcher module)
OR
CSI Author Dispatcher EC2 (separate ASG, same dispatcher stack)
    │
    ▼
WWW Publisher EC2 (AEM publish instance — serves rendered content)
OR
Author Publisher EC2 (AEM author instance — CMS editorial tool)
    │
    ▼
AEM Content Repository (JCR — Java Content Repository on local disk, backed up to AWS Backup)
```

---

## 1. AEM Tier Architecture (EC2-Based, Not Containers)

### What we did
The AEM platform runs on EC2 instances in four dedicated tiers:
1. **Author Publisher** — the CMS authoring tool (content editors log in here)
2. **Author Dispatcher** — Apache proxy in front of the Author Publisher, accessed via an **internal** ALB
3. **WWW Publisher** — the AEM publish instance serving rendered site content to the web
4. **WWW Dispatcher** — Apache proxy in front of the WWW Publisher, accessed via an **external** ALB

### Why EC2 (not ECS Fargate or Kubernetes)
AEM is a Java application that maintains a persistent JCR (Java Content Repository) on local disk. It is:
- **Stateful** — the content repository is on disk; it cannot be containerised without external NFS or a JCR cluster
- **Long-initialisation** — AEM takes several minutes to start, making container task replacement patterns inappropriate
- **Tightly coupled to OS config** — AEM relies on specific OS-level tuning (open file limits, JVM heap, LDAP/SSSD, custom sudoers) that are most naturally managed via EC2 user-data/cloud-init

ECS Fargate and Kubernetes assume short-lived stateless containers. AEM's design predates and contradicts those assumptions.

### Why the Dispatcher layer (Apache proxy) exists in front of AEM
The Dispatcher is Adobe's proprietary Apache module that:
- Caches AEM-rendered HTML pages on the dispatcher's local disk — reducing load on the publisher
- Handles invalidation signals from AEM authoring: when a page is published, AEM tells the Dispatcher to delete the cached version
- Enforces URL-level access rules (blocking admin paths, filtering request headers before they reach AEM)

Without the Dispatcher, every HTTP request would reach AEM directly — AEM's renderer is not designed for high-concurrency direct exposure.

### Why Author and WWW tiers are separate (not one AEM instance)
AEM has two operating modes:
- **Author mode** — full write access; content editors create, edit, and preview pages. Cannot be exposed to the public internet.
- **Publish mode** — read-only rendering; serves rendered content to public users. Has no edit UI.

Running both in a single instance would expose the editorial UI to public users, require a single instance to handle both editorial and serving loads, and prevent independent scaling of each tier.

### Why the Author Dispatcher uses an **internal** ALB (not external)
Content editors access the Author via internal corporate network or VPN. The Author Publisher must never be internet-accessible — it contains all unpublished drafts, editor credentials (LDAP-authenticated), and the full content tree with access controls. An internal ALB restricts access to the VPC network (reachable only from corporate IPs/VPN), with a Security Group allowing inbound traffic only from `[masked-corporate-cidr]`.

---

## 2. Two External ALBs: WWW vs CSI Author

### What we did
The platform has **two external ALBs**:
1. `www-dispatcher-lb` — serves all nine public-facing CloudFront distributions (brand sites)
2. `csi-author-lb` — serves the CSI Author distribution exclusively

Both use the same DMZ security group (inbound 0.0.0.0/0 on ports 80/443) and the same secret-header authentication mechanism.

### Why CSI Author gets its own dedicated external ALB

| Alternative | Why not chosen |
|---|---|
| Route CSI Author through the same www-dispatcher-lb | CSI Author points to the **Author** dispatcher tier (editorial tool), which runs on different EC2 instances from the WWW Publisher tier. Sharing an ALB would require routing to two different target groups from the same listener — possible with host-header rules, but creates a coupling where a certificate change or listener rule error on the editorial tool could affect all nine public brand sites |
| Use the internal author-dispatcher-lb for CSI | The internal ALB is CIDR-restricted to corporate network only. The CSI distribution (reached via CloudFront) originates from CloudFront edge IPs, not from corporate CIDRs. Forcing CloudFront to reach an internal ALB would require CloudFront VPC Origins — a newer feature not in use when this stack was built |

Giving CSI its own external ALB isolates the editorial tool's listener and certificate management from the public brand sites entirely.

---

## 3. Secret Header Authentication on Both ALBs

### What we did
The HTTPS listener default action on both ALBs returns **HTTP 403 Forbidden**. Traffic is only forwarded to the target group when the request contains a specific custom header with a secret value. CloudFront injects this header in its origin config (`custom_header` block). The header name and value are read from a Secrets Manager secret at apply time.

### Why this pattern (not Security Group locked to CloudFront prefix list)

| Alternative | Why not chosen |
|---|---|
| SG restricted to CloudFront managed prefix list | CloudFront prefix list locks the ALB to CloudFront IPs — but any CloudFront distribution in any AWS account (belonging to anyone) could then send requests to the ALB. The prefix list prevents non-CloudFront traffic, not traffic from other customers' CloudFront distributions |
| Header check alone (no IP restriction) | Header check in the listener rule ensures that only CloudFront (which knows the secret) can get a forward response. If the header value were leaked, anyone could call the ALB directly. However, the DMZ SG also allows only 0.0.0.0/0 on 80/443 — in this architecture, the secret header is the primary origin-auth mechanism |

The secret custom header means: a scanner probing the ALB IP directly — without knowing the header value — gets a 403 with no content. This also prevents direct-IP bypassing of CloudFront WAF (the same protection goal as the Digital Marketing dual-WAF pattern, achieved differently because AEM's external ALB is not locked to the CF prefix list by SG alone).

---

## 4. CloudFront Distributions — Groups and Differences

Ten distributions are provisioned. Rather than document each one independently, they are grouped by cache profile. Distributions within the same group share the same caching config; only groups with meaningful differences are compared.

### Distribution Inventory

| Distribution | Brand | TTL | Cookie forwarding | Query string | Auth header forwarded | Origin ALB |
|---|---|---|---|---|---|---|
| [brand]-www | NRG | 300s | None | All (pass-through) | No | www-lb |
| [brand]-business | DE Canada | 300s | None | All (pass-through) | No | www-lb |
| [brand]-www | Reliant | 1800s | Whitelist (6 session/lang cookies) | No | No | www-lb |
| [brand]-www | DE | 300s | Whitelist (5 state/business cookies) | Specific keys only | No | www-lb |
| [brand]-www | DE Canada | 1800s | None | Specific keys only | No | www-lb |
| [brand]-assets | NRG | 3600s | None | No | No | www-lb |
| [brand]-content | Reliant | 1800s | Whitelist (same 6 as Reliant www) | No | **Yes** | www-lb |
| [brand]-content | DE | 300s | **All** | No | **Yes** | www-lb |
| [brand]-content | DE Canada | 1800s | None | No | **Yes** | www-lb |
| [brand]-csi-author | NRG | **0s** | **All** | **All** | **Yes** | csi-lb |

---

### Group 1: NRG www and DE Canada Business — Same Cache Profile

These two distributions are cache-profile identical: 300s TTL, no cookie forwarding, all query strings pass through, no Authorization header. No separate documentation per brand is needed for the cache reasoning.

**The only difference:** NRG www returns `/en/page-not-found` on 404; DE Canada Business returns `/en/error`. This reflects a content-tree difference — the DE Canada Business brand does not have a standard `page-not-found` page at the expected path; `/en/error` is the equivalent page in the DE Canada Business content hierarchy.

**Why 300s TTL (not 1800s like Reliant):**
Both NRG and DE Canada Business sites carry more frequently updated promotional content (energy offers, pricing) and are more sensitive to serving stale content. 300s (5 minutes) ensures content editors see their AEM publishing changes reflected quickly. Reliant's 1800s TTL is appropriate because Reliant's content is stable marketing material (company info, static educational content) that changes infrequently.

**Why no cookie forwarding (unlike DE www or Reliant www):**
Neither NRG www nor DE Canada Business renders personalised per-user content at the server side — there are no "logged in / logged out" states that produce different HTML on these sites. Forwarding cookies to AEM would fragment the CloudFront cache (each unique cookie combination becomes a separate cache entry), removing the caching benefit entirely. No cookies = maximum cache efficiency for these static-content sites.

---

### Group 2: Reliant www vs Reliant content — One Key Difference

Reliant www and Reliant content share: same origin ALB, same 1800s TTL, same six whitelisted cookies, no query string forwarding, same per-brand Lambda@Edge functions.

**The single difference: Reliant content forwards the `Authorization` header; Reliant www does not.**

Why the `Authorization` header on content but not www:
- The `[brand]-www` domain is the **public-facing site** — anonymous users, no auth required
- The `[brand]-content` domain is used for **authoring preview and content fragment delivery** — editors and integrating systems authenticate with HTTP Basic or Bearer tokens to access unpublished content previews or protected content APIs

Forwarding `Authorization` to AEM on the content distribution allows AEM to enforce access control on the server side. If `Authorization` were forwarded on the www distribution too, every unique auth token would create a separate CloudFront cache entry — effectively disabling caching for logged-in users who happen to set an Authorization header.

**Why the same cookie whitelist on both (not a subset)?**
The same Reliant session management cookies (`langCodeCookie`, `DL_DEST`, `DL_SRC`, `ReliantLoginState_shared`, `lastSectionVisited_shared`, `tdspCookie_shared`) are active on both subdomains. AEM uses these cookies to serve language-specific and navigation-state-aware content on both the public www and the content preview domain. A narrower whitelist on one versus the other would cause inconsistent rendered output when editors preview pages in their expected user state.

---

### Group 3: DE www vs DE content — Multiple Differences

DE www and DE content use the same 300s TTL and per-brand Lambda functions. Everything else differs:

| Behaviour | DE www | DE content | Reason for difference |
|---|---|---|---|
| Cookie forwarding | Whitelist (5 cookies) | **All cookies** | See below |
| Query string forwarding | `msid`, `sid` only cached | **None** | See below |
| Authorization header | No | **Yes** | Content preview requires auth (same rationale as Reliant) |

**Why DE www uses a specific cookie whitelist (not `all`):**
DE's AEM templates personalise plan recommendations and checkout flows based on: market state (`de_state`), commercial vs residential (`de_business`), UI language (`language`), whether the user is an existing customer (`isCustomer`), and a session tracking token (`sid-pn`). These five cookies change what AEM renders. Using `all` would include transient cookies (analytics, ad platform) that do not affect AEM rendering — fragmenting the cache for no benefit. The whitelist is the minimum set that AEM actually reads to render different content.

**Why DE content uses `cookies_forward = "all"` (not a whitelist):**
The content domain hosts AEM's content fragment API and preview endpoints. These are accessed by downstream systems and editors with varied session contexts that are not predictable at infrastructure-definition time. Whitelisting specific cookies here would break content API calls from systems that set cookies the whitelist doesn't include. Since the content domain is not a high-traffic CDN path (editors and integrations, not millions of end users), the cache-fragmentation cost of `all` is acceptable.

**Why DE www caches only `msid` and `sid` query parameters (not all, not none):**
- `msid` (marketing session ID) and `sid` (session ID) are injected by external ad-tracking systems into landing page URLs
- These IDs affect AEM's analytics attribution rendering (personalised landing content for tracked campaigns)
- All other query parameters (UTM tags, A/B test flags) are passed through to AEM without creating separate cache entries
- `query_string_cache_keys` = [`msid`, `sid`] means: different campaign landing URLs are cached separately, but ad-pixel noise query params don't explode the cache key space

**Why DE content forwards no query string at all:**
Content fragment and preview API requests are not cache-worthy — they return auth-gated, session-specific content. Caching these responses would be incorrect. Setting `query_string = false` + `cookies_forward = "all"` on the content distribution effectively makes it a pass-through — CloudFront is acting as a TLS/WAF terminator, not a cache, for this distribution.

---

### Group 4: DE Canada www vs DE Canada content — Query String Is the Key Split

DE Canada www and DE Canada content share the same 1800s TTL, no cookie forwarding, and same Lambda functions. The differences:

| Behaviour | DE Canada www | DE Canada content | Reason |
|---|---|---|---|
| Query string | `p`, `txtPromocode` only | **None** | See below |
| Authorization header | No | **Yes** | Content preview auth (same pattern across all brands) |

**Why DE Canada www caches specific query keys `p` and `txtPromocode` (not `msid`/`sid` like DE Texas):**
DE Canada uses different campaign tracking infrastructure from DE Texas. The `p` parameter is a plan-specific page key used in DE Canada's AEM plan-comparison pages — different `p` values produce different rendered plan content. `txtPromocode` is a promotional code that changes which offer AEM renders on the landing page. Both parameters must produce separate cache entries. DE Texas uses `msid`/`sid` for the same architectural reason but with campaign-system-specific parameter names.

**Why DE Canada www has no cookie forwarding (unlike Reliant www and DE www):**
DE Canada's AEM rendering for the www domain is not session-state-dependent. Language and regional context for DE Canada is derived from URL path structure (e.g. `/en-ca/`, `/fr-ca/`) rather than cookies. This means CloudFront can cache pages without needing to vary by cookie value, giving DE Canada better cache hit rates than Reliant or DE Texas.

---

### Group 5: NRG Assets — Longest TTL, No Variation

NRG Assets serves static media assets: images, PDFs, documents, downloadable content referenced by AEM pages across all brands. TTL is 3600s (1 hour), no cookies, no query strings.

**Why 3600s TTL (not 300s or 1800s):**
Assets are binary files (images, PDFs) referenced by content ID — they do not change in place. When an asset changes, AEM creates a new asset version at a new path. The old URL becomes obsolete; it is never updated in-place. A 1-hour TTL means asset CloudFront cache entries last as long as reasonable without the risk of serving stale binary content, since asset URLs are immutable-by-convention.

**Why no cookie or query string forwarding:**
Assets are not personalised. An image URL returns the same bytes for every user, regardless of session state. Forwarding cookies or query strings would fragment the cache key for no reason.

---

### Group 6: CSI Author — No Caching, Full Pass-Through, Separate ALB

CSI Author is the AEM authoring interface for the content team. It is structurally different from every other distribution.

**Why TTL = 0 (no caching):**
The AEM Author interface is a stateful, interactive CMS tool — not a content delivery endpoint. Every request is a unique user interaction: creating a page, editing a component, uploading an asset, triggering a workflow. Caching any of these responses would serve stale or wrong state to editors (e.g., serving a cached version of a component editor after another user has modified it). TTL=0 means CloudFront is acting purely as a TLS terminator and WAF enforcer — it does not cache any response.

**Why `cookies_forward = "all"` and all query strings:**
The AEM Author UI is session-heavy — every AJAX call from the CMS editor includes session cookies and URL parameters that identify the current edit context, CSRF tokens, and resource paths. Any filtering at CloudFront would break CMS functionality. `all` on both dimensions ensures CloudFront passes requests to the Author Dispatcher unchanged.

**Why `Authorization` header is forwarded:**
AEM Author requires HTTP Basic or OAuth token authentication for all requests — no anonymous access. Forwarding `Authorization` is mandatory; stripping it would cause AEM to reject every request.

**Why a separate ALB (already covered in Section 2):**
The CSI Author CloudFront distribution routes to the **Author Dispatcher/Publisher** tier, not the WWW Publisher tier. A separate ALB is required because the two tiers have different EC2 target groups, different SSL certificates (CMS cert vs www certs), and independent scaling. Sharing an ALB between editorial and public delivery would couple their availability and certificate management.

---

## 5. Single Shared ALB for Nine Public Distributions

### What we did
Nine CloudFront distributions (all www, content, and assets) share a single external `www-dispatcher-lb`. Each distribution has its own certificate, but all certificates are attached to the single ALB's HTTPS listener as additional `aws_lb_listener_certificate` resources. There are no host-header-based routing rules — all traffic matching the secret header is forwarded to the single WWW dispatcher target group.

### Why one ALB for nine distributions (not one ALB per brand)

| Alternative | Why not chosen |
|---|---|
| One ALB per brand (4 ALBs) | 4 × ALB hourly cost for no availability benefit. AEM's dispatcher module handles host-based routing internally — Apache's `httpd.conf` is already configured with brand-specific virtual host blocks |
| One ALB per site type (www ALB + content ALB) | No architectural benefit — www and content traffic go to the same AEM dispatcher tier |
| ALB with host-header listener rules | AEM's Apache dispatcher configuration already performs host-based routing at the application level. Duplicating this routing at the ALB would add management overhead for no gain |

#### Why multiple certificates on one ALB HTTPS listener
An ALB HTTPS listener can hold one primary certificate and up to 25 additional certificates via `aws_lb_listener_certificate`. Each CloudFront distribution uses SNI to connect to the ALB with the correct domain — the ALB presents the matching certificate from its listener. This is how all nine brand certs are served from one listener without separate ports or ALBs.

#### Why host-header routing is left to AEM, not the ALB
AEM's Apache Dispatcher is configured with virtual host blocks (one per brand domain) that map incoming `Host` header values to brand-specific content paths. All CloudFront distributions forward the `Host` header to the origin — the ALB passes this through unchanged. AEM then routes internally. This is the correct separation: ALB handles TLS and availability; AEM Dispatcher handles brand routing.

---

## 6. Lambda@Edge — Per-Brand, Not Shared

### What we did
Lambda@Edge functions are provisioned as individual `aws_lambda_function` resources, one set per brand (Reliant, DE Texas, DE Canada, NRG www, NRG Assets, CSI, DE Canada Business). Each set has four functions: maintenance+redirects, security headers, robots.txt handler, favicon handler. All function code is generated from shared template files in `nrg-digital-commons/lambdas/source/` — only the S3 ops bucket path (per brand) differs at render time.

### Why per-brand functions (not one shared function)
Each brand's Lambda reads its operational config (maintenance toggle, redirect rules, robots.txt, HTTP headers) from a brand-specific S3 prefix. The brand's ops config S3 path is injected into the function code via `templatefile()` at Terraform apply time — it is baked into the function's source code as a constant. A single shared function would need to determine the brand from the CloudFront `Host` header at runtime, adding a runtime lookup and branching logic that increases function complexity and latency. The per-brand approach is simpler to debug: when Reliant's maintenance mode misbehaves, only Reliant's Lambda is in scope.

### Why ops config lives in S3 (not Lambda environment variables)
Operations teams (not Terraform developers) manage maintenance windows, redirect rules, and security header values. S3 allows these files to be updated without a Lambda deployment or Terraform apply. Lambda reads the config on each invocation with a 5-second TTL — a config change takes effect within seconds across all edge nodes without any deployment step.

### Why `origin-response` for security headers (not `viewer-response`)
Injecting headers at `origin-response` stores them in the CloudFront cache alongside the page response. On subsequent cache hits, the headers are returned from cache without invoking the Lambda — Lambda is charged per invocation. At `viewer-response`, the Lambda would run on every request including cache hits, multiplying invocation count by the cache hit ratio unnecessarily.

---

## 7. TLS Certificates — External CA, Not ACM-Issued

### What we did
All CloudFront and ALB certificates are externally issued (third-party CA). Certificate bodies, chains, and private keys are stored as Secrets Manager secrets in the shared-network account, read at apply time, and imported into ACM via `aws_acm_certificate` (not via ACM's DNS/email validation flow). All certificates have `create_before_destroy = true`.

### Why external CA (not ACM-native)
AEM brand domains (`[masked-brand-domains]`) are managed by the network/DNS team using an external CA that provides EV or OV certificates required by NRG's security policy. ACM's native DNS-validated certificates are DV (domain-validated) — they do not carry the organisation identity assurance in the certificate's subject field. Compliance policy mandates OV or EV certificates for customer-facing HTTPS.

### Why cert secrets are in the shared-network account (not this account)
All AEM brand certificates are renewed by the network team on a coordinated schedule. Storing certs centrally in one account means one renewal operation updates the Secrets Manager secret — all workspaces that consume the cert get the new value on the next Terraform apply, without the network team needing access to each brand's AWS account.

### Why `create_before_destroy` on all certs
ACM does not allow destroying a certificate that is currently attached to an ALB listener or CloudFront distribution. Without `create_before_destroy`, Terraform plans a cert destroy-then-create sequence — the destroy fails because the cert is still in use. `create_before_destroy` creates the new cert first, Terraform then replaces the attachment, and destroys the old cert only after the ALB listener no longer references it.

---

## 8. AD / LDAP Integration via SSSD

### What we did
Every EC2 instance (dispatchers, publishers, ADO agent) configures SSSD (System Security Services Daemon) via cloud-init on first boot. SSSD connects to Active Directory via LDAP using a service account credential from Secrets Manager. AD group membership controls which AD groups can SSH into each tier and which groups get `sudo` access.

### Why SSSD (not AWS SSO / IAM Identity Center for Linux login)
SSSD integrates Linux PAM/NSS with AD — the same AD groups used for corporate identity across Windows systems control Linux server access. This gives the AD team a single group management point: adding a developer to an AD group grants them access to all AEM instances without any Terraform change. IAM Identity Center can do this for newer systems but integrating it with PAM on legacy-style EC2 instances requires additional tooling (AWS SSO for EC2) not standardised in this platform.

### Why SSSD config merges global and instance-specific AD group lists
Each EC2 instance has a `sssd_global_config` (groups common to all instances) and an instance-level `sssd_config` (groups specific to that tier). The Terraform `templatefile` call performs a `distinct + compact + concat` merge at apply time. This allows the author tier to allow author-specific AD groups without the network team needing to update a global list, while ensuring base access groups (monitoring, break-glass access) are present everywhere.

---

## 9. KMS — Cross-Workspace Key Grant

### What we did
EC2 instances use a Customer Managed Key (CMK) to encrypt their EBS volumes. The CMK is defined in the `nrg-aem-dev` workspace (because AMIs are built and encrypted in that workspace). The `nrg-aem-stage` workspace creates a **KMS Grant** that allows the AutoScaling service role to use the dev workspace's CMK to launch new instances.

### Why a KMS Grant (not a KMS Key Policy update)
The AutoScaling service role (`AWSServiceRoleForAutoScaling`) is an AWS-managed service-linked role — it exists in the destination account (stage), not in the key's account. Key policies cannot directly reference cross-account principals that are not IAM users or roles with a known ARN at policy-write time. A KMS Grant allows a specific grantee principal (the AutoScaling SLR) to use specific key operations (`Decrypt`, `GenerateDataKeyWithoutPlaintext`, etc.) without modifying the key policy.

A second KMS Grant covers a shared tooling workspace CMK (for Image Builder-produced AMIs), using the same pattern.

---

## 10. AWS Backup — Three Independent Plans

### What we did
Three AWS Backup plans with separate schedules and a shared KMS-encrypted vault:
- **Author plan** — nightly EBS snapshot of Author Publisher instances
- **WWW plan** — nightly EBS snapshot of WWW Dispatcher and Publisher instances
- **S3 plan** — continuous point-in-time backup of the ops config S3 bucket

### Why three plans (not one)

| Plan | Why separate |
|---|---|
| Author vs WWW | Author (CMS) data changes hourly as editors work. WWW publisher data changes only when content is published from Author — much less frequent. Separate plans allow different retention periods and recovery point objectives to be applied to each without coupling |
| S3 continuous vs nightly | The S3 ops bucket contains maintenance config, redirect rules, and vanity URL files that change during operations team incidents. Continuous backup (PITR) allows rolling back a bad redirect file to any point in the last `n` days — critical during a live incident. Nightly backup would not have granular enough recovery points for operational config |

### Why the backup vault uses the dev workspace CMK
AEM's EBS volumes are encrypted with the dev workspace CMK (see Section 9). AWS Backup must encrypt backup copies with the same or a compatible key. Using a different KMS key would require AWS Backup to decrypt-then-re-encrypt every snapshot — requiring both keys to be accessible simultaneously during backup. Using the same key removes this requirement.

---

## 11. Networking

### What we did
Two separate subnet tiers for AEM:
- **DMZ subnets** — external ALBs (www-dispatcher-lb and csi-author-lb), with a route table pointing to the Internet Gateway
- **App subnets** — all EC2 instances (dispatchers, publishers) and the internal author-dispatcher ALB

### Why DMZ vs App subnet split (not one subnet tier)
The DMZ route table has a direct route to the Internet Gateway — required for external ALBs to receive inbound traffic from CloudFront. EC2 application instances must not be in internet-routable subnets — placing them in DMZ subnets would mean a misconfigured Security Group could expose AEM ports directly to the internet. The App subnet has no Internet Gateway route — even if an AEM EC2's Security Group were accidentally opened to 0.0.0.0/0, there is no network path from the internet to that subnet.

### Security Group chain

```
Internet
  └──► DMZ ALB SG (inbound 0.0.0.0/0 on 443) ← external ALBs
           └──► App SG (inbound from nrg_network_cidr) ← EC2 dispatchers + publishers
                    └──► App ALB SG (inbound from nrg_network_cidr) ← internal author ALB
```

The DMZ SG allows inbound from `0.0.0.0/0` on 80/443 — necessary because CloudFront edge nodes originate from a large and variable IP space. The App SG restricts inbound to `[masked-corporate-cidr]` — EC2 instances only accept connections from within the corporate network range (which includes the ALBs, since the ALBs are internal to the VPC for internal traffic from ALB to target group).

### Why the ADO build agent (utility server) ASG uses the App SG (not DMZ)
The ADO build agent deploys AEM packages — it needs to reach the Author Publisher on port 4502. It does not need to be internet-reachable. The App SG with the `agent_pools_cidr` dynamic ingress block allows Azure DevOps hosted agents to reach the build server over a peered/VPN connection, without exposing it publicly.

---

## 12. ADO Build Agent (Utility Server)

### What we did
An AutoScaling Group runs a single EC2 utility server that registers itself as an Azure DevOps (ADO) self-hosted build agent. It is used to build and deploy AEM content packages (AEM `.zip` packages) to the Author Publisher.

### Why a self-hosted ADO agent (not Azure-hosted agents)
AEM package deployment requires:
1. Network access to the AEM Author on port 4502 — only reachable from the corporate network/VPN, not from Azure's hosted agent pool IPs
2. Maven and Java installed for building AEM package projects
3. Access to the AEM license secret in Secrets Manager (requires an IAM role — Azure-hosted agents have no AWS IAM identity)

Azure-hosted agents are ephemeral Microsoft-managed VMs with no AWS IAM role and no network path to the VPC. A self-hosted agent in the VPC satisfies all three requirements.

### Why the utility server uses a CloudWatch Events rule for its ASG lifecycle
When the utility server is terminated by ASG scale-in (e.g., during an update), a CloudWatch Events rule fires a Lambda function that logs the termination event with the current Route 53 DNS name. This is used by deployment scripts that need to discover the current agent's internal DNS name — rather than hardcoding instance IDs, scripts query Route 53 to find the active utility server.

---

## 13. Secrets Management

### What we did
Four categories of secrets:
1. **AEM license key** — stored in Secrets Manager in this workspace, managed manually via AWS Console after initial provisioning
2. **AD LDAP service account** — consumed from the `nrg-shared-wintel` workspace via remote state output (cross-account reference)
3. **AD Root CA certificate** — consumed from `nrg-shared-ssl-certs` workspace (required for SSSD LDAP TLS verification)
4. **Brand SSL certificates** (body, chain, private key per cert) — consumed from `nrg-shared-ssl-certs` workspace

### Why AEM license is managed manually after initial apply
The AEM license key is issued by Adobe and tied to the server hostname. It changes on contract renewal. Storing the live key in Terraform state would expose it to anyone with Terraform Cloud workspace access, and automated rotation is not possible (Adobe does not provide an API for programmatic license renewal). The Terraform resource creates the secret with a placeholder value; the real value is set manually in the AWS Console once per renewal cycle.

### Why all SSL cert secrets live in the shared-network account
See Section 7. The network team owns certificate lifecycle. Cross-account secret consumption (via remote state output → Secrets Manager ARN → `aws_secretsmanager_secret_version` data source) is the established pattern for secrets owned by one team but consumed by another workspace.

---

## Architecture Summary

```
[Shared Infrastructure]
  ├── VPC, DMZ subnets, App subnets (infrastructure-nrg-stage workspace)
  ├── WAF IP lists (infrastructure-nrg-shared-network-core workspace)
  ├── SSL certificates — all brands (nrg-shared-ssl-certs workspace)
  ├── AD LDAP service account (nrg-shared-wintel workspace)
  └── AEM CMK (nrg-aem-dev workspace — KMS grant consumed here)

[NRG AEM Stage]
  Route 53
    └──► 10 CloudFront Distributions (WAF-protected)
              ├── 9 distributions → external www-dispatcher-lb
              │       └── WWW Dispatcher EC2 (ASG, Apache + AEM Dispatcher)
              │               └── WWW Publisher EC2 (AEM publish, JCR on disk)
              └── 1 distribution → external csi-author-lb
                      └── CSI Author Dispatcher EC2 (ASG, Apache + AEM Dispatcher)
                              └── Author Publisher EC2 (AEM author, JCR on disk)

  VPN / Corporate Network
    └──► Internal author-dispatcher-lb (CIDR-restricted)
              └── Author Dispatcher → Author Publisher (same EC2 tier as CSI path)

  ADO Pipeline
    └──► ADO Build Agent EC2 (utility ASG)
              └── deploys AEM packages → Author Publisher on port 4502

  AWS Backup
    ├── Author EC2 EBS (nightly)
    ├── WWW EC2 EBS (nightly)
    └── S3 ops bucket (continuous PITR)
```

*Generated from Terraform stage configuration — `nrg-aem/stage` workspace — May 2026*
