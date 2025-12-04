# Task 3 – High Availability ASG + ALB

Explanation:
Traffic enters the ALB in public subnets and is forwarded to EC2 instances inside private subnets.
An Auto Scaling Group ensures high availability across two AZs.
A launch template installs Nginx on boot.
Replace placeholders before apply:
- REPLACE_PUBLIC_SUBNET_1
- REPLACE_PUBLIC_SUBNET_2
- REPLACE_PRIVATE_SUBNET_1
- REPLACE_PRIVATE_SUBNET_2
- REPLACE_VPC_ID

Screenshots needed:
- ALB configuration
- Target group
- ASG
- EC2 instances created by ASG
