# binaryadd

Ripple-carry binary adder

Adds two binary numbers given as bit lists (most significant bit first) with a ripple-carry full adder. This is the circuit that pl2q builds from reversible gates.

Based on: pl2q (reversible arithmetic), mnns, computerhistory

## Usage

```prolog
?- consult('binaryadd.pl').

?- run(add([0],[0]), Out).
Out = [0].

?- run(add([1],[1]), Out).
Out = [1,0].

?- run(add([1,1,1],[1]), Out).
Out = [1,0,0,0].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `binaryadd.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
