#!/usr/bin/env bash
set -euo pipefail

# Clone only pinned verification tools and dependencies. This step runs
# before any issue content reaches the isolated elaborator.
root="$(cd "$(dirname "$0")/.." && pwd)"
work="${1:-$root/.work}"
mkdir -p "$work"
work="$(realpath "$work")"
checker_rev=442df7edad19516790536bd8b7d495c2ad08b884
if [ ! -d "$work/con-leche/.git" ]; then
    git init -q "$work/con-leche"
    git -C "$work/con-leche" fetch --depth 1 https://github.com/leanprover/con-leche.git "$checker_rev"
    git -C "$work/con-leche" checkout -q --detach FETCH_HEAD
fi
test "$(git -C "$work/con-leche" rev-parse HEAD)" = "$checker_rev"
if ! command -v elan >/dev/null; then
    # Runner-provided Ubuntu package. Do not execute installers supplied in issues.
    sudo apt-get update -qq
    sudo apt-get install -y elan
fi
elan toolchain install leanprover/lean4:v4.36.0
(cd "$work/con-leche" && lake -Kjobs=4 build con-leche)
if [ "${2:-}" = comparator-only ]; then
    exit
fi
project="$work/mathlib-project"
mkdir -p "$project"
cp "$root/lean/lakefile.toml" "$root/lean/lean-toolchain" "$project/"
(
    cd "$project"
    if [ ! -f lake-manifest.json ]; then
        lake update --no-cache
    fi
    lake exe cache get Mathlib.Data.Nat.Squarefree Mathlib.Tactic
    lake env printenv LEAN_PATH > "$work/lean-path"
)
(cd "$project" && lean --print-prefix) > "$work/lean-prefix"
