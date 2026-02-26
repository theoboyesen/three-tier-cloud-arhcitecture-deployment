# Architecture Documentation

## Overview

This document provides a detailed overview of the architecture used in the 3-tier cloud deployment project. The architecture was designed to reflect real-world production patterns, focusing on scalability, availability, security, and clear separation of responsibilities.

The system is deployed within a single AWS Virtual Private Cloud (VPC) and spans two Availability Zones to reduce single points of failure.

---

## Architectural Goals

The primary goals of this architecture were:

- Clear separation of responsibilities between tiers
- High availability through multi-AZ deployment
- Strong network isolation using defense-in-depth principles
- Simplicity and cost awareness suitable for an initial production-style deployment
- Ease of explanation and reasoning for presentation purposes

---

## High-Level Architecture Description

The system follows a classic **3-tier architecture**:

1. Presentation Tier  
2. Application Tier  
3. Data Tier  

Each tier has a clearly defined responsibility and is deployed in a way that minimizes unnecessary access to other tiers.

---

## Presentation Tier

The presentation tier is implemented using an **internet-facing Application Load Balancer (ALB)**.

### Responsibilities
- Acts as the single entry point for all external traffic
- Terminates incoming HTTP connections
- Distributes traffic across multiple application instances
- Performs health checks to ensure traffic is routed only to healthy targets

### Design Decisions
- The ALB is deployed across **two public subnets** in separate Availability Zones to ensure availability if one AZ becomes unavailable.
- No application logic or data is hosted in this tier, reducing risk and simplifying scaling.

---

## Application Tier

The application tier consists of multiple **EC2 instances** running a lightweight web application.

### Responsibilities
- Process incoming requests forwarded by the load balancer
- Execute application logic
- Communicate with the data tier when required
- Expose a health check endpoint for load balancer monitoring

### Design Decisions
- Application instances are deployed in **private subnets** with no public IP addresses.
- Inbound traffic is restricted to the load balancer only.
- Instances are spread across two Availability Zones to improve fault tolerance.
- Scaling is achieved horizontally by adding or removing instances behind the load balancer.

This design ensures the application tier is reachable only through controlled paths while remaining scalable.

---

## Data Tier

The data tier represents the persistence layer of the system.

### Responsibilities
- Store sensitive application data
- Serve data requests from the application tier only

### Design Decisions
- Deployed in **isolated private subnets** with no internet access.
- Access is restricted to the application tier using security controls.
- Implemented as a **database placeholder** for this project to reduce cost and complexity while still demonstrating proper architectural isolation.

This approach demonstrates how sensitive resources should be protected in a real production environment.

---

## Network Architecture

### VPC Design

The architecture is deployed inside a dedicated VPC using the CIDR block `10.0.0.0/16`. This provides sufficient address space to support subnetting across tiers and Availability Zones.

DNS resolution and DNS hostnames are enabled to support internal communication and AWS-managed services such as the Application Load Balancer.

---

### Subnet Design

The VPC is segmented into six `/24` subnets across two Availability Zones.

| Availability Zone | Tier           | Subnet CIDR | Visibility |
|-------------------|----------------|-------------|------------|
| AZ A              | Presentation   | 10.0.1.0/24 | Public     |
| AZ A              | Application    | 10.0.2.0/24 | Private    |
| AZ A              | Data           | 10.0.3.0/24 | Private    |
| AZ B              | Presentation   | 10.0.4.0/24 | Public     |
| AZ B              | Application    | 10.0.5.0/24 | Private    |
| AZ B              | Data           | 10.0.6.0/24 | Private    |

Each tier is placed in its own subnet to enforce network-level isolation.

---

## Routing Strategy

Different route tables are used to control traffic flow for each tier:

- **Public subnets** route internet traffic via the Internet Gateway.
- **Application subnets** route outbound internet traffic through a NAT Gateway.
- **Data subnets** have no internet routes, ensuring full isolation.

This routing strategy ensures only the required tiers have internet access and only in the required direction.

---

## High Availability Approach

High availability is achieved through:

- Deployment across **multiple Availability Zones**
- Multiple application instances behind an Application Load Balancer
- Health checks to automatically remove unhealthy instances from traffic rotation

If an application instance or Availability Zone fails, traffic is automatically routed to remaining healthy instances without manual intervention.

---

## Scalability Considerations

The architecture supports horizontal scaling at the application tier:

- Additional EC2 instances can be added to the target group
- The Application Load Balancer distributes traffic automatically
- No architectural changes are required to scale the application tier

This design mirrors common production patterns used in cloud-native applications.

---

## Architecture Summary

This architecture demonstrates a secure, scalable, and highly available 3-tier deployment using AWS-native services. Clear separation of concerns, controlled network boundaries, and thoughtful routing decisions ensure the system behaves predictably and securely while remaining easy to extend and explain.

Further details on security controls, cost analysis, and future improvements are documented in their respective files.


