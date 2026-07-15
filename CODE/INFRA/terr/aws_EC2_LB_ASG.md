# AWS Multi-Region Architecture Strategy

Deploying infrastructure across multiple AWS Regions adds complexity, but it is necessary for enterprise-grade applications. Below are the primary technical and business drivers for a multi-region setup.

## 1. Latency Reduction (Performance)
* **The Goal:** Provide a fast, responsive experience for a globally distributed user base.
* **The Mechanism:** Network requests obey the laws of physics. Deploying compute and data closer to the end-user reduces round-trip time (RTT). 
* **Implementation:** Utilize **Route 53 Latency-based routing** to automatically direct users to the AWS region that provides the fastest response time.

## 2. Global Footprint Expansion
* **The Goal:** Rapidly enter and scale in new global markets.
* **The Mechanism:** Expand services to customers worldwide without the capital expenditure (CapEx) or lead time required to build physical data centers. Infrastructure can be deployed globally in minutes using Infrastructure as Code (Terraform/CloudFormation).

## 3. Data Residency & Compliance
* **The Goal:** Meet strict legal, government, and regulatory requirements (e.g., GDPR in Europe, CCPA in California).
* **The Mechanism:** Many data protection laws mandate that citizen or user data must physically remain within specific geographic borders. Multi-region deployments allow you to store and process localized data in exact geographic locations to remain legally compliant.

## 4. High Availability (HA)
* **The Goal:** Reduce downtime and isolate failures to prevent global outages.
* **The Mechanism:** While *Multi-AZ* protects against a single data center failing, *Multi-Region* protects against an entire geographic zone experiencing an outage (e.g., an AWS control plane issue). 
* **Implementation:** Often designed as an **Active-Active** architecture, where multiple regions serve live traffic simultaneously. If one region degrades, traffic is seamlessly shifted to healthy regions.

## 5. Disaster Recovery (DR)
* **The Goal:** Protect business continuity against catastrophic, region-wide events (e.g., natural disasters, massive power grid failures, or severe cyber-attacks).
* **The Mechanism:** Ensures a fail-safe environment is ready to take over operations to meet business Recovery Time Objectives (RTO) and Recovery Point Objectives (RPO).
* **Implementation:** Often designed as an **Active-Passive** (Pilot Light or Warm Standby) architecture. The secondary region sits mostly idle, replicating data from the primary region, and scales up only if the primary region goes entirely offline.


# AWS Architecture: Multi-AZ vs. Multi-Region

When designing high availability, deploying across multiple Availability Zones (AZs) is the default strategy when your user base is concentrated in one geographic area. 

## Why Choose Multi-AZ (Multiple Zones)?

* **Localized User Base:** If most of your users are located in a particular region, deploying across multiple AZs gives you high availability without the network latency or cost of moving data to another region.
* **Physically Isolated Locations:** AZs are distinct, isolated locations within an AWS Region. They are engineered to be insulated from failures in other AZs.
* **Low-Latency Links:** AZs in the same region are connected through redundant, ultra-low-latency private fiber-optic networking. This allows for synchronous data replication (e.g., Multi-AZ RDS).
* **Fault Tolerance:** Running applications in multiple AZs automatically increases availability and fault tolerance within that same region. If one AZ experiences a localized failure, traffic instantly shifts to the healthy AZ.

---

## Technical Comparison: Regions vs. Availability Zones

| Feature / Criteria | AWS Region | Availability Zone (AZ) |
| :--- | :--- | :--- |
| **Definition** | A separate, completely independent geographic area globally (e.g., `us-east-1`, `ap-south-1`). | Isolated data center locations *within* a specific AWS Region. |
| **Primary Purpose** | **Disaster Recovery (DR)**, Global Expansion, and Data Residency. | **High Availability (HA)**, Fault Tolerance, and Low-Latency Scaling. |
| **Compliance & Policy** | Meets government/regulatory **Data Residency** policies (mandating data stay in a specific country). | Does not change data residency; all AZs remain within the boundaries of that single region. |
| **Blast Radius Protection** | Protects against massive, catastrophic regional failures (e.g., earthquakes, severe floods, major grid outages). | Protects against localized infrastructure failures (e.g., a power outage, cooling failure, or fire in a specific building). |
| **Network Latency** | Higher latency between regions due to physical distance. | Extremely low-latency, high-throughput connectivity between AZs in the same region. |



# AWS EC2 (Elastic Compute Cloud) & Core Components

EC2 provides secure, resizable compute capacity in the cloud. It eliminates the need to invest in physical hardware upfront, allowing applications (like NRG Storybook) to be deployed on virtual servers that can scale up or down based on demand.

## 1. Core Capabilities & Goals
* **Lifecycle Management:** Create, start, stop, and terminate virtual servers on demand.
* **Storage Integration:** Seamlessly attach local instance store or persistent network storage (EBS volumes).
* **High Availability Architecture:** Combine EC2 with **Application Load Balancers (ALB)** to distribute incoming HTTP/HTTPS traffic and **Auto Scaling Groups (ASG)** to automatically adjust the number of running instances.

---

## 2. EC2 Instance Families (Workload Optimization)
AWS offers various instance families tailored to specific use cases. Choosing the right instance type is critical for cost optimization.

* **Compute Optimized (`c` family):** High performance processors for batch processing, media transcoding, or high-performance web servers.
* **Memory Optimized (`r`, `x` family):** For memory-intensive workloads like open-source databases, real-time big data analytics, or in-memory caches (Redis/Memcached).
* **Storage Optimized (`i`, `d` family):** High disk throughput and IOPS for NoSQL databases, data warehousing, and distributed file systems.
* **Accelerated Computing (`p`, `g` family):** Hardware accelerators (GPUs) for machine learning, floating-point number calculations, and graphics processing.
* **General Purpose (`t`, `m` family):** A balance of compute, memory, and networking resources for diverse workloads like standard web servers.

---

## 3. Security Groups (SGs)
Security Groups act as virtual firewalls at the **instance level** to control inbound and outbound traffic. 

### Critical SG Rules & Behaviors:
* **Allow Rules ONLY:** You can only create *ALLOW* rules. You cannot explicitly configure a *DENY* rule (to explicitly deny an IP, you must use a Network ACL at the subnet level).
* **Stateful Architecture:** SGs are stateful. If you allow an incoming request (e.g., HTTP on port 80), the outgoing response is automatically allowed, regardless of your outbound rules. 
* **Default Behaviors:** * **Inbound:** Default is **DENY ALL**. No external traffic is allowed in until you add a rule.
    * **Outbound:** Default is **ALLOW ALL**. When an SG is created, it includes a default rule that allows all outbound traffic.
* **Attachment:** You can assign multiple SGs (up to 5) to a single EC2 instance.

---

## 4. Bootstrapping (User Data)
Bootstrapping is the process of automating the configuration of an instance the moment it is provisioned.

* **Execution Cycle:** The EC2 User Data script (usually a Bash script) runs **only once** during the initial boot cycle of the instance. It is used to install OS patches, update packages, or install software like `httpd`.
* **The Restart Trap:** Because it only runs on the first boot, services started via User Data (like `systemctl start httpd`) will not automatically restart if the instance is stopped and started later.
* **The Fix:** You must include `systemctl enable <service-name>` in your User Data script to create a symlink, ensuring the service boots automatically on all subsequent restarts.

---

## 5. Launch Templates
A Launch Template is a saved configuration that contains all the parameters required to launch an EC2 instance (AMI, instance type, security groups, key pairs, and User Data).

* **The Benefit:** Instead of manually configuring an EC2 instance every time, you define it once. 
* **The Primary Use Case:** Launch Templates are essential for **Auto Scaling Groups (ASGs)**. When an ASG needs to scale out due to heavy traffic, it uses the exact specifications in the Launch Template to provision the new identical servers automatically.

# AWS Elastic Load Balancing (ELB) & Networking Protocols

Elastic Load Balancing (ELB) is a managed AWS service that automatically scales to handle incoming traffic, distributing it across multiple targets to ensure high availability. It actively monitors target health and only routes traffic to healthy instances.

## 1. Networking Protocols & OSI Layers
To understand load balancers, you must understand how computers communicate across different layers of the OSI model.

| Protocol | OSI Layer | Name | Characteristics |
| :--- | :--- | :--- | :--- |
| **IP** | Layer 3 (Network) | Internet Protocol | Transfers raw bytes. Unreliable on its own. |
| **TCP** | Layer 4 (Transport) | Transmission Control Protocol | **Reliability > Performance**. Verifies all packets arrive in the correct order. |
| **TLS** | Layer 4 (Transport) | Transport Layer Security | Secure/Encrypted TCP. |
| **UDP** | Layer 4 (Transport) | User Datagram Protocol | **Performance > Reliability**. Sends packets without checking delivery (ideal for video streaming). |
| **HTTP** | Layer 7 (Application) | Hypertext Transfer Protocol | Stateless request-response cycle. |
| **HTTPS** | Layer 7 (Application) | Secure HTTP | Encrypted HTTP using SSL/TLS certificates. |
| **SMTP** | Layer 7 (Application) | Simple Mail Transfer Protocol | Standard protocol for email routing. |

---

## 2. Types of AWS Load Balancers
AWS offers three main types of load balancers, each operating at different layers of the OSI model.

* **Application Load Balancer (ALB) - Layer 7:** * Understands HTTP/HTTPS traffic.
    * Supports WebSockets.
    * Can load balance across EC2 instances, ECS containers (Fargate), and Lambda functions.
    * Provides advanced routing capabilities (Host, Path, Header, etc.).
* **Network Load Balancer (NLB) - Layer 4:**
    * Handles TCP, TLS, and UDP traffic.
    * Designed for ultra-high performance and low latency (millions of requests per second).
     * Can be assigned a Static IP/Elastic IP

* **Gateway Load Balancer (GLB) - Layer 3:**
    * Used specifically to deploy, scale, and run third-party virtual appliances (like enterprise firewalls and intrusion detection systems).

---
## 2. ALB: Benefits & Limitations
Interviewers frequently ask you to justify *why* you chose an ALB over an NLB. 

### **Benefits**
* **Smart Routing:** Because it inspects Layer 7 payloads, it can route traffic to different microservices based on the URL path or headers.
* **Cost-Effective Consolidation:** One ALB can route to dozens of different applications, whereas an NLB often requires a 1-to-1 mapping.
* **Security Integrations:** Natively integrates with AWS WAF (Web Application Firewall) to block SQL injections and Cross-Site Scripting (XSS).
* **SSL Offloading:** Seamlessly integrates with AWS Certificate Manager (ACM) to handle HTTPS encryption/decryption, freeing up CPU on your backend EC2 instances.

### **Limitations**
* **Dynamic IP Addresses:** Unlike NLBs, standard ALBs do not provide a fixed static IP address; their IPs change dynamically as AWS scales the load balancer under the hood. 
* **Slightly Higher Latency:** Because it has to open the packet and inspect the HTTP headers (Layer 7), it is slightly slower than an NLB (which just forwards TCP packets at Layer 4).
* **Regional Constraint:** ALBs are strictly regional. They cannot distribute traffic to Target Groups in other AWS Regions.
---

## 3. ALB Architecture & Security

* **Public vs. Private:** ALBs can be *Internet-facing* (public IPs assigned) or *Internal* (only accessible within the VPC).
* **Security Groups (SGs):** Unlike NLBs, ALBs require a Security Group. 
* **3-Tier Architecture Security Chaining:** 1.  **ALB SG:** Allows HTTP/HTTPS from the Internet.
    2.  **App/EC2 SG:** Allows inbound traffic *only* from the ALB's Security Group.
    3.  **Database SG:** Allows inbound traffic *only* from the App's Security Group.
* **Cross-Zone Load Balancing:** For ALBs, this is always enabled at the load balancer level. It ensures traffic is distributed evenly across all instances in all availability zones. *(Note: AWS recently added the ability to disable this at the Target Group level to save on cross-AZ data transfer costs).*

---

## 4. Listeners & Target Groups
A load balancer needs Listeners to catch traffic and Target Groups to know where to send it.

### Listeners
A Listener is a process that checks for connection requests. It is configured with:
* A **Protocol** (e.g., HTTPS).
* A **Port** (e.g., 443).
* A **Set of Rules** (to evaluate the request and route it to a specific Target Group).

### Target Groups (TGs)
A logical grouping of targets that the ALB will distribute load between.
* **Target Types:** `instance` (EC2), `ip` (ECS Fargate/Private IPs), or `lambda`.
* **Protocol & Port:** How the ALB talks to the backend (e.g., HTTP on port 8080).
* **Health Checks:** The ALB pings a specific path (e.g., `/health`) to verify target health. You can configure:
    * *Healthy/Unhealthy Threshold:* How many consecutive checks are required to change status.
    * *Timeout:* How long the ALB waits for a response.
    * *Interval:* Time between checks.
    * *Success Codes:* Usually HTTP `200`.

---

## 5. Advanced Target Group Attributes

Application Load Balancers (ALBs) operate at Layer 7, allowing them to inspect the actual content of HTTP/HTTPS requests and make highly intelligent routing decisions.

## 1. The Routing Hierarchy
To understand ALB routing, you must understand the relationship between Listeners, Rules, and Target Groups:
* **Listeners:** An ALB can have multiple listeners (combinations of a Protocol + Port, e.g., HTTPS on 443).
* **Listener Rules:** Each listener can have multiple rules attached to it. The ALB evaluates incoming requests against these rules in priority order.
* **Target Groups:** Based on the *content* of the request, the rule dictates which specific Target Group the traffic should be routed to.

---

* **Deregistration Delay (Connection Draining):** * When an instance is scaling down or being unregistered, the ALB stops sending *new* requests to it. 
    * This delay gives **in-flight requests** a chance to complete before terminating the connection. Default is 300 seconds (5 mins), configurable up to 1 hour.
* **Slow Start Duration:** A warm-up period. The ALB gradually increases the number of requests sent to a newly registered target so it doesn't get overwhelmed while its cache is building.
* **Load Balancing Algorithm:**
    * *Round Robin (Default):* Distributes requests sequentially across targets.
    * *Least Outstanding Requests (LOR):* Sends the next request to the target with the lowest number of active, pending requests.
* **Stickiness (Session Affinity):** Forces the ALB to route consecutive requests from the exact same user/client to the same specific backend instance (useful if session data is stored locally on the server instead of a database/Redis).

---

## 6. ALB Routing Conditions (Listener Rules)
Because ALBs operate at Layer 7, they can look inside the HTTP request and route traffic dynamically based on the following conditions:

* **Host-based:** By domain name (e.g., `api.domain.com` → backend TG, `web.domain.com` → frontend TG).
* **Path-based:** By URL path (e.g., `/images/*` → storage TG, `/api/v1/*` → ECS TG).
* **HTTP Header:** By standard or custom headers (e.g., `X-User-Type: Premium` → dedicated premium TG).
* **HTTP Method:** By request type (e.g., `GET` → read-only target, `POST` → write target).
* **Query String:** By URL parameters (e.g., `?tier=enterprise` → premium microservice).
* **Source IP:** By client IP or CIDR (e.g., Restrict `/admin` path strictly to the corporate VPN IP block).

# AWS Auto Scaling Groups (ASG) Architecture

An Auto Scaling Group (ASG) contains a collection of EC2 instances that are treated as a logical grouping for the purposes of automatic scaling and management. 

## 1. Core Concepts & Best Practices
* **The Goal:** Ensure you have the correct number of EC2 instances available to handle the load for your application at any given time.
* **Self-Healing:** ASGs maintain a configured number of instances by performing periodic health checks. If an instance becomes unhealthy, the ASG terminates it and launches a fresh replacement.
* **Cost Optimization:** ASGs allow you to combine **On-Demand** and **Spot Instances** within the same group to balance reliability with steep cost savings.
* **The Best Practice:** Always use **Launch Templates** (not the legacy Launch Configurations). Launch Templates support versioning and allow you to define the AMI, instance type, security groups, and user data scripts in one immutable blueprint.

---

## 2. The 4 ASG Scaling Strategies (Use Cases)
Depending on the predictability of your workload, you can manage the ASG size in four different ways:

| ASG Use Case | Description | Best For |
| :--- | :--- | :--- |
| **1. Maintain Current Levels** | `Min = Max = Desired`. The size is locked. When an instance fails, it is strictly replaced to maintain the constant number. | Workloads with a perfectly constant, predictable load. |
| **2. Manual Scaling** | A human engineer manually updates the `Desired Capacity` value via the CLI or Console. | Scenarios requiring complete manual control over scaling events. |
| **3. Scheduled Scaling** | Scaling based on a strict date and time schedule. | Batch processing programs or applications with known, recurring traffic spikes (e.g., Friday evenings). |
| **4. Dynamic / Automatic Scaling** | Scaling based on live demand. You create a scaling policy (what to monitor) and a scaling action (what to do). | Web applications with unpredictable traffic loads. |

---

## 3. Dynamic Scaling: Under the Hood
Dynamic scaling relies entirely on **Amazon CloudWatch** to act as the engine. An ASG cannot scale dynamically without CloudWatch metrics.

1. **The CloudWatch Alarm (The Trigger):** You configure an alarm to monitor a specific metric (e.g., Average CPU Utilization > 80% for 5 minutes).
2. **The Scaling Action (The Response):** When the alarm breaches, it triggers the ASG policy to execute an action (e.g., "Add 2 instances" or "Set capacity to 10").
3. **Target Tracking Policy (Modern Standard):** Instead of manually calculating steps, you just tell the ASG: *"Keep average CPU at exactly 50%."* The ASG will automatically calculate how many instances to add or remove to hit that target.

---

## 4. Advanced ASG Behaviors & Configuration

### A. Health Check Types
* **EC2 Health Checks (Default):** The ASG relies on standard AWS hypervisor status checks. It only replaces an instance if the underlying hardware fails or the VM crashes.
* **ELB Health Checks (Crucial for Web Apps):** If the ASG is attached to a Load Balancer, you *must* enable ELB health checks. This ensures the ASG replaces instances if the application itself crashes (e.g., Apache/Nginx goes down), even if the EC2 hardware is technically fine.

### B. Termination Policies (Scale-In)
When load drops and the ASG needs to scale-in (terminate instances), which one does it kill first?
1. **AZ Balancing (Default Priority):** The ASG will *always* try to terminate instances in the Availability Zone that currently has the most instances, to keep the architecture balanced.
2. **Oldest Launch Template/Instance:** After balancing AZs, the default behavior is to terminate the instance launched from the oldest Launch Template version, or simply the oldest running instance. 

### C. Cooldown Periods (Preventing Thrashing)
If traffic fluctuates wildly minute-by-minute, the ASG might rapidly launch and terminate instances in an endless loop. 
* **The Fix:** The **Cooldown Period** (Default is 300 seconds / 5 mins). After a scaling activity completes, the ASG "pauses" and ignores CloudWatch alarms for this duration. This gives the newly launched instances time to boot up, start handling traffic, and allow the CloudWatch metrics to stabilize.s