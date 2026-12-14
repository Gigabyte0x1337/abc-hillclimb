#!/usr/bin/env bash
set -euo pipefail

# The effective-abc import closure uses the pinned Mathlib plus Lean core.
# A minimal Lake project avoids loading the upstream repo's unrelated packages.
work="$(realpath "$1")"
rev=0a7d702ba75db81ba09de7600adeefcd637588c1
mathlib=d13f23b723b8a846827a245b89c10fc7d3f11612
checkout="$work/openai-math"
git init -q "$checkout"
git -C "$checkout" remote add origin https://github.com/openai/math.git
git -C "$checkout" config remote.origin.promisor true
git -C "$checkout" config remote.origin.partialclonefilter blob:none
git -C "$checkout" sparse-checkout set --no-cone /lean/OAI/
git -C "$checkout" fetch --depth 1 --filter=blob:none origin "$rev"
git -C "$checkout" checkout -q --detach FETCH_HEAD
test "$(git -C "$checkout" rev-parse HEAD)" = "$rev"
cd "$checkout/lean"
printf '%s\n' 'leanprover/lean4:v4.34.1' > lean-toolchain
cat > lakefile.toml <<CONFIG
name = "HillclimbOpenAI"
leanOptions = { autoImplicit = false }

[[lean_lib]]
name = "OAI"

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4.git"
rev = "$mathlib"
CONFIG
elan toolchain install leanprover/lean4:v4.34.1
lake update --no-cache
lake exe cache get Mathlib
/usr/bin/time -v lake -Kjobs=4 build OAI.NumberTheory.ABC.Effective.Main
lake env printenv LEAN_PATH > "$work/lean-path"
lean --print-prefix > "$work/lean-prefix"
