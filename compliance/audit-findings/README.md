# Audit Findings

Internal and external audit reports, non-conformities, observations, and corrective actions.

## Structure

```
audit-findings/
  internal-YYYY-NNN/
    audit-plan.md
    audit-checklist.md
    audit-report.md
    findings/
      NCR-YYYY-NNN-<short-name>.md
      OBS-YYYY-NNN-<short-name>.md
  external-YYYY-stage-1/
    auditor-report.pdf  (gitignored if confidential)
    findings.md
    corrective-actions.md
```

## Finding types

- **NCR** — Non-conformity. A control or clause is not implemented or is implemented incorrectly. Requires a corrective action with root cause analysis.
- **OBS** — Observation. Something that's not a non-conformity but could be improved.
- **CAR** — Corrective Action Record. The plan to address an NCR.

## Tracking

Use the templates in `templates/non-conformance-report.md` and `templates/corrective-action-report.md`. Roll up open findings in a register the agent can keep updated.
