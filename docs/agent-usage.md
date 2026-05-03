# Using the Agent

The agent's behaviour is defined in [`../CLAUDE.md`](../CLAUDE.md). Any tool that respects `CLAUDE.md` (Claude Code, Cursor, others) will pick it up automatically when you open this repo.

## Recommended prompts

### Setup

> "Read `config/organization.yaml` and `compliance/iso27001-control-matrix.yaml`. Tell me what's missing before you can draft policies."

### Drafting a policy

> "Draft the Access Control Policy mapping to A.5.15, A.5.16, A.5.17, A.5.18 and A.8.5. Use roles from `config/organization.yaml`. Save it to `policies/organizational/access-control-policy.md` and update the control matrix."

### Running a risk assessment

> "Conduct a risk assessment for AWS root account compromise. Save the assessment under `risk/assessments/` and add the risk to `risk/risk-register.yaml`."

### Logging an incident

> "We had a phishing email reported by [role]. The user did not click. Open INC-2026-XXX, classify severity, draft the incident report, and add it to the log. Walk me through containment."

### Quarterly evidence collection

> "Generate the Q[N] [YYYY] evidence collection checklist. For each AWS-backed control, tell me the exact AWS Console screen or CLI command that produces the evidence."

### Pre-audit readiness

> "Run an audit readiness check. Identify any policy that is overdue for review, any applicable control without linked evidence, and any open risk past its review date."

## Things to verify the agent before trusting

- Did it cite the correct ISO 27001:2022 control? (Watch for legacy 27001:2013 numbering.)
- Did it use a name from `config/organization.yaml`, or invent one?
- Did it mark a control "implemented" without an evidence link?
- Did it write a policy with a `next_review_date` that's actually 12 months out?
- Did it suggest evidence you can actually produce, or AWS features you don't have enabled?

You're the auditor's auditor. The agent is fast; it isn't infallible.
