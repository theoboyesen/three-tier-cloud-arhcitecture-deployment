# Test Plan

## Objective

The purpose of this test plan is to validate the functionality, availability, and security of the deployed 3-tier AWS architecture.

---

## Test Categories

### 1. Network Validation
- Confirm correct VPC and subnet segmentation
- Validate public and private subnet behavior
- Confirm no public access to private tiers

### 2. Load Balancer Testing
- Verify Application Load Balancer is reachable via public DNS
- Confirm target group health checks pass
- Validate traffic distribution across instances

### 3. Application Validation
- Confirm web application responds with instance-specific information
- Confirm `/health` endpoint returns HTTP 200

### 4. High Availability Testing
- Stop one application instance
- Confirm traffic continues to route to healthy instances

### 5. Security Validation
- Confirm application tier is not directly accessible from the internet
- Confirm data tier cannot be accessed from the load balancer
- Confirm private tiers have no public IP addresses
