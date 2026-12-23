#!/usr/bin/env bash
set -euo pipefail

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
GENERATED="$CONFIG_HOME/noctalia/generated/modernz-colors.conf"
TARGET="$CONFIG_HOME/mpv/script-opts/modernz.conf"

if [[ ! -f "$TARGET" ]]; then
    echo "ModernZ config not found: $TARGET" >&2
    exit 1
fi

if [[ ! -f "$GENERATED" ]]; then
    echo "Generated palette not found: $GENERATED" >&2
    exit 1
fi

python3 - "$TARGET" "$GENERATED" <<'PY'
import os
import sys
import tempfile

target, generated = sys.argv[1:3]
start = "# BEGIN NOCTALIA MODERNZ"
end = "# END NOCTALIA MODERNZ"

with open(generated, encoding="utf-8") as f:
    block = f.read().strip()

if start not in block or end not in block:
    raise SystemExit("Generated file has no valid Noctalia markers")

with open(target, encoding="utf-8") as f:
    original = f.read()

if original.count(start) != original.count(end):
    raise SystemExit("Unmatched Noctalia markers in ModernZ config")

if original.count(start) > 1:
    raise SystemExit("Multiple Noctalia blocks in ModernZ config")

if start in original:
    before, rest = original.split(start, 1)
    _, after = rest.split(end, 1)
    updated = before.rstrip() + "\n\n" + block + after
else:
    updated = original.rstrip() + "\n\n" + block + "\n"

directory = os.path.dirname(target)
fd, temp = tempfile.mkstemp(dir=directory, prefix=".modernz-")
try:
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        f.write(updated)
    os.chmod(temp, os.stat(target).st_mode)
    os.replace(temp, target)
except Exception:
    if os.path.exists(temp):
        os.unlink(temp)
    raise
PY
