#!/usr/bin/env sh
set -e
test -f index.html
grep -q "CI/CD" index.html
echo "Tests passed."
