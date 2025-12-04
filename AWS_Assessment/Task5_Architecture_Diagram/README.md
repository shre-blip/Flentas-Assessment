# Task 5 – Scalable Architecture Diagram

Explanation:
This architecture uses an ALB distributing traffic across multiple AZs, private app servers managed by ASG, RDS for durable relational storage, and ElastiCache (Redis) for caching.
Security is provided by Security Groups, NACLs and optional WAF. CloudWatch provides metrics, logs and alarms.

Add your `architecture.png` exported from draw.io into this folder.
