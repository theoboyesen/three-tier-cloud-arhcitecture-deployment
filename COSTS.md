# Cost Analysis

## Overview

This document provides an estimated monthly cost breakdown for the 3-tier AWS architecture, along with cost optimization strategies, return-on-investment (ROI) considerations, and scaling cost projections.

All estimates are approximate and based on typical on-demand pricing in the `eu-north-1` region. The goal is to demonstrate cost awareness and decision-making rather than exact billing accuracy.

---

## Itemized Monthly Cost Breakdown

### EC2 Instances

| Resource | Quantity | Instance Type | Estimated Monthly Cost |
|--------|----------|---------------|------------------------|
| Application Tier EC2 | 3 | t3.micro | ~£25–30 |
| Data Tier EC2 (placeholder) | 1 | t3.micro | ~£8–10 |

**Rationale:**  
Small instance types were chosen to minimize cost while still demonstrating horizontal scaling and tier separation.

---

### Application Load Balancer

| Resource | Estimated Monthly Cost |
|--------|------------------------|
| Application Load Balancer | ~£15–20 |

**Rationale:**  
The ALB incurs an hourly charge and additional cost based on traffic processed. Traffic levels for this project are assumed to be low.

---

### NAT Gateway

| Resource | Estimated Monthly Cost |
|--------|------------------------|
| NAT Gateway | ~£30–35 |

**Rationale:**  
The NAT Gateway incurs a fixed hourly cost plus data processing charges. This is one of the more expensive components but is required to allow outbound internet access from private subnets.

---

### Elastic IP

The Elastic IP is attached to the NAT Gateway and does not incur additional cost while in use.

---

### Estimated Total Monthly Cost

| Category | Estimated Cost |
|--------|----------------|
| EC2 Instances | ~£35–40 |
| Load Balancer | ~£15–20 |
| NAT Gateway | ~£30–35 |
| **Total** | **~£80–95 per month** |

---

## Cost Optimization Strategies

Several cost-conscious decisions were made during the design:

- Small instance types (`t3.micro`) were used
- A single NAT Gateway was deployed instead of one per Availability Zone
- A database placeholder was used instead of a managed RDS instance
- No unnecessary managed services were enabled

Additional optimization options include:
- Using Auto Scaling to reduce EC2 instance count during low traffic
- Replacing the NAT Gateway with a NAT instance for lower-cost environments
- Using reserved instances or savings plans for long-term workloads

---

## ROI Analysis for Optimizations

While using a single NAT Gateway introduces a minor availability trade-off, it significantly reduces monthly costs compared to a multi-AZ NAT deployment.

Similarly, using EC2-based placeholders instead of managed database services lowers costs while still allowing architectural concepts to be demonstrated.

These trade-offs provide a strong return on investment for a learning-focused deployment while preserving realistic production patterns.

---

## Scaling Cost Projections

As the application scales, costs would increase primarily in the following areas:

- Additional EC2 instances in the application tier
- Increased ALB traffic processing charges
- Higher NAT Gateway data processing costs

Example scaling scenario:
- Doubling application instances from 3 to 6 would approximately double EC2 compute costs
- Load balancer costs would increase gradually with traffic
- NAT Gateway costs would increase based on outbound data usage

The architecture supports scaling without requiring major redesign, allowing costs to grow predictably with usage.

---

## Cost Summary

This architecture balances realism and cost efficiency. The primary cost drivers are EC2 instances, the Application Load Balancer, and the NAT Gateway. Thoughtful design decisions help keep costs controlled while still demonstrating production-style architecture principles.
