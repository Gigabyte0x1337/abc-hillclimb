#!/usr/bin/env bash
set -euo pipefail
checker="$(realpath "$1")"
scratch="$(mktemp -d)"
trap 'rm -rf -- "$scratch"' EXIT
cd "$scratch"
for kind in challenge solution; do
    file="EffectiveABC.$kind.ndjson"
    curl --fail --location --silent --show-error --retry 3 \
        "https://math.mit.edu/~drew/abc/exports/$file.zst" -o "$file.zst"
    zstd --decompress --quiet "$file.zst"
done
sha256sum --check <<'HASHES'
789d48512cf1f4b789714467da754b13258cb6ee7dd31d18f8a60c6eb45aca81  EffectiveABC.challenge.ndjson
d7b6cb7657ced57815da34b6ff8e9aa106d4dde956e75b874bec68fa5c65c23b  EffectiveABC.solution.ndjson
HASHES
/usr/bin/time -v "$checker" --jobs=4 --compare \
    EffectiveABC.challenge.ndjson EffectiveABC.solution.ndjson
