# Task 1 – VPC Setup

Explanation:
A VPC (10.0.0.0/16) was created with 4 subnets across 2 AZs for HA.
Two public subnets (10.0.1.0/24, 10.0.2.0/24) and two private subnets (10.0.3.0/24, 10.0.4.0/24) were used.
Public subnets have IGW, private subnets use NAT Gateway for outbound internet.
Separate route tables ensure secure traffic isolation.
CIDRs were chosen with scalability in mind.

Screenshots needed:
- VPC list
- Subnets
- Route tables
- IGW + NAT Gateway
