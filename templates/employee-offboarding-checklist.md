---
title: "Employee Offboarding Checklist"
document_type: "form"
doc_id: "ISMS-OFFBOARD-T1"
version: "1.0"
status: "approved"
owner: "CISO"
approver: "CEO"
reviewer: "CTO"
iso27001_controls:
  - "A.6.5"
  - "A.5.11"
  - "A.5.16"
  - "A.5.18"
classification: "internal"
created_date: ""
last_review_date: ""
next_review_date: ""
---

# Employee Offboarding Checklist

**Cross-reference:** ISMS-OFFBOARD-T1

**Instructions:** Trigger this checklist on resignation, termination, or contract end. The CISO coordinates; revoke access on or before the last working day.

---

## Departing Person

| Field | Detail |
|---|---|
| Full name | |
| Role | |
| Last working day | |
| Reason for leaving | Resignation / Termination / Contract end |
| Manager | |

## Access Revocation (A.5.18)

| # | Action | Responsible | Completed | Date |
|---|---|---|---|---|
| 1 | Disable identity provider account | IT Admin | ☐ | |
| 2 | Revoke source control access | IT Admin | ☐ | |
| 3 | Revoke AWS IAM Identity Center access | IT Admin | ☐ | |
| 4 | Revoke application access (ticketing, monitoring, etc.) | IT Admin | ☐ | |
| 5 | Rotate any shared secrets the person had access to | CTO | ☐ | |
| 6 | Remove from password manager vault | IT Admin | ☐ | |
| 7 | Forward / archive email | IT Admin | ☐ | |

## Asset Return (A.5.11)

| # | Action | Responsible | Completed | Date |
|---|---|---|---|---|
| 8 | Company-owned device returned and wiped | IT Admin | ☐ | |
| 9 | BYOD: organization data wiped from device | IT Admin | ☐ | |
| 10 | Hardware tokens / YubiKeys returned | IT Admin | ☐ | |
| 11 | Asset Register updated | CISO | ☐ | |

## Knowledge Transfer & Confidentiality (A.6.5)

| # | Action | Responsible | Completed | Date |
|---|---|---|---|---|
| 12 | Handover documentation completed | Manager | ☐ | |
| 13 | Reminder of post-employment confidentiality obligations issued | COO | ☐ | |

## Sign-Off

| Role | Name | Signature | Date |
|---|---|---|---|
| Manager | | | |
| IT Admin | | | |
| CISO (verification) | | | |
