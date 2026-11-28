# Roadmap

Manyan aims to be the TLC people run every day. It should give the same answers
and the same output, start instantly, need nothing installed, and be easy to
embed. It is not a new model checker with its own semantics, a proof checker
(TLAPS) or a symbolic one (Apalache).

The goals come in order. A later goal never costs an earlier one.

## 1. Same as TLC

Every other goal relies on people trusting a result from Manyan as much as one
from TLC.

- Run the specs of [tlaplus/Examples](https://github.com/tlaplus/Examples)
  against TLC (`make full-bench`), and publish how many give identical
  output ([full benchmark](fullbench.md)). Each spec that differs becomes a test in
  `tests/spec` and then a fix. The goal is all of them.
- The gaps the [manual](manual.md#limitations) lists by decision are
  left, each for the reason it gives; one is reopened when a
  specification needs it. Its known gaps are to be closed. The order of `Print` output in a simulation
  that stops early is TLC's threads' timing.
- Open, found by the fuzzers and not yet closed:
  - With `-dumpTrace`, a spec's own `POSTCONDITION` that prints
    `CounterExample` shows TLC's record `state` first, as TLC builds it,
    where Manyan prints it sorted, `action` first (the manual's
    limitation). Closing it means keeping a record in the order it was
    built until a field of it is read, as TLC normalizes then. It is
    most of what `fuzz-check` and `fuzz-sim` still report.
  - Where an error stops a simulation, TLC's counts of states and
    behaviors are its worker's: it runs on until the error stops it, so
    they vary from run to run (151, 141, 142 states). Manyan's are those
    at the error. The runners keep the lines, but for their numbers.
  - With `-seed 440 -depth 26 num=1`, `liveness/counter_example_box_action`
    draws 2, 3, 1 where TLC draws 2, 1, 3 (`-generate`) and 2, 1, 2
    (`-simulate`), as in 0.18.0.
  - `-lint` of `s!Op(...)` with `s` a variable reports `Op`'s arity
    where SANY first reports that it cannot take a subexpression of `s`
    (as in 0.18.0).
- Follow new TLC releases. For each one, re-pin
  the oracle and re-bless the tests that changed.
- Give TLC's counterexample to a temporal property. Of 1500 random graphs
  `tests/fuzz.py live` makes on five seeds, each checked with the same
  random `-fp`, all print what TLC prints: Manyan orders a state's
  successors as TLC's table of them does, by TLC's fingerprints, checks
  the properties as TLC does, by its possible error models, and builds
  TLC's tableau of particles. A simulation searches its behavior as
  TLC's `LiveCheck1` does, and prints the lasso it finds where TLC
  prints the behavior's first states.
- Check Manyan against the semantics of TLA⁺, not only TLC: `make
  fuzz-prove` asks TLAPS to prove the value Manyan prints, `make
  fuzz-ref` compares it with `lean/`, a reference semantics in Lean 4,
  and `make fuzz-model` Manyan's verdicts, counts and traces; `lean/`
  proves that its computable oracle agrees with the classical one. Next:
  a proof that its evaluator respects `=` for values it keeps
  unevaluated (it is proved for the rest; `make fuzz-ref` tests it with
  twins of each expression written otherwise).
- Model more of Manyan's algorithms in `tests/tla`, such as symmetry, and
  fuzz what the models cannot reach. The parallel search, the slicing of
  Init, the search for a fair cycle, the tableau, level checking and
  canonical formatting have models.

## 2. Fast where TLC is slow

- Most specs are small or medium and get checked again after every edit.
  They should finish in milliseconds, fast enough to check on save, in a
  pre-commit hook or in CI.
- Large models should fit in less memory per state, and state spaces
  larger than RAM should check at disk speed. `-metadir` (after 0.18.0)
  maps the store of states, their records and the steps liveness checks
  from files, and keeps the fingerprint set as TLC's `DiskFPSet` does:
  the latest states and their fingerprints in `-fpmem`'s share of the
  memory, the older ones in a sorted file, one block read for a lookup
  the table misses. In a Linux container without swap, PaxosCommit
  (1.32M states, 149 MB in memory) is killed under 100 MB without
  `-metadir`; with it, it checks under 100 MB in 55 s, as fast as
  without a cap, under 50 MB in 180 s (506 s before the fingerprint
  file) and under 30 MB in 984 s (killed after 46 minutes before).
  What stays in memory:
  - The check of a temporal property: of 810K states, a check of
    `[]<>P` under fairness takes 300 MB more than the safety check's
    33 MB, and is killed under 200 MB with `-metadir` or without: the
    steps, now in files, are some 40 MB of it. The rest is per state: its decoded value, the product with the tableau, its
    successors' fingerprints and atoms, and the cache of atoms. TLC's
    `DiskGraph` keeps the product in files, with an in-memory table
    from fingerprint to file offset. This is the next step.
  - Every state found is kept, encoded, for traces and liveness. TLC
    keeps only the states still to expand (`DiskStateQueue`), and for a
    trace a file of each state's fingerprint and predecessor
    (`TLCTrace`), from which it computes the states again.
  - Up to 2^29 states: the fingerprint set's slots are 30 bits.
  - Each spill rewrites the whole file, as TLC's does, so a table far
    smaller than the states costs time quadratic in them.
- Checking should scale with cores, liveness checking included.
- Before any speedup is kept, `docs/benchmark.md` must show it and show no
  regression elsewhere.

## 3. Embeddable

- Make `manyan.h` a stable C API: load a spec, check it, and walk the result
  without parsing printed text.
- Ship it where people install their tools: the executable on PyPI, a
  WebAssembly build on npm. Done in 0.14.0.
- Build bindings on that API: Python first, then an editor or language
  server integration.
- A browser playground, where anyone can paste a spec and check it with
  nothing installed. Done in 0.14.0.

## Next: 0.20.0

0.19.0 wrote, read and named TLC's files: `-dump`, `-dumpTrace tla`,
`-metadir` with a fingerprint set on disk as TLC's, `-checkpoint`,
`-recover` and `-gzip`, and a simulation's closing report as TLC's.

1. **Liveness on every core.** A property of state atoms alone is
   checked on one process, where forking the workers costs more than
   they save ([optimizations](optimizations.md)). Make more workers
   check it faster, its output unchanged.

## What stays

- The core language in one C file and one header, and the operators TLC
  computes in Java in another pair, on the core's API; no dependencies.
- Every expected output comes from TLC, unless TLA⁺'s semantics says
  TLC's verdict is wrong: then the semantics wins, and the manual says
  where. How a result is printed stays TLC's.
- With any number of workers, the output is identical to a one-worker run.
- An improvement over TLC that changes the output, such as a clearer error
  message, is opt-in. The default output stays TLC's.
