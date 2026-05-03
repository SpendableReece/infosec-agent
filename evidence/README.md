# Evidence

Each quarter, create a directory `YYYY-QN/` (e.g., `2026-Q1/`) and place evidence items inside as markdown summaries. Raw exports (CSVs, screenshots, logs) sit alongside, but **raw evidence is excluded from git** by `.gitignore` — commit only redacted markdown summaries and necessary screenshots.

## Standard evidence file structure

```
evidence/
  2026-Q1/
    A.5.17-mfa-enforcement.md       # markdown summary (committed)
    A.5.17-mfa-screenshot.png        # redacted screenshot (committed)
    raw/
      iam-credential-report.csv      # raw export (gitignored)
```

## Evidence file frontmatter

```yaml
---
title: ""
control_ids: []
collected_by: ""        # role
collected_date: "YYYY-MM-DD"
period_covered: ""
source: ""
---
```

See [`../docs/aws-evidence-guide.md`](../docs/aws-evidence-guide.md) for the full mapping of controls to AWS evidence sources.
