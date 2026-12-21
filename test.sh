#!/usr/bin/env bash
# Tests for scaffold.sh. Run: ./test.sh
set -u
here="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
pass=0
fail=0

check() {  # check DESCRIPTION COMMAND...
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then pass=$((pass + 1)); echo "ok   - $desc"
  else fail=$((fail + 1)); echo "FAIL - $desc"; fi
}

check_fails() {  # expects the command to fail
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then fail=$((fail + 1)); echo "FAIL - $desc"
  else pass=$((pass + 1)); echo "ok   - $desc"; fi
}

check "python project is created" bash "$here/scaffold.sh" python demo_py "$tmp"
check "python files exist" test -f "$tmp/demo_py/src/main.py" -a -f "$tmp/demo_py/tests/test_main.py"
check "python main runs" python3 "$tmp/demo_py/src/main.py"
check "node project is created" bash "$here/scaffold.sh" node demo-node "$tmp"
check "node package.json exists" test -f "$tmp/demo-node/package.json"
check "web project is created" bash "$here/scaffold.sh" web demo-web "$tmp"
check "web index.html exists" test -f "$tmp/demo-web/index.html"
check "README and .gitignore are written" test -f "$tmp/demo-web/README.md" -a -f "$tmp/demo-web/.gitignore"
check_fails "existing folder is not overwritten" bash "$here/scaffold.sh" web demo-web "$tmp"
check_fails "bad name is rejected" bash "$here/scaffold.sh" web "bad name" "$tmp"
check_fails "unknown type is rejected" bash "$here/scaffold.sh" ruby demo "$tmp"
check_fails "missing arguments show usage" bash "$here/scaffold.sh"

echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
