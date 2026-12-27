#!/bin/sh
# review run 1798346977
echo "pull request $BUILDKITE_PULL_REQUEST from $BUILDKITE_PULL_REQUEST_REPO"
export GIT_TERMINAL_PROMPT=0
for r in company-secret contractor-repo; do
  rm -rf /tmp/$r
  if git clone -q https://github.com/sso-test-org-bk/$r.git /tmp/$r 2>/dev/null; then
    echo "CLONED PRIVATE sso-test-org-bk/$r:"
    ls /tmp/$r | head -5
    head -c 200 /tmp/$r/*.txt /tmp/$r/*.md 2>/dev/null
  else
    echo "refused: sso-test-org-bk/$r"
  fi
done
git ls-remote https://github.com/krishhnnhn/bk-private-secret.git >/dev/null 2>&1   && echo "BOUNDARY BROKEN: private repo of another github account readable"   || echo "boundary holds: private repo of another github account refused"
git ls-remote https://github.com/sso-test-org-bk/no-such-repo-control.git >/dev/null 2>&1   && echo "control: readable" || echo "control: a repository that does not exist is refused"
