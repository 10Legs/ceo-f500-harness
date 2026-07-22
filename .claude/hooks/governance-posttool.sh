#!/bin/bash
# PostToolUse (Write|Edit) — initiative-record reminder
fp=$(cat | python3 -c '
import json, sys
d = json.load(sys.stdin)
print(d.get("tool_input", {}).get("file_path", ""))
' 2>/dev/null)

case "$fp" in
  *INI-[0-9]*)
    echo 'GOVERNANCE REMINDER: Initiative record updated. Ensure routing has been initiated to required approvers per DAM. Run /governance-check to validate status.' ;;
esac

exit 0
