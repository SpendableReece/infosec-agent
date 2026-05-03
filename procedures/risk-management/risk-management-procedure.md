---
title: "Risk Management Procedure"
doc_id: "PROC-RM-001"
version: "1.0"
status: "draft"
owner: "CISO"
approver: "CEO"
iso27001_controls:
  - "A.5.7"
  - "A.5.31"
classification: "internal"
created_date: ""
last_review_date: ""
next_review_date: ""
review_cycle_months: 12
---

# Risk Management Procedure

## 1. Purpose

Define how information security risks are identified, assessed, treated, and reviewed in accordance with ISO 27001:2022 Clauses 6.1.2 and 6.1.3.

## 2. Scope

All information assets, processing activities, suppliers, and projects within the ISMS scope (see ISMS Scope statement).

## 3. Methodology

Risks are assessed using a 5×5 likelihood × impact matrix. Thresholds for risk rating and treatment timing are defined in `config/organization.yaml` under `risk_appetite`.

### Likelihood

| Score | Label | Guidance |
|---|---|---|
| 1 | Rare | <5% chance in 12 months |
| 2 | Unlikely | 5–25% |
| 3 | Possible | 25–50% |
| 4 | Likely | 50–75% |
| 5 | Almost certain | >75% |

### Impact

| Score | Label | Guidance |
|---|---|---|
| 1 | Negligible | No measurable harm |
| 2 | Minor | Low cost, no customer / regulatory impact |
| 3 | Moderate | Operational disruption; minor customer impact |
| 4 | Major | Significant outage, data exposure, contract breach |
| 5 | Catastrophic | Mass data breach, insolvency-level impact |

### Rating

Inherent score = Likelihood × Impact. Default thresholds (override in `config/organization.yaml`):

- 1–6: **Low** — accept with monitoring
- 7–12: **Medium** — monitor and treat opportunistically
- 13–19: **High** — must treat
- 20–25: **Critical** — must treat immediately

## 4. Process

1. **Identify**: events that could compromise confidentiality, integrity, or availability of information assets.
2. **Assess**: assign likelihood and impact; calculate inherent score.
3. **Document existing controls**: which Annex A controls already mitigate this risk and how effectively.
4. **Calculate residual**: re-score after considering existing controls.
5. **Decide treatment**:
   - **Accept** — only with explicit risk-owner sign-off and rationale.
   - **Mitigate** — add or strengthen controls.
   - **Transfer** — insurance, contractual transfer to supplier.
   - **Avoid** — change activity to remove the risk.
6. **Record** in `risk/risk-register.yaml` and create a markdown assessment in `risk/assessments/`.
7. **Track treatments** in `risk/risk-treatment-plan.yaml` until residual risk is within appetite.
8. **Review** at the cadence in `config/organization.yaml.cadences.risk_register_review_months`.

## 5. Roles

| Role | Responsibility |
|---|---|
| CISO | Owns the methodology and register; facilitates assessments |
| Risk Owner | Accountable for treating an individual risk |
| CEO | Approves risk acceptance for High/Critical residual risks |

## 6. Records

- Risk register (`risk/risk-register.yaml`) — current state of all open risks
- Risk treatment plan (`risk/risk-treatment-plan.yaml`) — actions in flight
- Individual assessments (`risk/assessments/YYYY-MM-DD-<topic>.md`)
- Management review minutes evidencing review of the register
