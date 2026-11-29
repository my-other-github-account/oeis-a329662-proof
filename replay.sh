#!/bin/bash
set -euo pipefail
root="$PWD"; work=$(mktemp -d); cd "$work"; mkdir -p gate/{statements,proofs,tools,data}
git clone -q https://github.com/google-deepmind/formal-conjectures fc; git -C fc checkout -q 9097e2f90e66d2f6244209cb1c07f7120d17ec53; (cd fc; lake exe cache get)
cp "$root/proofs/oeis-a329662.lean" gate/proofs/
curl -fsSL https://raw.githubusercontent.com/max-otc/open-math-agents/44778f592e72811d98c967c6067f13a347bfbae6/statements/oeis-a329662.lean -o gate/statements/oeis-a329662.lean
cd gate
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f1471e6feaee88fc438f63f21ab8af20a707357f/tools/check.sh -o tools/check.sh
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f1471e6feaee88fc438f63f21ab8af20a707357f/tools/lint.py -o tools/lint.py
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f1471e6feaee88fc438f63f21ab8af20a707357f/tools/oma_audit.lean -o tools/oma_audit.lean
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f1471e6feaee88fc438f63f21ab8af20a707357f/data/catalog.json -o data/catalog.json
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f1471e6feaee88fc438f63f21ab8af20a707357f/data/extra2.json -o data/extra2.json
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f1471e6feaee88fc438f63f21ab8af20a707357f/data/extra3.json.gz -o data/extra3.json.gz
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f1471e6feaee88fc438f63f21ab8af20a707357f/data/extra.json -o data/extra.json
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/f1471e6feaee88fc438f63f21ab8af20a707357f/data/placeholders.json -o data/placeholders.json
printf '%s  %s\n' '4b829d1c0ddd7cee7d6175ac684a60618c7ba7c32958f6ca953d456213b9ddcf' statements/oeis-a329662.lean | sha256sum -c -
OMA_FC="$work/fc" bash tools/check.sh proofs/oeis-a329662.lean "$work/verdict.json"; cat "$work/verdict.json"