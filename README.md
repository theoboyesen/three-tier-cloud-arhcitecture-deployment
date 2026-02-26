# 3-Tier Cloud Architecture Deployment on AWS

## Project Overview

This project implements a production-style **3-tier cloud architecture** deployed on AWS. The design follows industry best practices for **separation of concerns**, **high availability**, and **defense in depth**, while remaining cost-conscious and suitable for a first full cloud deployment.

The architecture is deployed inside a dedicated Virtual Private Cloud (VPC) and is split across **two Availability Zones** to improve resilience and fault tolerance.

---

## High-Level Architecture

The application is structured into three logical tiers:

### Presentation Tier

The presentation tier is implemented using an **internet-facing Application Load Balancer (ALB)** deployed across public subnets in two Availability Zones.

Its responsibilities include:
- Accepting incoming HTTP traffic from the internet
- Distributing requests across multiple application instances
- Performing health checks to ensure traffic is only sent to healthy targets

No application logic or data is hosted in this tier.

---

### Application Tier

The application tier consists of multiple **EC2 instances** running the web application. These instances are deployed in **private subnets** across two Availability Zones and are **not directly accessible from the internet**.

Traffic is received exclusively from the Application Load Balancer. This tier handles all application logic and exposes a health check endpoint used by the load balancer.

---

### Data Tier

The data tier represents the persistence layer of the architecture. It is deployed in **isolated private subnets** and is only accessible from the application tier.

For this project, the data tier is implemented as a **database placeholder** to simulate a real database environment while still demonstrating correct network isolation and security controls.

---

## Network Design and CIDR Planning

The network is deployed within a dedicated Virtual Private Cloud (VPC) using the CIDR block `10.0.0.0/16`. This provides sufficient address space to support subnet segmentation across tiers and Availability Zones.

The VPC is divided into six `/24` subnets across two Availability Zones.

| Availability Zone | Tier           | Subnet CIDR | Visibility |
|-------------------|----------------|-------------|------------|
| AZ A              | Presentation   | 10.0.1.0/24 | Public     |
| AZ A              | Application    | 10.0.2.0/24 | Private    |
| AZ A              | Data           | 10.0.3.0/24 | Private    |
| AZ B              | Presentation   | 10.0.4.0/24 | Public     |
| AZ B              | Application    | 10.0.5.0/24 | Private    |
| AZ B              | Data           | 10.0.6.0/24 | Private    |

This design enforces network-level isolation between tiers and improves availability by distributing resources across multiple Availability Zones.

---

## Security Design

Security is implemented using a **defense-in-depth** approach.

- The Application Load Balancer is the only internet-facing component
- Application instances run in private subnets with no public IP addresses
- Security groups enforce **least-privilege access** between tiers
- The data tier is isolated and only accessible from the application tier
- Outbound internet access for private subnets is provided via a NAT Gateway

This ensures that sensitive resources are not directly exposed to the internet.

---

## Application Load Balancing

An internet-facing Application Load Balancer is used as the single entry point into the architecture. The load balancer distributes traffic across multiple application instances deployed in private subnets across two Availability Zones.

A target group is used to register application instances and perform health checks using a `/health` endpoint. Only healthy instances receive traffic.

The application was updated to return instance-specific information, allowing load balancing behavior to be visually validated.

---

## Testing and Validation

Multiple tests were performed to validate correct system behavior:

- **Load balancing validation:** Repeated HTTP requests sent to the load balancer showed traffic being distributed across multiple backend instances.
- **Health check validation:** Application instances expose a `/health` endpoint used by the load balancer to determine instance health.
- **Failover testing:** One application instance was stopped during testing, and traffic continued to be served by remaining healthy instances without interruption.

These tests confirm correct integration, availability, and fault tolerance.

---

## Deployment and Replication Instructions

This project was deployed manually using the AWS Management Console to focus on understanding core cloud architecture concepts.

At a high level, the deployment process is as follows:

1. Create a dedicated VPC and subnets across multiple Availability Zones
2. Configure an Internet Gateway, NAT Gateway, and route tables
3. Create security groups for each tier
4. Deploy an internet-facing Application Load Balancer
5. Launch EC2 instances in private subnets using user data to install the application
6. Register application instances with the load balancer target group
7. Deploy a placeholder data tier instance in isolated subnets

---

## Testing Instructions

To test the application:

- Send HTTP requests to the Application Load Balancer DNS name using `curl` or a browser
- Refresh or repeat requests to observe load balancing behavior
- Stop an application instance to observe failover behavior
- Verify instance health status in the load balancer target group

---

## Team Member

- **Theo Boyesen** (Individual Project)

## Application Code Documentation

The `app/` directory contains a documented reference implementation of the application tier. The application is intentionally minimal and exists to demonstrate load balancing, health checks, and tier separation.

The running infrastructure uses the same principles shown in these files. The code is provided for documentation and reproducibility purposes and was not redeployed late in the project to avoid unnecessary risk.
