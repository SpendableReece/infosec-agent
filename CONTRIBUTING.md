# Contributing

Thanks for contributing. This is a generic, open-source starter kit, so every change has to be useful to *someone other than you*. Here are a few principles:

## What we want

- **Better defaults** for the small remote-first AWS SaaS profile (clearer policy language, sharper SoA justifications, better risk scenarios).
- **Evidence guides** for tools and platforms beyond AWS — Azure, GCP, GitHub, Microsoft 365, Okta, Datadog, etc.
- **Worked examples** under `examples/` that show what a populated ISMS looks like for fictional companies.
- **Validation scripts** that catch common mistakes (broken control links, stale review dates, missing evidence).
- **Adjacent-framework crosswalks** — SOC 2, ISO 27701 (privacy), HIPAA, PCI DSS — mapped to the same control matrix.

## What we don't want

- Real company data, real staff names, real AWS account IDs, real evidence, or anything you wouldn't put on a billboard. This repo is a template; everything inside it must be safe to clone publicly.
- Region-specific legal advice. Cite the regulation; don't interpret it.
- Auto-marking controls "implemented" — that decision must remain with the user.

## How to contribute

1. Fork the repo and create a topic branch.
2. Make your changes. Run `scripts/validate.sh` if you've touched policies or YAML.
3. Open a PR with a clear description: what's the change, who benefits, and what assumption did you make.
4. If your change touches a control mapping, update `compliance/iso27001-control-matrix.yaml` in the same PR.

## Tone for policy / procedure text

- Plain English. Auditors prefer clarity to ceremony.
- Use **MUST** / **SHOULD** sparingly and consistently.
- Reference the specific Annex A control(s) every requirement satisfies.
- Avoid prescribing tools when stating a principle; mention tools as examples (`{{IDENTITY_PROVIDER}}` style).

## Reporting security issues in this template

If you spot something in this repo that would lead users to insecure or non-compliant outcomes, please open an issue or email the maintainers privately. Don't disclose by exploit — disclose by patch.
