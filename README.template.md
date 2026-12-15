# abc-hillclimb

Raise the lower bound or lower the upper bound on **B(0.5)**, the largest
`c` for coprime positive integers `a + b = c` with
`c² ≥ rad(abc)³`. Here rad is the product of the distinct prime factors.
Equality cannot occur since the radical is squarefree and greater than 1,
so the quality threshold is equivalently `log(c) / log(rad(abc)) > 1.5`.

[Submit a triple](https://github.com/Vilin97/abc-hillclimb/issues/new?template=lower.yml) · [Submit a Lean upper bound](https://github.com/Vilin97/abc-hillclimb/issues/new?template=upper.yml) · [Checker runs](https://github.com/Vilin97/abc-hillclimb/actions)

<!-- standings -->

## How to enter

- **Raise the lower bound.** Link to a public manifest containing decimal strings `a`, `b`, and `c`. Include
  the prime factorization of each term when trial division is insufficient.
  A recursive Lucas certificate can prove primes above the trial-division
  verifier's range. See [the submission formats](SUBMISSIONS.md).
- **Lower the upper bound.** Link to a public manifest naming an integer or symbolic power tower
  and a sibling Lean proof of the exact global inequality. The checker generates
  the trusted statement from the submitted bound. See
  [the Lean statement and submission format](SUBMISSIONS.md#upper-bound).

GitHub Actions check opened, edited, and reopened submissions. An accepted
record updates the ledger, graph, and README and receives a verdict on
the issue. Checked issues close automatically. Dates in the leaderboard are UTC. The initial entries show the
best published lower bound we found through 13 December 2026 and the
effective upper bound in OpenAI's Theorem A. These historical entries
link directly to their sources.

The chart uses a shared iterated base-two logarithm scale. Its vertical
distance measures separation on that scale. The exact score is the ratio
`U/L` above. It decreases whenever a record is accepted.
