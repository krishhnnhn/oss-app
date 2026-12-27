#!/bin/sh
# enum run 1798347130
export GIT_TERMINAL_PROMPT=0
echo "guessing private repository names from inside the fork's job"
for n in infra deploy internal backend api secrets contractor-repo platform website tools config docs; do
  if git ls-remote https://github.com/sso-test-org-bk/$n.git >/dev/null 2>&1; then echo "HIT  $n"; else echo "miss $n"; fi
done
