# abc-hillclimb

Raise the lower bound or lower the upper bound on **B(0.5)**, the largest
`c` for coprime positive integers `a + b = c` with
`c² ≥ rad(abc)³`. Here rad is the product of the distinct prime factors.
Equality cannot occur since the radical is squarefree and greater than 1,
so the quality threshold is equivalently `log(c) / log(rad(abc)) > 1.5`.

[Submit a triple](https://github.com/Vilin97/abc-hillclimb/issues/new?template=lower.yml) · [Submit a Lean upper bound](https://github.com/Vilin97/abc-hillclimb/issues/new?template=upper.yml) · [Checker runs](https://github.com/Vilin97/abc-hillclimb/actions)

## Standings

**Current bracket** · `215580409493697049516355837 ≤ B(0.5) ≤ tow_3(1689500753429460233903008012917997394)`

**Exact gap ratio U/L** · `tow_3(1689500753429460233903008012917997394) / 215580409493697049516355837`

Updated 15 December 2026 at 23:47 UTC. [Machine-readable history](history.json)

![Lower and upper bounds over time on a shared iterated-log scale](bounds.svg)

| Accepted (UTC) | Side | New bound | GitHub account or historical credit | Issue or source |
| --- | --- | --- | --- | --- |
| 2026-12-15 23:47:47 | Upper | `tow_3(1689500753429460233903008012917997394)` | @Gigabyte0x1337 | [#11](https://github.com/Vilin97/abc-hillclimb/issues/11) |
| 2026-12-15 01:29:08 | Upper | `tow_4(121)` | @Vilin97 | [#10](https://github.com/Vilin97/abc-hillclimb/issues/10) |
| 2026-12-15 01:17:04 | Upper | `tow_4(123)` | @Vilin97 | [#9](https://github.com/Vilin97/abc-hillclimb/issues/9) |
| 2026-12-15 01:06:15 | Upper | `tow_4(124)` | @Vilin97 | [#8](https://github.com/Vilin97/abc-hillclimb/issues/8) |
| 2026-12-15 00:58:01 | Upper | `tow_4(127)` | @Vilin97 | [#7](https://github.com/Vilin97/abc-hillclimb/issues/7) |
| 2026-12-15 00:47:45 | Upper | `tow_4(128)` | @Vilin97 | [#6](https://github.com/Vilin97/abc-hillclimb/issues/6) |
| 2026-12-15 00:29:57 | Upper | `tow_4(131)` | @Vilin97 | [#5](https://github.com/Vilin97/abc-hillclimb/issues/5) |
| 2026-12-15 00:25:17 | Upper | `tow_4(132)` | @Vilin97 | [#4](https://github.com/Vilin97/abc-hillclimb/issues/4) |
| 2026-12-14 17:46:53 | Upper | `tow_4(9600003)` | @Vilin97 | [#2](https://github.com/Vilin97/abc-hillclimb/issues/2) |
| 2026-12-14 17:16:01 | Lower | `215580409493697049516355837` | @Vilin97 | [#1](https://github.com/Vilin97/abc-hillclimb/issues/1) |
| 2026-12-13 05:00:00 | Upper | `tow_6(3000000000000000)` | OpenAI | [Source](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L2388-L2409) |
| 2026-12-13 05:00:00 | Lower | `613474845886230468750` | Abderrahmane Nitaj | [Source](https://nitaj.users.lmno.cnrs.fr/abc.html) |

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
