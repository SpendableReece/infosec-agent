---
title: "Incident Severity Classification"
doc_id: "PROC-IR-001"
version: "1.0"
status: "draft"
owner: "CISO"
approver: "CEO"
iso27001_controls:
  - "A.5.24"
  - "A.5.25"
  - "A.5.26"
classification: "internal"
created_date: ""
last_review_date: ""
next_review_date: ""
review_cycle_months: 12
---

# Incident Severity Classification

## Purpose

Provide a consistent, repeatable way to triage information-security events into incidents and prioritise response, in line with A.5.25 and A.5.26.

## Severity Levels

| Severity | Description | Examples | Response Target |
|---|---|---|---|
| **P1 — Critical** | Confirmed data breach or system compromise affecting customer data, production systems, or regulatory obligations | Customer data exfiltration; ransomware on production; root account compromise | Acknowledge ≤15 min, contain ≤1 hr, exec notification immediate |
| **P2 — High** | Significant security event with high likelihood of becoming P1 | Credential compromise of privileged user; targeted phishing of executives; serious vulnerability under active exploit | Acknowledge ≤30 min, contain ≤4 hr, CISO notification immediate |
| **P3 — Medium** | Contained security event with no current data exposure | Single-user phishing report (not clicked); failed brute-force lockout; minor misconfiguration |  Acknowledge ≤4 hr, resolve ≤2 business days |
| **P4 — Low** | Minor or informational event | Spam volume increase; awareness reports without security impact | Acknowledge ≤1 business day, resolve ≤5 business days |

## Triage Flow

1. **Receive event** via reporting channel (A.6.8) — staff email, alert, vendor notification.
2. **Initial assessment** by on-duty CISO/CTO: is this a security event?
3. **Classify severity** using the table above. When in doubt, classify higher.
4. **Open incident**: assign `INC-YYYY-NNN`, create directory, log in `incidents/incident-log.yaml`.
5. **Notify**: per severity, escalate to CEO / DPO / legal / regulators as required by A.5.31.
6. **Run response phases**: Detection → Containment → Eradication → Recovery → Lessons Learned.
7. **Close**: post-incident review (A.5.27) within 14 days for P1/P2; within 30 days for P3.

## Reclassification

Severity may be revised up or down as more information emerges. Always record the reclassification with reasoning in the incident report timeline.

## Regulatory Notification (A.5.31)

For confirmed personal-data breaches:

- **Australia** (Privacy Act 1988, NDB scheme): notify OAIC and affected individuals "as soon as practicable" if eligible breach.
- **EU/UK** (GDPR): notify supervisory authority within 72 hours; affected individuals "without undue delay" if high risk.
- **Other**: check `config/organization.yaml.organization.applicable_regulations` for applicable obligations.

The DPO (or CISO acting in that role) decides whether the threshold is met and is the named notifier.

## Roles

| Role | Responsibility |
|---|---|
| Incident Lead | First responder; coordinates technical containment |
| CISO | Owns the incident lifecycle and post-incident review |
| CEO | Receives P1 notification; signs off on regulatory notification |
| DPO / Privacy Lead | Decides on regulatory notification thresholds |
| Communications Lead | Drafts internal and external comms |
