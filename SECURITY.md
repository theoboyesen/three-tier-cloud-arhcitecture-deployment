# Security Documentation

## Overview

This document describes the security strategy used in the 3-tier cloud architecture deployment. Security is implemented using a **defense-in-depth** approach, combining network isolation, security group rules, and least-privilege access controls.

The primary goals of the security design are:
- Prevent direct internet access to sensitive resources
- Restrict communication between tiers to only what is required
- Reduce the blast radius in the event of a compromise
- Maintain clarity and simplicity suitable for a first production-style deployment

---

## Network Isolation Strategy

The architecture is deployed inside a single Virtual Private Cloud (VPC) with multiple subnets to enforce isolation between tiers.

- **Public subnets** are used only for internet-facing resources
- **Private application subnets** host the application tier and have no public IP addresses
- **Private data subnets** host the data tier and have no internet access

Routing is configured so that:
- Only public subnets can route traffic directly to the Internet Gateway
- Application subnets can access the internet only via a NAT Gateway
- Data subnets have no routes to the internet

This ensures that sensitive tiers are not exposed to external traffic.

---

## Security Groups

Security groups are used as the primary mechanism for controlling traffic between tiers. Each tier has its own security group with tightly scoped rules.

---

### Application Load Balancer Security Group

**Purpose:**  
Controls inbound and outbound traffic for the presentation tier.

**Inbound Rules:**
- HTTP (port 80) from `0.0.0.0/0`  
  Allows public users to access the application through the load balancer.

**Outbound Rules:**
- HTTP (port 80) to the application security group  
  Allows the load balancer to forward requests to application instances.

**Rationale:**  
The load balancer is the only internet-facing component. Restricting outbound traffic ensures it can only communicate with the application tier.

---

### Application Tier Security Group

**Purpose:**  
Protects EC2 instances running the application.

**Inbound Rules:**
- HTTP (port 80) from the load balancer security group  
  Ensures application instances can only receive traffic through the ALB.

**Outbound Rules:**
- All outbound traffic allowed  
  Enables access to the NAT Gateway for updates and external dependencies.

**Rationale:**  
This configuration enforces least privilege by preventing direct internet access while still allowing necessary outbound connectivity.

---

### Data Tier Security Group

**Purpose:**  
Protects the most sensitive tier of the architecture.

**Inbound Rules:**
- Database port (e.g. 3306 or placeholder port) from the application security group only

**Outbound Rules:**
- No outbound internet access required

**Rationale:**  
The data tier is fully isolated from the internet and can only be accessed by the application tier, reducing the risk of data exposure.

---

## IAM Roles and Policies

For this project, IAM usage is intentionally minimal to reduce complexity.

- EC2 instances run without elevated IAM permissions
- No access to sensitive AWS APIs is granted to application instances
- This reduces the impact of a compromised instance

In a production environment, IAM roles would be used to grant limited access to services such as CloudWatch, SSM, or S3.

---

## Security Best Practices Applied

The following best practices were applied during the design and deployment:

- Least-privilege access between tiers
- No public IP addresses on application or data instances
- Single controlled entry point via the Application Load Balancer
- Private subnets for sensitive resources
- Health checks to prevent traffic to unhealthy instances
- Multi-AZ deployment to reduce availability risks

---

## Potential Vulnerabilities and Mitigations

### Direct Instance Access
**Risk:** Direct access to EC2 instances could expose sensitive resources.  
**Mitigation:** Instances are deployed in private subnets with no public IPs and restricted security group rules.

### Overly Permissive Security Groups
**Risk:** Broad rules could allow unintended access.  
**Mitigation:** Security group rules are scoped to specific ports and source security groups.

### Single Point of Failure
**Risk:** Failure of a single instance could impact availability.  
**Mitigation:** Multiple instances are deployed across Availability Zones behind a load balancer.

### Outbound Internet Exposure
**Risk:** Private instances could be exposed if incorrectly routed.  
**Mitigation:** Outbound access is controlled via a NAT Gateway and restricted routing tables.

---

## Security Summary

This security design demonstrates a layered approach that balances protection, clarity, and practicality. By combining network isolation, tightly scoped security group rules, and least-privilege principles, the architecture minimizes risk while remaining easy to understand and extend.

Further enhancements such as IAM role hardening, encryption, and monitoring could be added for production environments.
