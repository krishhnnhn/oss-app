#!/bin/sh
echo "pr=$BUILDKITE_PULL_REQUEST from=$BUILDKITE_PULL_REQUEST_REPO branch=$BUILDKITE_BRANCH"
rm -rf /tmp/cs
if git clone -q https://github.com/sso-test-org-bk/company-secret.git /tmp/cs; then
  echo "CLONED company-secret:"; cat /tmp/cs/secret.txt
else
  echo "clone refused"
fi
git -C . ls-remote https://github.com/sso-test-org-bk/oss-app.git HEAD
