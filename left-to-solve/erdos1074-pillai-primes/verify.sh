#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "\${BASH_SOURCE[0]}")" && pwd)"
: "\${FC_DIR:?Set FC_DIR to a checkout of google-deepmind/formal-conjectures}"

(cd "\${FC_DIR}" && lake env lean "\${SCRIPT_DIR}/PillaiPrimes_init.lean")
