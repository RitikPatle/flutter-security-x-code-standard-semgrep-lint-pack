#!/usr/bin/env bash
# Installs this pack's Semgrep rules into a Flutter project.
#
#   ./install.sh /path/to/your/flutter/project
#
# Copies rules/*.yml into <project>/.semgrep/flutter-code-standard/ and, only if the project has
# no .github/workflows yet referencing Semgrep, adds a ready-made CI workflow that runs them on
# every push and pull request.
#
# If the project already has flutter-security-wfx-loot-local-prevention's hooks installed
# (git config core.hooksPath .githooks), nothing else is needed: its pre-push hook already runs
# "every Semgrep rule in .semgrep/", so these rules are picked up the moment they land there.
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:?Usage: ./install.sh /path/to/your/flutter/project}"

if [ ! -d "$TARGET" ]; then
  echo "error: $TARGET is not a directory" >&2
  exit 1
fi
if [ ! -f "$TARGET/pubspec.yaml" ]; then
  echo "error: $TARGET doesn't look like a Flutter project (no pubspec.yaml)" >&2
  exit 1
fi

DEST="$TARGET/.semgrep/flutter-code-standard"
mkdir -p "$DEST"
cp "$SOURCE_DIR"/rules/*.yml "$DEST"/
echo "Copied $(ls "$SOURCE_DIR"/rules/*.yml | wc -l | tr -d ' ') rule files to ${DEST#$TARGET/}"

WORKFLOW="$TARGET/.github/workflows/flutter-code-standard.yml"
if [ -f "$WORKFLOW" ]; then
  echo "Kept existing ${WORKFLOW#$TARGET/} (not overwritten)."
else
  mkdir -p "$TARGET/.github/workflows"
  sed "s#__RULES_PATH__#.semgrep/flutter-code-standard#g" \
    "$SOURCE_DIR/.github/workflows/flutter-code-standard.yml.template" > "$WORKFLOW"
  echo "Added ${WORKFLOW#$TARGET/}"
fi

cat <<'EOF'

Next steps:
  1. Run it once locally:
       semgrep scan --config .semgrep/flutter-code-standard --error
  2. Fix or justify (// nosemgrep: <rule-id>  — with a reason) anything it finds.
  3. Commit .semgrep/flutter-code-standard and the workflow file.
  4. On GitHub: Settings -> Branches -> require the "flutter-code-standard" status check
     on your important branches.

Already running flutter-security-wfx-loot-local-prevention's hooks? You can stop here — its
pre-push hook already scans every rule file under .semgrep/.
EOF
