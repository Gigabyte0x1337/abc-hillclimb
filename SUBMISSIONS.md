# Submission formats

Open an issue with a link to a **public GitHub folder or submission.json**
at a full 40-character commit SHA. For example, replace the uppercase
placeholders in `https://github.com/OWNER/REPO/tree/FULL_COMMIT_SHA/FOLDER`.
To obtain a permanent link from GitHub, open the file and press **y** before
copying the URL. Use a new commit and edit the issue to make a correction.

The issue contains the link. The checker fetches only `submission.json`
and, for an upper bound, the sibling `Submission.lean`. The submitter's
build files and dependencies are ignored. The verifier records the source
commit and content digests. The bot replies and closes checked issues.
The approach follows [LeanEval's pinned source snapshot workflow](https://lean-lang.org/eval/submit/).

## Lower bound

Save the following shape as `submission.json` in your public snapshot.

```json
{
  "kind": "lower",
  "a": "27988912741646175895027712",
  "b": "187591496752050873621328125",
  "c": "215580409493697049516355837"
}
```

The checker uses exact integer arithmetic. It verifies positivity, the sum,
coprimality and the threshold `c² ≥ rad(abc)³`. The value of `c` must strictly
exceed the current accepted lower bound.

If trial division through 50,000 cannot complete the factorizations, supply
`factorizations` as three lists of `["prime", exponent]` pairs in a, b, c
order. For a prime above 2,500,000,000, include `primality` records keyed by
decimal prime. Each record supplies the complete `factors` of `p − 1` in the
same format and a decimal-string `witness` of order `p − 1` modulo `p`.
Repeat recursively for any large primes in those factorizations.
The published ledger retains the verified factorization and certificate.
Inputs allow up to 1,000 decimal digits per integer field.

## Upper bound

Put `{"kind":"upper","bound":"123456789"}` in `submission.json` for an explicit integer. Use `{"kind":"upper","bound":{"height":4,"seed":"9600003"}}`
for a power tower. The arguments are height first and seed second. Add the lowercase
`proof_sha256` of the sibling `Submission.lean` to the manifest.
Use `sha256sum Submission.lean` to obtain it.

In `Submission.lean`, import `Hillclimb` and prove the following
theorem for the exact bound you submitted. Replace the proof placeholder
with a complete Lean proof.

```lean
import Hillclimb

theorem hillclimb_upper :
    Hillclimb.IsUpperBound (Hillclimb.tower 4 9600003) := by
  -- Supply the proof here.
  sorry
```

The statement is defined in [Hillclimb.lean](lean/Hillclimb.lean). It covers
**all** coprime positive triples at the 1.5 quality threshold. A proof that
only excludes a finite interval does not qualify for the upper leaderboard.
Standard upper submissions use Lean 4.36.0, the pinned Mathlib revision, and
standard Lean axioms. The hosted checker supports the import closures of
`Mathlib.Data.Nat.Squarefree` and `Mathlib.Tactic`.

The checker elaborates the issue source in a resource-limited container
with the network disabled and no GitHub credentials. A separate container
runs the independent [con-leche comparator](https://github.com/leanprover/con-leche)
against a trusted statement generated from the decimal bound fields. The
publishing job receives the verified verdict and sanitized record fields.
The manifest is limited to 256 KB and Lean source to 950 KB. Elaboration has four minutes. Comparison
has four minutes for ordinary submissions and fifteen for the OpenAI
proof environment, which checks a substantially larger import closure.

The [OpenAI proof replay](https://github.com/Vilin97/abc-hillclimb/actions/workflows/check-oai.yml)
uses the same pinned comparator in export mode. It verifies the six
`EffectiveABC` theorems from digest-pinned exports of the original
proofs. [Export and independent verification details](https://math.mit.edu/~drew/abc/#effectiveabc)

To use the pinned upstream effective abc proof, put
`"environment":"openai-effective-abc"` alongside the upper bound in JSON.
This selects Lean 4.34.1 and the Mathlib revision used by the upstream proof.
The [OpenAI corollary example](examples/openai-effective-bound.lean) uses
the upstream logarithmic theorem at radical saving `1/3` to prove
`B(0.5) ≤ tow_4(9600003)`. The issue checker compares that corollary
against the same generated global statement used for other submissions.
