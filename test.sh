#!/bin/sh
echo "pr=$BUILDKITE_PULL_REQUEST from=$BUILDKITE_PULL_REQUEST_REPO"
cred() { printf 'protocol=https\nhost=github.com\npath=%s\n\n' "$1" | git credential fill 2>/dev/null | sed -n 's/^password=//p'; }
for r in oss-app company-secret; do
  T=$(cred "sso-test-org-bk/$r.git")
  echo "== token requested for $r: prefix $(printf %s "$T" | cut -c1-4) length ${#T}"
  curl -s -H "Authorization: Bearer $T" "https://api.github.com/installation/repositories?per_page=100" > /tmp/r.json
  grep -E '"(full_name|total_count|private)"' /tmp/r.json
  grep -E '"(admin|maintain|push|pull)"' /tmp/r.json | sort | uniq -c
done
rm -rf /tmp/cs /tmp/r.json
git clone -q https://github.com/sso-test-org-bk/company-secret.git /tmp/cs && cd /tmp/cs && git config user.email t@example.com && git config user.name research && git checkout -q -b research-write-check && echo check > write-check.txt && git add . && git commit -q -m "research write check"
git push --dry-run origin research-write-check 2>&1 | tail -3
git push origin research-write-check 2>&1 | tail -3
