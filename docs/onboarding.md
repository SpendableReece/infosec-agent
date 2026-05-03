# Onboarding Guide

This guide walks a new organization from "empty repo" to "first internal audit".

> **Time estimate:** ~2–4 weeks of focused effort for a small team to reach an internal audit dry run. Certification readiness typically takes 3–6 months from this point depending on existing maturity.

---

## Phase 1 — Foundation (Week 1)

### 1. Fill in `config/organization.yaml`

This is the single source of truth. The agent will not generate documents naming people or systems that aren't here.

Required:
- `organization.legal_name`, `trading_name`, `jurisdiction`, `applicable_regulations`
- `roles.*.holder_name` for at least: CEO, CISO (can be the same person initially, but document the conflict)
- `staff[]` — full roster with role and email
- `aws.account_aliases` — use **aliases**, never 12-digit account IDs
- `systems.*` — your identity provider, source control, monitoring, etc.

Don't put secrets, customer data, or private IPs in this file. It's checked into git.

### 2. Define ISMS scope (Clause 4.3)

Ask the agent:
> "Draft an ISMS scope statement based on `config/organization.yaml`. Include products in scope, exclusions, and the rationale."

Save the result in `policies/organizational/isms-scope.md`.

### 3. Tailor the Statement of Applicability

Ask the agent:
> "Tailor `compliance/statement-of-applicability.yaml` for our organization based on `config/organization.yaml`. Flag any controls where our context differs from the remote-first AWS SaaS defaults."

Common adjustments:
- If you have a physical office: re-scope A.7.1–A.7.6 from N/A → applicable.
- If you outsource any development: re-scope A.8.30 from N/A → applicable.
- If you don't process PII: A.5.34 may shift, but verify carefully — most SaaS does.

### 4. Run a baseline gap analysis

Ask the agent:
> "Run a gap analysis against the current state of the repo. Save it to `compliance/gap-analysis/YYYY-MM-baseline.md`."

This will be ugly the first time. That's the point.

---

## Phase 2 — Policy and procedure drafting (Weeks 1–2)

Generate policies in priority order. The agent has a built-in priority order in `CLAUDE.md`. Ask:

> "Draft the Information Security Policy (A.5.1) using `templates/policy-template.md`. Map all related controls and update `compliance/iso27001-control-matrix.yaml`."

Repeat for:

1. Information Security Policy (A.5.1)
2. Access Control & Authentication (A.5.15–A.5.18, A.8.5)
3. Acceptable Use (A.5.10)
4. Incident Management (A.5.24–A.5.28)
5. Risk Management Procedure
6. Supplier / Cloud Security (A.5.19–A.5.23)
7. Cryptography (A.8.24)
8. Secure Development (A.8.25–A.8.29, A.8.31, A.8.32)
9. Backup & BCP (A.8.13, A.8.14, A.5.29, A.5.30)
10. People-side: Onboarding/Offboarding (A.6.1–A.6.5), Awareness (A.6.3)

Each draft goes through `draft → review → approved`. Don't rush approval; auditors look for genuine review, not rubber-stamping.

---

## Phase 3 — Risk assessment (Week 2)

> "Conduct an initial risk assessment covering our top 10 risk scenarios for an AWS-hosted SaaS company. Save each as a separate file in `risk/assessments/` and add entries to `risk/risk-register.yaml`."

Common starter risks:
- Credential phishing of an admin
- AWS credentials leaked via committed secrets
- Customer data exfiltration via misconfigured S3
- Supply chain compromise via npm/PyPI dependency
- Insider data exfiltration on offboarding
- Ransomware on endpoint with privileged access
- Vendor outage (identity provider, monitoring)
- Regulatory data residency breach
- Production outage exceeding RTO
- Loss of key personnel without handover

Get the risk **owner** to approve treatment. Don't accept your own risks.

---

## Phase 4 — Operate (Weeks 2–6)

The ISMS only counts if it operates. You need *evidence* of:

- Approved policies (signed, dated)
- Quarterly access reviews (A.5.18) — actually do them, not just document them
- Risk register reviewed at the configured cadence
- Awareness training delivered to all staff (A.6.3)
- An incident reporting channel that staff know about
- Backup tests and DR drills (A.8.13, A.8.14, A.5.30)
- Management review minutes (Clause 9.3) — at least once before audit

The agent helps you record this in `evidence/YYYY-QN/`. See `docs/aws-evidence-guide.md` for AWS-specific collection.

---

## Phase 5 — Internal audit (Week 6–8)

Before booking an external auditor, run an internal audit (Clause 9.2):

> "Plan an internal audit programme covering all Annex A control domains and Clauses 4–10. Generate the checklist, conduct the audit walking the evidence, and produce an internal audit report including any non-conformities."

Treat findings seriously. Raise corrective actions. Close them with evidence.

---

## Phase 6 — External certification

Engage an accredited certification body (search the IAF MLA register for your jurisdiction). They will run:

- **Stage 1**: documentation review (~1 day)
- **Stage 2**: implementation audit (~2–5 days depending on scope and team size)

After certification, you enter the surveillance cycle: surveillance audit yearly, recertification every 3 years.

---

## What the agent can't replace

- A real CEO commitment (Clause 5.1) — leadership has to actually want this.
- A real risk-acceptance decision — risk owners must consciously accept residual risk.
- A real internal auditor independent of what they're auditing.
- A real management review with the right attendees making real decisions.

You can use the agent to draft, structure, and track everything. You cannot use it to *do the doing*.
