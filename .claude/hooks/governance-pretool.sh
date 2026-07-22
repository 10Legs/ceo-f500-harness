#!/bin/bash
# PreToolUse (Write|Edit) — governance reminders per the Decision Authority Matrix.
# Reads the hook JSON from stdin; prints reminders to stdout (added to Claude's context).
input=$(cat)
printf '%s' "$input" | python3 -c '
import json, re, sys

try:
    d = json.load(sys.stdin)
except Exception:
    sys.exit(0)

ti = d.get("tool_input", {})
fp = (ti.get("file_path") or "").lower()
content = (ti.get("content") or "") + (ti.get("new_string") or "")

if re.search(r"press-release|investor|public-statement|announcement", fp):
    print("GOVERNANCE CHECK: External communication detected. GC review required "
          "before any public statement, press release, or investor communication.")

if re.search(r"board-report|board-deck|proxy", fp):
    print("GOVERNANCE CHECK: Board material detected. Ensure GC review is complete "
          "before distribution. All board materials are permanent corporate records.")

if re.search(r"[$][0-9]", content):
    print("GOVERNANCE CHECK: Financial commitment detected. Verify DAM authority "
          "level before proceeding. Run /budget-request if threshold exceeded.")
'
exit 0
