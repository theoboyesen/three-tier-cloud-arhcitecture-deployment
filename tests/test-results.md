# Test Results

## Network Validation

- VPC and subnets created successfully across two Availability Zones.
- Public subnets correctly associated with Internet Gateway.
- Private subnets have no direct internet routing.

Result: PASS

---

## Load Balancer Testing

- ALB DNS name accessible from local machine.
- Target group instances marked healthy.
- Health check endpoint `/health` returned HTTP 200.

Result: PASS

---

## Load Distribution Testing

- Multiple `curl` requests sent to ALB.
- Responses showed rotating hostnames across application instances.
- Confirmed traffic distribution across three EC2 instances.

Result: PASS

---

## Application Validation

- Web application returned instance-specific hostname.
- `/health` endpoint returned "OK".

Result: PASS

---

## Security Validation

- Application instances not accessible directly via public IP.
- Data tier not reachable from internet.
- Security groups enforce least-privilege access.

Result: PASS
