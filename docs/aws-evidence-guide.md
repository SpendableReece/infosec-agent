# AWS Evidence Collection Guide

This is the practical, control-by-control checklist for collecting evidence from AWS for ISO 27001:2022 Annex A. The agent uses this guide when asked "what evidence do I need for control X?"

> **Principles**
> - Always export the *raw* AWS Console screenshot or CLI output AND a short cover note that explains what's being demonstrated.
> - Never paste 12-digit account IDs into the repo — refer to accounts by alias from `config/organization.yaml` (e.g., `aws-prod`, `aws-staging`).
> - Redact customer data, IP addresses, and credentials from screenshots before saving.
> - Date every evidence item. Auditors look for evidence within the prior 12 months.

---

## Identity & Access (A.5.15, A.5.16, A.5.17, A.5.18, A.8.2, A.8.5)

| Evidence item | Where to get it |
|---|---|
| List of all human users | IAM Identity Center → Users (export as CSV); IAM → Users (legacy). Cover note must state which is canonical. |
| Permission set assignments | IAM Identity Center → Permission sets, then per-account assignments |
| MFA enforcement | IAM Identity Center → Settings → Authentication; IAM → Credentials report (`aws iam generate-credential-report`) |
| Quarterly access review | Export users, ask each manager to confirm/revoke, save a signed summary |
| Privileged user list | IAM Identity Center groups mapped to AdministratorAccess permission sets |
| Service-linked / programmatic accounts | IAM → Users with access keys; document which application uses them |
| Password policy | IAM → Account settings → Password policy (screenshot) |
| Root account MFA | IAM dashboard banner (must show "Root user has MFA"); also `aws iam get-account-summary` |

---

## Logging & Monitoring (A.8.15, A.8.16, A.8.17)

| Evidence item | Where to get it |
|---|---|
| CloudTrail organization trail | CloudTrail → Trails → confirm Multi-region + management events + log file validation |
| CloudTrail log delivery | S3 destination bucket settings + screenshot of recent log objects |
| GuardDuty status | GuardDuty → Settings (must be enabled in all in-scope regions) |
| GuardDuty findings handling | Sample of findings + ticket / Slack thread showing triage |
| Security Hub status | Security Hub → Settings → Standards subscribed (CIS, AWS Foundational) |
| CloudWatch alarms for security events | CloudWatch → Alarms (e.g., root account login, IAM policy changes) |
| Log retention configuration | S3 lifecycle policies on log buckets; CloudWatch Logs retention settings |
| Time synchronisation | Confirm EC2 / ECS using AWS Time Sync Service (169.254.169.123) |

---

## Cryptography (A.8.24)

| Evidence item | Where to get it |
|---|---|
| KMS keys in use | KMS → Customer managed keys list, with rotation enabled |
| Key rotation evidence | KMS → Key details → Key rotation tab |
| TLS for data in transit | ACM → Certificates list; ELB / CloudFront listener configs (TLS 1.2+ only) |
| S3 encryption at rest | S3 → Bucket → Properties → Default encryption (SSE-KMS or SSE-S3) |
| RDS encryption at rest | RDS → DB instance → Configuration → Encryption (Yes) |
| EBS encryption | EC2 → EBS → Volumes (filter by Encrypted = No to find gaps) |
| Secrets management | Secrets Manager / SSM Parameter Store inventory |

---

## Network Security (A.8.20, A.8.21, A.8.22, A.8.23)

| Evidence item | Where to get it |
|---|---|
| VPC architecture diagram | Hand-drawn or generated; show segregation between prod / non-prod / shared services |
| Security group review | EC2 → Security groups → review for `0.0.0.0/0` ingress on sensitive ports |
| NACL configuration | VPC → Network ACLs |
| VPC flow logs | VPC → Your VPCs → Flow logs (must be enabled to S3 or CloudWatch) |
| WAF rules | WAF → Web ACLs (associations with CloudFront / ALB / API Gateway) |
| AWS Shield Advanced (if applicable) | Shield → Protected resources |
| Network segmentation | Separate AWS accounts for prod / non-prod via Organizations |

---

## Vulnerability & Patch Management (A.8.7, A.8.8)

| Evidence item | Where to get it |
|---|---|
| Inspector findings | Inspector → Findings (EC2, ECR, Lambda) |
| ECR image scan results | ECR → Repository → Image scan settings (Scan on push enabled) + sample scan output |
| Patch compliance | Systems Manager → Patch Manager (if used) or evidence of automated AMI rebuilds |
| Dependency vulnerabilities | Source-control SCA tool (Dependabot, Snyk, etc.) — out of AWS scope |
| Penetration test report | Annual pen test report (redacted) — typically external |

---

## Backup & Resilience (A.8.13, A.8.14, A.5.30)

| Evidence item | Where to get it |
|---|---|
| Backup policy in effect | AWS Backup → Backup plans (or RDS automated backups settings) |
| Recent successful backups | AWS Backup → Backup jobs (last 30 days, all `Completed`) |
| Backup restoration test | Documented runbook + screenshot/log of a successful test restore in the past 12 months |
| Multi-AZ deployment | RDS → DB → Multi-AZ = Yes; ELB across multiple AZs |
| Cross-region replication (if applicable) | S3 CRR config; RDS read replicas; Route 53 failover |
| RTO / RPO documented | In BCP procedure, mapped to actual AWS configurations |

---

## Configuration & Change Management (A.8.9, A.8.19, A.8.32)

| Evidence item | Where to get it |
|---|---|
| Infrastructure-as-code | Source-control repo containing Terraform / CDK / CloudFormation |
| Config baseline enforcement | AWS Config → Rules and conformance packs |
| Change record sample | PR / merge requests with reviewer approvals + linked deployment |
| Production deploy gates | CI/CD pipeline definition showing required approvals |

---

## Data Protection (A.5.34, A.8.10, A.8.11, A.8.12)

| Evidence item | Where to get it |
|---|---|
| Customer data inventory | Documented in Asset Register (A.5.9); maps to S3 buckets, RDS DBs, etc. |
| Data deletion process | Runbook + sample deletion ticket; lifecycle rules on S3 prefixes |
| PII masking in non-prod | Documented process for refreshing staging data with masked dataset |
| Macie findings (if used) | Macie → Findings (sensitive data discovery) |

---

## Common gaps the agent will flag

- A.5.18 access reviews **performed but not signed off** — get the role-holder to write "reviewed by … on …" on the export.
- A.8.13 backups **configured but never tested** — schedule a quarterly restore drill.
- A.8.32 change records **exist but lack approval** — require PR approval as a branch protection rule.
- A.5.7 threat intelligence **not documented** — subscribe to AWS Security bulletins, CISA KEV, and vendor advisories; record where you log them.
- A.5.30 ICT readiness **not tested** — even a tabletop exercise counts and is much better than nothing.

---

## What "evidence" looks like in this repo

Each evidence item is a markdown file in `evidence/YYYY-QN/<control-id>-<short-name>.md`:

```markdown
---
title: "MFA enforcement on AWS Identity Center — Q1 2026"
control_ids: ["A.5.17", "A.8.5"]
collected_by: "CISO"
collected_date: "2026-03-15"
period_covered: "2026-01-01 to 2026-03-31"
source: "AWS IAM Identity Center settings"
---

## Summary
MFA is enforced for all human users via AWS IAM Identity Center.

## Evidence
- Screenshot: see ./A.5.17-mfa-screenshot.png
- Credential report: see ./A.5.17-credential-report.csv (redacted)

## Cover note
- All 12 active users in `aws-prod` show MFA-enabled.
- No exceptions granted in the period.
```

Keep raw exports out of git (`.gitignore` excludes `evidence/**/raw/` by default). Commit the markdown summaries and redacted screenshots only.
