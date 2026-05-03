# Getting Started

A step-by-step guide for going from "I just cloned this repo" to "I'm running my ISMS." Plan on **2–4 hours** for the initial setup, then steady-state work over the following months toward audit.

> **Audience.** Founder, CTO, or first security hire at a small AWS-hosted SaaS company pursuing ISO 27001:2022 certification. You are technically literate but you don't necessarily have ISMS experience.

---

## What you'll have at the end of Phase 1 (today)

- A populated `config/organization.yaml` describing your company
- A tailored Statement of Applicability (which of the 93 controls apply, and why)
- A baseline gap analysis showing exactly what's missing
- The agent ready to draft policies on demand

## What you'll have after Phase 4 (3–6 months)

- A complete, approved policy library
- A reviewed risk register
- 1–2 quarters of evidence
- Internal audit complete, corrective actions closed
- Ready to engage an external certification body

---

## Prerequisites

| Need | Why |
|---|---|
| Git installed | The repo is git-native |
| **Claude Code** ([install](https://docs.claude.com/en/docs/claude-code)) or another tool that respects `CLAUDE.md` | The agent runs locally against this repo |
| An Anthropic API key with Claude access (for Claude Code) | The agent is powered by Claude |
| Python 3.9+ (optional) | For the `scripts/validate.sh` YAML parse check |
| AWS Console access for in-scope accounts | You'll be collecting evidence from AWS |
| Executive buy-in (CEO / Founder) | ISO 27001 fundamentally requires leadership commitment (Clause 5.1) |
| ~10 hours over the first two weeks | This isn't a weekend project |

If you don't have executive buy-in, **stop**. ISO 27001 done badly is worse than not done at all — the evidence trail makes you legally accountable.

---

## Step 1 — Clone and explore (10 min)

```bash
git clone https://github.com/SpendableReece/infosec-agent.git my-isms
cd my-isms
```

Have a quick look around:

- [`README.md`](../README.md) — top-level summary
- [`CLAUDE.md`](../CLAUDE.md) — what the agent does and how it thinks
- [`compliance/iso27001-control-matrix.yaml`](../compliance/iso27001-control-matrix.yaml) — every Annex A control with a sensible default for an AWS-hosted SaaS

Don't try to read everything. The agent will surface what's relevant when you ask.

---

## Step 2 — Open with Claude Code (5 min)

Install Claude Code if you haven't, then open the repo:

```bash
cd my-isms
claude
```

Claude will read [`CLAUDE.md`](../CLAUDE.md) automatically. The first thing the agent will do on a fresh conversation is try to read `config/organization.yaml` — which is empty by default, so it will tell you what's missing. That's expected.

If you'd rather try without Claude Code, any tool that supports `CLAUDE.md` (Cursor, Aider configured to read it, etc.) will work. The instructions are tool-agnostic.

---

## Step 3 — Fill in `config/organization.yaml` (30–60 min)

This file is the **single source of truth** for everything company-specific. The agent will refuse to invent names, AWS accounts, or systems, so this file gates everything else.

**Quickest path:** copy the worked example as a starting point, then replace every value:

```bash
cp examples/example-organization.yaml config/organization.yaml
$EDITOR config/organization.yaml
```

### Required fields (do these now)

- `organization.legal_name`, `trading_name`, `jurisdiction`, `business_description`
- `organization.applicable_regulations` — list every regulation you're legally subject to (Privacy Act, GDPR, etc.)
- `roles.*.holder_name` — at least CEO and CISO (these can initially be the same person; document it as a known segregation-of-duties gap)
- `staff[]` — every employee/contractor with name, role, email
- `aws.account_aliases` — use **aliases** ("prod", "staging"), **never** 12-digit AWS account IDs
- `systems.*` — your identity provider, source control, CI/CD, monitoring, password manager, endpoint management

### Important fields you can refine later

- `risk_appetite.matrix_thresholds` — defaults are sensible; revisit during your first risk assessment
- `cadences.*` — defaults match common practice; tighten if your customers/regulators demand it
- `classification_scheme` — the four-tier default works for most SaaS

### Critical rule: no secrets here

`config/organization.yaml` is committed to git. Never put:
- AWS access keys / secret keys
- API tokens
- Customer data
- Real account IDs (use aliases)
- Private IP addresses or internal hostnames

If you need to reference a secret, point to where it lives (e.g., "see 1Password vault entry 'AWS root credentials'").

---

## Step 4 — Run onboarding with the agent (60 min)

Open Claude Code in the repo. Give it this prompt:

> Run the onboarding workflow described in `docs/onboarding.md`. Start by reading `config/organization.yaml` and tell me anything that's still missing or ambiguous before drafting documents.

The agent will:

1. Read your config and call out any gaps.
2. Draft an ISMS scope statement (Clause 4.3).
3. Tailor `compliance/statement-of-applicability.yaml` for your situation.
4. Run a baseline gap analysis and save it under `compliance/gap-analysis/`.

Review each output. Push back where the agent has assumed something. **Commit changes after each step** so you can roll back individual decisions:

```bash
git add config/ compliance/
git commit -m "ISMS scope and SoA tailored to <company>"
```

---

## Step 5 — Draft your first policy (30 min)

The agent works in priority order. Start with A.5.1:

> Draft the Information Security Policy for control A.5.1 using `templates/policy-template.md`. Use roles from `config/organization.yaml`, not personal names. Save it to `policies/organizational/information-security-policy.md` and update `compliance/iso27001-control-matrix.yaml`.

Read what the agent produces. Edit it for your real culture and constraints — generic policy text fails audit because it isn't believable. The agent writes a draft; you make it true.

Get the CEO (or designated approver from `config/organization.yaml`) to **actually** approve it. Update `status: "approved"` and add a changelog entry. Don't skip this — auditors check for genuine review evidence.

```bash
git add policies/ compliance/
git commit -m "POL-ORG-001 v1.0 approved (Information Security Policy)"
```

Repeat for the priority list in [`docs/onboarding.md`](onboarding.md#phase-2--policy-and-procedure-drafting-weeks-12). Plan on 30–90 minutes per policy.

---

## Step 6 — Conduct your first risk assessment (60 min)

> Conduct a risk assessment for AWS root account compromise. Follow the methodology in `procedures/risk-management/risk-management-procedure.md`. Save the assessment under `risk/assessments/` and add the risk to `risk/risk-register.yaml`.

This gets you familiar with the 5×5 matrix and the register format. Then ask:

> Generate the top 10 starter risk scenarios for an AWS-hosted SaaS company. List them with brief descriptions before drafting full assessments — I'll pick which ones are realistic for us.

Treat each like a real exercise. The risk owner (a real person from `config/organization.yaml`) decides whether to accept or treat. Document the decision.

---

## Step 7 — Wire up evidence collection (30 min)

Open [`docs/aws-evidence-guide.md`](aws-evidence-guide.md). For each control marked `implemented` in the matrix, the guide tells you exactly which AWS Console screen or CLI command produces evidence.

Create your first evidence pack:

```bash
mkdir -p evidence/$(date +%Y-Q1)
```

Ask the agent:

> Generate the Q1 2026 evidence collection checklist using `docs/aws-evidence-guide.md`. List which AWS exports and screenshots I need for every applicable technological control.

Work through the list. **Save markdown summaries to git; keep raw exports in `evidence/<quarter>/raw/` which is gitignored.**

---

## Step 8 — Pre-flight check (15 min)

```bash
./scripts/validate.sh
```

This checks:
- All required files exist
- YAML parses cleanly
- Policies have proper frontmatter
- No AWS access keys accidentally committed

Fix any FAIL output. WARN output is informational.

Ask the agent:

> Run an audit readiness check. Identify any policy that is overdue for review, any applicable control without linked evidence, and any open risk past its review date.

If the report comes back clean, you have a working ISMS skeleton.

---

## What "good" looks like at week 4

- 10–15 approved policies covering the priority controls
- A risk register with 10–20 real risks, each with an owner and a treatment decision
- One quarter of evidence for AWS-backed controls
- A baseline gap analysis with a remediation roadmap
- Genuine awareness training delivered to all staff (A.6.3)

If you're missing any of those, slow down rather than proceed. ISO 27001 audits sample everything; thin areas get found.

---

## What's coming next

| Phase | Timing | Focus |
|---|---|---|
| **Operate** | Months 2–4 | Live the ISMS — incidents logged, access reviews run, training delivered, evidence accumulated |
| **Internal audit** | Month 4–5 | Clause 9.2: independent walk-through of every control with evidence; raise NCRs |
| **Management review** | Month 5 | Clause 9.3: leadership reviews ISMS performance and signs off |
| **Stage 1 audit** | Month 5–6 | Documentation review by external certification body |
| **Stage 2 audit** | Month 6–7 | Implementation audit (~2–5 days on site / remote) |
| **Certified** | Month 7+ | Surveillance audits annually, recertification every 3 years |

See [`docs/onboarding.md`](onboarding.md) for the detailed phase-by-phase plan and [`docs/agent-usage.md`](agent-usage.md) for recommended prompts at each stage.

---

## Common pitfalls

| Pitfall | Symptom | Fix |
|---|---|---|
| Approving policies without genuine review | Auditor finds policies are generic and don't match how you actually work | Have the approver read every policy aloud before signing. Customise. |
| Marking controls implemented before evidence exists | Auditor asks "show me" and you can't | Only mark `implemented` once you have a linked file in `evidence/`. The agent enforces this. |
| Treating risks on paper but not in reality | Treatment plan says "deploy MFA by Q2"; Q2 comes and goes | Risk treatment plan reviewed at every management review. |
| Single person doing everything | One-person ISMS = no segregation of duties | Document the gap explicitly in A.5.3 justification, add compensating controls (peer review, audit logging). |
| Forgetting the people side | Policies in the repo, no one in the company has read them | Awareness training (A.6.3) is mandatory and audited. Run it, record it. |
| Putting secrets in the repo | Catastrophic | The `.gitignore` excludes obvious cases; `scripts/validate.sh` scans for AWS keys. Rotate any leaked credentials immediately. |

---

## Getting help

- **Agent confused?** Read its output critically. The agent is fast but not infallible — verify control numbers, dates, and named people.
- **Repo questions?** Open an issue at https://github.com/SpendableReece/infosec-agent/issues
- **Real ISMS questions?** Engage a qualified consultant or a member firm of your jurisdiction's IAF MLA. This repo is a starter kit; certification needs human expertise too.

---

## A note on scope

This repo will not give you ISO 27001 certification. It will:

- Save you weeks of templating and "where do I start?"
- Help you avoid the most common audit findings
- Give you a single source of truth that grows with your organization
- Give your auditor a clean, well-organized evidence trail

What it cannot do:

- Replace genuine leadership commitment
- Make decisions about risk acceptance for you
- Pretend evidence into existence
- Substitute for an accredited certification body

Good luck. The first month is the hardest.
