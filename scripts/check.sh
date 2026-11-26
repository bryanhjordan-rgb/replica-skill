#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
# Each skill folder needs SKILL.md that opens with frontmatter holding name: and description:.
python3 -B -I - <<'PY'
import glob, os, re, sys
bad = []
for d in sorted(glob.glob("replica-*/")):
    p = os.path.join(d, "SKILL.md")
    if not os.path.isfile(p):
        bad.append(p + ": missing"); continue
    m = re.match(r"---\n(.*?)\n---\n", open(p).read(), re.S)
    if not m:
        bad.append(p + ": no frontmatter"); continue
    for key in ("name", "description"):
        if not re.search(r"^%s:" % key, m.group(1), re.M):
            bad.append("%s: frontmatter lacks %s" % (p, key))
print("\n".join(bad) or "all skills ok")
sys.exit(1 if bad else 0)
PY
PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tests
