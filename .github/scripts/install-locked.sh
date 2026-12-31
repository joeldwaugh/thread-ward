#!/usr/bin/env bash
# Install Wardthread dependencies from the hashed lockfile.
set -euo pipefail

root="$(cd "$(dirname "$0")/../.." && pwd)"
lock="$root/thread-ward/requirements.txt"
python -m pip install --require-hashes -r "$lock"
python -m pip install --no-deps -e "$root/thread-ward"
echo "hash-enforced install: pip --require-hashes -r thread-ward/requirements.txt"
