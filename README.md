# Virtual CISO Agent — ISO 27001:2022 for AWS-based SaaS

An open-source, repository-as-ISMS template plus a Claude Code agent prompt that helps small SaaS companies on AWS work toward **ISO 27001:2022** certification. You bring the organizational commitment; the agent helps you draft policies, run risk assessments, manage incidents, track evidence, and prepare for audit.

> **Honest framing.** This repo will not certify you on its own — certification requires an accredited external auditor and genuine operational practice (real incident response, real management review, real evidence). What it does do is collapse months of templating, scaffolding, and "where do I even start?" into a working ISMS skeleton, and gives you a co-pilot that knows where everything lives.

---

## What's in here

| Directory | Purpose |
|---|---|
| [`CLAUDE.md`](CLAUDE.md) | Agent instructions — read this if you want to understand how the agent thinks |
| [`config/organization.yaml`](config/organization.yaml) | The single source of truth for your company. Fill this in first. |
| `policies/` | Policy library, organized by ISO 27001 Annex A domain (A.5–A.8) |
| `procedures/` | Operational procedures (incident response, access management, change, BCP, audit) |
| `compliance/` | Control matrix (93 controls), Statement of Applicability, gap analyses, audit findings |
| `risk/` | Risk register, treatment plan, individual assessments |
| `incidents/` | Incident log and per-incident reports |
| `evidence/` | Quarterly evidence packs (`YYYY-QN/`) |
| `templates/` | Templates for every document type |
| `scripts/` | Validation helpers (frontmatter linting, SoA generation) |
| `docs/` | Onboarding guide, AWS evidence collection guide, audit prep guide |
| `examples/` | A worked example for a fictional company so you can see what "done" looks like |

---

## Quick start

**For the full walkthrough see [`docs/getting-started.md`](docs/getting-started.md)** — it takes you from clone to first internal audit step-by-step.

In short:

1. **Clone this repo** and rename / fork it for your organization.
2. **Open the repo in Claude Code** (or any tool that reads `CLAUDE.md`). The agent loads `CLAUDE.md` automatically.
3. **Fill in [`config/organization.yaml`](config/organization.yaml)** — company name, staff, AWS accounts (use *aliases*, never 12-digit account IDs), risk appetite, cadences. The agent will refuse to fabricate names, so this file gates everything. Use [`examples/example-organization.yaml`](examples/example-organization.yaml) as a starting point.
4. **Run onboarding**. Ask the agent:
   > "Run the onboarding workflow described in `docs/onboarding.md`."
   It will tailor the Statement of Applicability, generate first-draft policies, and produce a gap analysis.
5. **Iterate**. Each policy, risk, or incident is a normal git change — review, approve, commit.

If you'd rather drive it by hand, every workflow is documented in [`CLAUDE.md`](CLAUDE.md).

---

## Who this is for

- SaaS companies, 5–50 people, hosted entirely on AWS
- Pursuing ISO 27001:2022 (the agent also produces evidence usable for SOC 2 with some adaptation)
- Comfortable with git and YAML
- Have at least one person who can own the ISMS (the "CISO" — could be a CTO, COO, or founder wearing the hat)

If you have owned office premises or outsource development, the defaults need adjustment — see the SoA section in [`docs/onboarding.md`](docs/onboarding.md).

---

## What this agent will and won't do

**Will**
- Draft policies, procedures, and forms in audit-ready language
- Map every document to specific Annex A controls
- Run gap analyses against the 93 controls and prioritize remediation
- Walk through incident response phase-by-phase
- Generate risk assessments using the 5×5 matrix
- Tell you exactly which AWS Console screens / CLI commands produce evidence for each technological control

**Won't**
- Make up staff names, system names, AWS account IDs, or evidence
- Mark a control "implemented" without linked evidence
- Replace your accredited certification body
- Replace human judgment on risk acceptance, regulatory scope, or contractual commitments

---

## Repository conventions

- Every policy has YAML frontmatter (see `templates/policy-template.md`)
- Policies use **roles** (CISO, CTO) rather than personal names; people are mapped via `config/organization.yaml`
- Control IDs always use the ISO 27001:2022 format (e.g., `A.5.1`, not legacy 27001:2013 numbers)
- Risk and incident IDs follow `RISK-YYYY-NNN` and `INC-YYYY-NNN`
- Dates are ISO 8601 (`YYYY-MM-DD`)

---

## Contributing

PRs welcome. See [`CONTRIBUTING.md`](CONTRIBUTING.md).

The biggest wins will come from contributors who have actually been through certification — opinionated improvements to defaults, evidence guides for non-AWS clouds (Azure, GCP), or templates for adjacent frameworks (SOC 2, ISO 27701, IRAP).

---

## License

[MIT](LICENSE). No warranty, no liability — this is a starting kit, not professional advice. Engage qualified counsel and an accredited certification body before relying on any of it for a real audit.

---

## Disclaimer

This project is not affiliated with or endorsed by ISO, AWS, or any certification body. ISO 27001 is a trademark of the International Organization for Standardization. Annex A control names and numbering are reproduced for interoperability purposes only.
