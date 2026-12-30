# When one deletion fails for generalized Sidon sets

Partial formalization: the Lean file proves the hitting criterion and the main structural and deletion lemmas; the paper's numbered Theorems 1 (in full), 2 and 3 are only partly formalized or not formalized.

Fix a sum `s` with `g + 1` unordered representations (a diagonal counted once), `k` marks without a partner at `s`, and every positive difference occurring at most `b = 2g + 1 - k` times. Lean 4 proofs of:

- `criterion`: the hitting criterion: `B ⊆ A` has at most `g` representations of every sum if and only if every sum with more than `g` representations in `A` has a representative outside `B`.
- `two_suffice`: deleting one core mark and one exterior mark always works, and removes exactly two marks.
- `cap_two`: at difference cap two (`b = 2`) one deletion always suffices; the optimum in the whole parent is attained by erasing one mark, and no larger admissible subset exists.
- `midpoint`: if `s/2` is in `A`, one deletion always suffices.
- `dichotomy`: if one deletion fails with `b + 1 < 2k`, then `k = g`, `b = k + 1`, `|A| = 3k + 2`, there is no midpoint, and the excessive sums are exactly `s, t, u` with complementary core supports.
- `optimal_pairs`: the criterion for a pair of deletions to be optimal when there are two complementary rows.

What the Lean does not prove (written arguments with the finite checks of the manuscript):

- Theorem 1 in full: the bound `L <= 3` on the other excessive sums, the failure counts (`C(f,2) - L C(k+1,2)` largest subsets retaining all of `O`, and `k f` others), the packaging of `alpha_g(A) = |A| - 2`, and case (2) (`L = 3`, `2k - 1 <= b <= 2k + 1`; Lean has only the lower bound `b >= 2k - 1` as `third_forces`). `dichotomy` states the `L = 2` alternative only under `b + 1 < 2k`.
- Theorem 2: the complete classification at `k = 2` (two families up to translation, reflection and scaling, 21 largest subsets of size six, nine retaining both exterior marks).
- Theorem 3: the infinite construction for every `k >= 2` (`3k + 2` marks, `alpha_k(A) = 3k`, `(k+1)(3k+1)` largest subsets) and the span bounds `9k - O(sqrt k) <= l(k) <= (13.17 + o(1)) k`.
- The existence question with three other excessive sums for `k >= 3`, and the unrestricted Sárközy–Sós order, stay open.

## Prior work

The earlier paper *Optimal generalized Sidon subsets of nearly symmetric integer sets* (Zenodo 10.5281/zenodo.25131730) treats a central excess `m >= 2`, proves that `m` deletions suffice, settles `k = 1` also at `m = 1`, and gives the first example of Theorem 2. The earlier computation *One deletion suffices if the midpoint is present* found both exceptions and their reflections through span 18. The one-exterior statement also follows from the earlier extension theorem (Zenodo 10.5281/zenodo.25128825). The general extraction question is Sárközy–Sós Problem 6.3; Forey–Fresán–Kowalski select one mark per noncentral reflection pair for symmetric Sidon sets; Gupta–O'Bryant study minimum diameters in a different high-multiplicity regime; McDiarmid's bounded differences inequality is used in the construction.

## Files

- `Challenge.lean` - definitions (`fiber`, `half`, `starts`) and the six statements (with deliberate `sorry`).
- `Solution.lean` - the proofs; the source file of the paper's Lean development.
- `comparator.json`, `formalization.yaml`, `lean-toolchain`, `lakefile.toml`,
  `lake-manifest.json`, `LICENSE` (Apache-2.0).

## How to check

    lake build Challenge Solution

`#print axioms` reports only `propext`, `Classical.choice`, `Quot.sound`.

## Authorship and disclosure

The proofs and their Lean formalization were produced by OpenAI Codex (GPT-6), directed by
Jamar Johnson (GitHub alchemist2014), 2026-12-12.
The author directed the work; the Lean build and the axioms were checked by automated tools.
Correctness rests on the Lean kernel check, not on the model.

Paper: https://alchemist2014.github.io/papers/when-one-deletion-fails-for-generalized-sidon-sets/ (DOI: https://doi.org/10.5281/zenodo.25132458)
