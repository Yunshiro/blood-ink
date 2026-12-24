#!/usr/bin/env sh
# Single local/CI check entry point.
# Covers type/ownership check, lint, and tests. Blood 0.0.21 has no formatter.
set -eu

blood check
blood lint pkg/ink pkg/ink/markdown pkg/ink/html pkg/ink/export pkg/ink/ui
blood test "$@"
