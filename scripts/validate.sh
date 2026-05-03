#!/usr/bin/env bash
# =============================================================================
# Validate ISMS repository structure and YAML files
# =============================================================================
# Run before committing changes. Exits non-zero on validation failure so this
# can be wired into CI.
# =============================================================================

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

errors=0
warn() { echo "WARN: $*"; }
fail() { echo "FAIL: $*"; errors=$((errors+1)); }

echo "==> Checking required files exist"
for f in CLAUDE.md README.md LICENSE config/organization.yaml \
         compliance/iso27001-control-matrix.yaml \
         compliance/statement-of-applicability.yaml \
         risk/risk-register.yaml \
         risk/risk-treatment-plan.yaml \
         incidents/incident-log.yaml; do
  if [[ ! -f "$f" ]]; then
    fail "missing required file: $f"
  fi
done

echo "==> Checking YAML parseability"
if command -v python3 >/dev/null 2>&1; then
  python3 - <<'PY' || errors=$((errors+1))
import sys, glob
try:
    import yaml
except ImportError:
    print("WARN: PyYAML not installed; skipping YAML parse check (pip install pyyaml)")
    sys.exit(0)
bad = 0
for path in glob.glob("**/*.yaml", recursive=True) + glob.glob("**/*.yml", recursive=True):
    try:
        with open(path) as fh:
            yaml.safe_load(fh)
    except Exception as e:
        print(f"FAIL: {path}: {e}")
        bad += 1
sys.exit(0 if bad == 0 else 1)
PY
else
  warn "python3 not available; skipping YAML parse check"
fi

echo "==> Checking organization.yaml for unfilled placeholders"
if grep -nE '^\s*(legal_name|trading_name|jurisdiction):\s*""\s*$' config/organization.yaml >/dev/null 2>&1; then
  warn "config/organization.yaml has empty required fields — fill before drafting policies"
fi

echo "==> Checking policy frontmatter has required keys"
while IFS= read -r f; do
  [[ -f "$f" ]] || continue
  head -n 30 "$f" | grep -q '^policy_id:\|^doc_id:' || warn "no policy_id/doc_id in $f"
  head -n 30 "$f" | grep -q '^iso27001_controls:' || warn "no iso27001_controls in $f"
  head -n 30 "$f" | grep -q '^status:' || warn "no status in $f"
done < <(find policies procedures -type f -name '*.md' ! -name 'README.md' 2>/dev/null)

echo "==> Checking for accidentally committed secret-looking strings"
# Heuristic: AWS access key prefixes, generic secret words paired with =
if grep -RInE '(AKIA[0-9A-Z]{16}|ASIA[0-9A-Z]{16})' --include='*.yaml' --include='*.md' --include='*.yml' . 2>/dev/null; then
  fail "AWS access key pattern detected — remove before committing"
fi
if grep -RInE 'aws_secret_access_key\s*[:=]\s*[A-Za-z0-9/+=]{30,}' --include='*.yaml' --include='*.md' --include='*.yml' . 2>/dev/null; then
  fail "AWS secret-like string detected — remove before committing"
fi

echo
if [[ "$errors" -gt 0 ]]; then
  echo "Validation failed with $errors error(s)."
  exit 1
fi
echo "Validation passed."
