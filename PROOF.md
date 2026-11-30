# Proof: binaryadd

## Specification

`run(add(A, B), S)`: S is the canonical binary form (no leading zeros, with [0] for zero) of val(A) + val(B).

## Proof

**Termination.** Each `ripple/4` step shortens at least one of the two lists. Once both are empty, it stops.

**Full-adder correctness.** For bits x, y and carry c: s = x⊕y⊕c, and c' = xy ∨ c(x⊕y), which is the majority function. Checking all 8 cases gives x + y + c = s + 2c'. By induction from the least significant bit, the sum of the processed prefixes is preserved, and the final carry is emitted as the top bit.

**Lemmas.** The `value_correct` lemma evaluates both sides independently. The output is canonical, addition is commutative, and the length is at most max(|A|, |B|) + 1.

**Determinism.** Cuts on the base cases; `head0/3` has disjoint heads.

## Lemmas (machine-checked on all 200 pairs)

- `value_correct`
- `canonical`
- `commutative`
- `length_bound`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
