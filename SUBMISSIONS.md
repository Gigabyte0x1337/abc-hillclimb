# Submission formats

Open an issue using the matching form. You can also use a blank issue with
the same fenced blocks. The bot closes checked issues. To correct a rejection,
edit the issue and reopen it if GitHub does not start a new run. Successful
entries are kept as dated records.

## Lower bound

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

Use a JSON block with `{"kind":"upper","bound":"123456789"}` for an
explicit integer. Use `{"kind":"upper","bound":{"height":4,"seed":"9600003"}}`
for a power tower. The arguments are height first and seed second.

In the separate `lean` block, import `Hillclimb` and prove the following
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
Inline Lean source is limited to 60 KB. Elaboration has four minutes. Comparison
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

### Longer Lean submissions

For source up to 950 KB, use a file already stored in this repository at
`proofs/<sha256>.lean`, where the filename is its lowercase SHA256 digest.
Pin the exact Git commit and the digest in the issue's JSON object. The
file can live on a proof-source branch.

```json
{"kind":"upper","bound":{"height":4,"seed":"136"},"environment":"openai-effective-abc","source":{"commit":"<40 hexadecimal digits>","sha256":"<64 hexadecimal digits>"}}
```

The linked file replaces the inline Lean block. The runner verifies the
digest before passing the file to the same isolated checker.
