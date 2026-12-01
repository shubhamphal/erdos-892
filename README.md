# Erdős Problem #892 (Part ii) — Lean 4 Proof

Unconditional, formally verified Lean 4 proof of **Erdős Problem #892 (Part ii)**
(Erdős–Sárközy–Szemerédi 1970, p. 42; Erdős 1980, p. 101; 1998;
[erdosproblems.com/892](https://www.erdosproblems.com/892)), establishing the stronger universal
constant $C = 16{,}384$, together with a standalone LaTeX exposition.

## Main Results

Let $b_0 < b_1 < \cdots$ be a strictly increasing sequence of positive integers with no
nontrivial relation $\gcd(b_i, b_j) = b_r$ (i.e. none with $b_i \nmid b_j$ and $b_j \nmid b_i$,
equivalently none with $i, j, r$ pairwise distinct). We prove:

1. **`Erdos892.erdos_892.parts.ii`**: There exist a strictly increasing primitive sequence
   $a_0 < a_1 < \cdots$ of positive integers (no term divides another) and $c \in \mathbb{N}$
   such that $a_n < c \, b_n$ for all $n$.
2. **`Erdos892.erdos_892_part2_uniform`**: One may always take $1 < a_n \le 16384 \, b_n$ for all
   $n$, with universal constant $16384$ independent of $(b_n)$.
3. **`Erdos892.erdos_892_part2_quasi_primitive`**: Equivalent uniform bound under the
   pairwise-distinct-index hypothesis $i \ne j, i \ne r, j \ne r \implies \gcd(b_i, b_j) \ne b_r$.
4. **`Erdos892.noNontrivialGcd_iff_pairwise_ne`**: Equivalence of both formulations for strictly
   increasing sequences.

All theorems depend strictly on `[propext, Classical.choice, Quot.sound]` (`0` `sorry`, `0` custom
axioms, `0` `native_decide`, `0` `maxHeartbeats` overrides).

## Repository Layout

- `Challenge.lean` — small human-auditable statement module (Mathlib imports only).
- `Solution.lean` — connects `Challenge.lean` to the proved declarations in `Erdos892.lean`.
- `Erdos892.lean` — complete self-contained Lean 4 proof (2,961 lines).
- `paper/erdos_892.tex`, `paper/erdos_892.pdf` — standalone 20-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification.
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification & Palomar Submission

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
