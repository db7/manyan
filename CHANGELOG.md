2026-12-01 0.20.2:

Passes tlaplus/ValidationTestSuite in TLC's place, and -symbolic's
fixes from its Apalache models.

- `-metadir` makes the directories it names that do not exist, as TLC
  does, where it failed with `cannot make`: tlaplus/ValidationTestSuite
  gives each run a directory under a `/tmp` its sandbox leaves empty

- A value with a string holding `"` prints on one line, as TLC's pretty
  printer, which cannot parse it, prints it (ToJson's output)
- `ToString` and `ToJson` print a record before the search, and a
  variable's in its state's invariants, as TLC 1.8.0 at 40a7882 does: the
  roadmap's and manual's difference no longer holds

- `-symbolic` checks a specification extending Bags with a variable or
  constant named as a `LET` definition of Bags', where it refused it
- `-symbolic` replays a `CHOOSE` no element satisfies with the element
  it chose, as Apalache's is then some element, where it reported a bug
- `-symbolic` refuses `STRING`, and an `UNCHANGED` of a variable already
  assigned, as Apalache does
- `-symbolic` checks `BagOfAll`, where it said it did not support it
- `-symbolic` reports the action invariant of a step before the state
  invariant of the state it reaches, as Apalache checks them; and
  `tests/symbolic_runner.py` names Apalache's violated invariant by its
  number among those of its level, where it counted all of them
- `tests/spec/validation` and `tests/symbolic/validation`, ported from
  tlaplus/ValidationTestSuite by `tests/validation_port.py`: the models
  that reach code the other tests do not, and one for each feature

2026-11-29 0.20.1:

TLC's -messagesAsErrors and -DTLA-Library, and properties through
operator arguments, as TLC expands them.

- `-messagesAsErrors CODES`, as TLC's (#42): the warnings of these TLC
  and SANY codes are errors, as TLC reports them; `ManyanOptions`
  gains `messages_as_errors`, after `gzip`
- `-DTLA-Library=DIRS`, as TLC's (#40): a module not beside the spec is
  looked for in each directory, in order, before the standard modules
- fixed (#41): a PROPERTY through a call of an operator parameter, an
  operator or a LAMBDA given as an argument, is expanded as TLC expands
  it, where Manyan said it could not handle the temporal formula

2026-11-29 0.20.0:

The oracle is TLC 1.8.0 at 40a7882, and `@` is what TLA⁺ says it is.

- the oracle is TLC 1.8.0 at 40a7882, every test blessed by it;
  `TLCGet("revision")` names that build
- fixed: in `[f EXCEPT ![d] = e]`, `@'` is `(f[d])'`, where it was `@`, in
  model checking, simulation and `-symbolic`; TLC still takes `@`
  (tlaplus#1521): a semantics test, as Apalache's verdict
- `-lint`, as SANY 40a7882: `@` is of the level of the function its
  clause updates, so `@'` of an action is a level error; `{<<@>> \in S}`
  is a set, not a filter; `@` as a declared or bound name, a label or a
  field was already a parse error. Upstream's 46 cases of `@` pass
- `ToString` and `ToJson` print a record as TLC's Java keeps it, as
  written, in the search; `CounterExample` as TLC builds it, its state
  first
- fixed: `s!Q(Small)`, `s` a variable, is refused as SANY refuses it,
  before its arguments are resolved
- tests of TLC's open bugs: an `EXCEPT` on a lazy function TLC ignores
  (tlaplus#1515), which Manyan applies; a liveness violation TLC missed
  (tlaplus#1523), which both report

2026-11-29 0.19.1:

- 0.19.0 on npm: its release skipped the WebAssembly package, as a test
  of it still expected a simulation without an error to report no states
  generated. The checker is 0.19.0's.

2026-11-29 0.19.0:

TLC's files and the options that keep them: Manyan writes, reads and
names its run's files as TLC's do, and keeps the states found there.

- `-dump FILE` (the states, as a trace prints them) and `-dump dot FILE`
  as TLC writes them: in its order, with stuttering steps, `-view` and
  `-difftrace` labels, the `ALIAS`, a failed state's steps, and the graph
  closed when there is no initial state
- `-dumpTrace tla FILE`, beside `json`; each format once, in the order
  given, after the `-postCondition`s, as TLC; it loads Integers, as TLC's
- `-metadir DIR`: the run's directory, named as TLC names it. The states
  found, their records and the steps liveness checks are mapped from
  files there, and the fingerprint set keeps its latest states in
  memory and the older ones in a sorted file, as TLC's `DiskFPSet`;
  `-fpmem` (ignored before) sets its share of the memory, of a Linux
  container's limit too. In a container without swap, PaxosCommit (1.32M
  states, 149 MB in memory) checks under 50 MB in 180 s and under 30 MB
  in 984 s, and is killed under 100 MB without `-metadir`. A temporal
  property's check stays in memory ([roadmap](docs/roadmap.md))
- `-checkpoint N`, `-recover DIR` and `-gzip`: a check goes on from a
  checkpoint, temporal properties' steps too, with any number of workers
- `ManyanOptions` gains `dump_text`, `dump_traces`, `metadir`, `fpmem`,
  `checkpoint`, `recover` and `gzip`, which move the fields after them;
  the Python binding follows. `postconditions` (`-postCondition`) are
  checked before the configuration's, as TLC's
- simulation: TLC's closing report (its progress line with the behaviors'
  lengths, the states generated and the seed) where TLC prints it;
  postconditions after an error and an unassigned successor; an
  instance's initial predicate named as TLC names it
- fixed: `-view` prints a VIEW's tuple as TLC; an instance's `LAMBDA`
  substituted for an action; `-fmt` keeps the arguments of an operator
  written as a name; `TLCGet("spec")`'s fields; concurrent runs in one
  `-metadir` or `states` no longer collide on the run's directory
- fuzzing: `fuzz-check` draws `-noGenerateSpecTE`, `-metadir` and
  `-gzip`; the runners keep a simulation's closing lines, but for their
  numbers, which after an error are TLC's worker's race
- the Python package checks TLA+ only: its temporal compiler moved to
  soasme/temporal-typing

2026-11-26 0.18.0:

A hardening release: the fixes for what a red-team pass and
tlaplus/model-checker-hardening found, and a fuzz harness that reaches
where those bugs were. Manyan at this release agrees with TLC on all 2000
entries of a model-checker-hardening pbt campaign.

- fixed, memory safety: buffer overflows, NULL dereferences, undefined
  behaviour and `-stack` bypasses in the core and `manyan-std.c`
- fixed, values: `EXCEPT` and `@` scoping, lazy empty sets and functions
  (`SYMMETRY`, set unions, comparisons), a record compared with a tuple or
  function in a set union fails as TLC's does
- fixed, liveness: `TRUE`, `FALSE`, `BOOLEAN` and `STRING` as action and
  fairness subscripts; `[]WF_v(A)`; `LET` in temporal formulas; `INSTANCE`d
  properties; temporal constants folded without hiding TLC's tautology
  and trivially-false checks; an error formatting cascade that took
  exponential time
- fixed, configuration: an invariant or property `LET ... IN e` whose
  definitions use a variable is checked on the states, as TLC bounds a
  `LET`'s level; a property part that is `FALSE` makes the spec trivially
  false, as TLC's
- fixed, simulation: a temporal counterexample prints the behavior kept,
  without what Init and Next print again
- fixed: parser, resolver, lexer and formatter edge cases; symbolic
  checker and typechecker bugs (#14, #15, #21, #26-#31, #39)
- fuzzing: `fuzz.py diff` draws lazy and mixed values, `EXCEPT` out of
  the domain, `AssertError` and small CONSTANT/SYMMETRY/TLCSet models; `live`
  draws `~`, `LET`, constants, keyword subscripts, nested fairness and `~>`
  and `INSTANCE`; new `make fuzz-typecheck`, `fuzz-sym` (`-symbolic` against
  the explicit search), `fuzz-fmt-oracle` and `fuzz-lint-oracle` (against
  SANY); `make sanitize` and `test-again` cover symbolic and typecheck;
  `tests/tla/Tableau.tla` models the temporal simplification

2026-11-24 0.17.0:

- `-lint` (`ManyanOptions.lint`): runs SANY's parsing, module resolution,
  semantic analysis, level checking, warnings and record-field lint without
  a `.cfg` file or model checking (exits 0 on success, 150 on error; 72
  tests verified against SANY and all 433 tlaplus/Examples modules,
  ~3.7 ms median)
- `-fmt` (`ManyanOptions.fmt`): formats a TLA⁺ module to standard output in
  one canonical 80-column layout without needing a `.cfg` file or imported
  modules, preserving preamble/postscript text, all `\*` and `(* ... *)`
  comments (including PlusCal and `@type` annotations), nested modules and
  TLAPS proofs (idempotent and SANY-valid across `tests/fmt` and all 433
  tlaplus/Examples modules, ~3.1 ms median)
- SANY semantic & level checking: full modular higher-order and `INSTANCE`
  level constraint checking, `LOCAL` placement, `RECURSIVE` definition
  sections and arity/primed-parameter rules, label scoping and parameter
  rules, `EXTENDS` symbol unification, `INSTANCE WITH` checks, function
  application arity, `@` outside `EXCEPT`, and built-in redefinition checks
- TLA⁺ models & fuzzing: added `tests/tla/LevelCheck.tla` (32,000 states)
  and `tests/tla/Fmt.tla` (3,926 states), both checked against TLC; added
  `make fuzz-lint` and `make fuzz-fmt` under sanitizers
- fixed: `(ENABLED A)'` evaluated `ENABLED A` in the current state instead
  of the next state in both explicit and `-symbolic` checking (#10); moving
  the next state into the current state on `'` also fixes nested `ENABLED`
  isolation, stateful thunk caching across `'`, `ENABLED` of action
  parameters in temporal formulas, and `-symbolic` refinement of partial
  next states and fair actions guarded by `(ENABLED A)'`

2026-11-23 0.16.1:

- Python: `manyan.check(spec, **options)` checks in Python's own process,
  through the library the wheel carries, its options `ManyanOptions`'
  by name; it gives what `manyan.run` gives. Not on Windows, whose wheel
  has no library
- Linux: a wheel for glibc (manylinux_2_17) and one for musl
  (musllinux_1_2, was 1_1), each with its library
- C API: `manyan_check` may be called again; each check is as the first
  in a process, and frees what the last made as it starts, so a result's
  values live until the next check, not until the process ends. An error,
  a parse error among them, returns its exit status where it exited
- `make lib` builds `libmanyan.so` (`.dylib` on macOS); `make test-again`
  checks every test twice in one process
- fixed: two copies from a null pointer of 0 bytes, which UBSan on Linux
  reports

2026-11-20 0.16.0:

- the oracle is TLC 1.8.0 at bc1b506, every test blessed by it
- `TLCGet` and `TLCSet` take every key TLC 1.8.0's do: named registers
  (`TLCSet("s:k", v)`, `TLCGet("s:k")`, read by `TLCGetOrDefault` too),
  `"all"` and `"all:named"`, `"spec"`, and `"stats"` of a search;
  `TLCGet("generated")` is defined during a search, as TLC counts it.
  TLC's own test-model/TLCSet.tla is a test
- an action of no definition is named `UnnamedAction` in
  `TLCGet("action")` and in the result's `actions`, where it was
  `Action`, as TLC names it; a trace still prints `<Action line ...>`
- fixed: an initial predicate seen through an instance that substitutes
  another variable for one of its own is unnamed, as TLC's: a simulation
  prints `<Initial predicate>`; two `[][Next]_v` conjuncts are an error
  after both subscripts are warned of, as TLC orders them
- states in less memory: a variable's value many states share is stored
  once, its parts when the whole does not pay; a state's record 32 -> 20
  bytes, a fingerprint's slot 8 -> 4; the store mapped with one worker as
  with several. Bench, peak MB: counters 68 -> 50, closure 13 -> 8,
  queue 16 -> 10; ElevatorSafetyLarge 65.6 -> 26.1 bytes a state
- liveness in less memory: each property's product dropped with it,
  steps and product nodes mapped, a value many states share decoded
  once; aba_asyn_byz 5.07 -> 3.98 GB, CoffeeCan3000Beans 5.54 -> 4.67
  GB. A filter over a record set or a product makes each element in
  turn: CoffeeCan at 1500 beans, safety 495 -> 160 MB
- full bench: four of the six models that held more than 4 GB print what
  TLC prints, ElevatorSafetyLarge's 59 million states among them; 177 of
  197 print what TLC prints. TLC does not finish the other two
- faster: the bench's liveness 0.18 -> 0.14 s, interning looked up by a
  value's fingerprint hash; `-symbolic` proves sums equal by their terms,
  compares `x \in lo..hi` with its bounds, restarts as Glucose and
  minimizes learned clauses as MiniSat: Paxos at length 7 81 -> 38 s,
  tests/symbolic's slowest 22 -> 0.7 s
- `make test` 96 -> 37 s; `make test-tla` 171 -> 129 s

2026-11-19 0.15.1:

- fixed: npm's `run()` and `npx manyan-wasm` threw "Unexpected end of
  JSON input" for `-version` or a usage error, where no check begins; the
  result is null there, as Python's `manyan.run` gives None

2026-11-19 0.15.0:

- full bench: every exhaustive-search model of tlaplus/Examples, each run
  capped at an hour (`make full-bench MAX_RUNTIME=all TIMEOUT=3600`): 173
  of 197 print what TLC prints, 27.6x as fast. A guarded run counts the
  pages macOS swapped or compressed toward its memory cap, and is killed
  with under 4 GB of disk left
- WebAssembly: a browser's stack holds a recursion deeper, 1,647 levels of
  one through arithmetic where 939 were: Binaryen inlines nothing into the
  evaluator, and arithmetic is computed in the call's frame
- fixed: a recursion of constant operators that kept more calls than the
  table had room for when it began, as one over about a thousand deep,
  hung; the table grows as a call is kept too
- `ManyanOptions.result`: what a check found, as values `manyan.h` reads:
  the first counterexample's states, actions and loop, what it violates,
  and the counts reported. `make test` checks it against the printed
  report on every test (tests/result.c)
- `-result FILE` writes that result in JSON, its values as Apalache's ITF
  writes them; Python's `manyan.run(args)` gives it as Python values
  (python/README.md)
- npm: `run()` resolves to `result` too, the result as JavaScript
  values (javascript/README.md); the playground shows a counterexample
  state by state, the variables each step changes marked, and a step's
  location selects its action in the module
- the site at soasme.github.io/manyan: docs/ as HTML pages, a home page
  (docs/index.md), and the playground at playground.html (`make site`)

2026-11-16 0.14.0:

- `pip install manyan`: wheels of the executable a release ships, for
  macOS, Linux and Windows, installed onto the PATH; `python -m manyan`
  runs it too
- `npm install @soasme/manyan`: Manyan compiled to WebAssembly, run on files in
  memory in a Worker, in a browser or Node.js; one worker, which prints
  what any number print. tests/spec gives the executable's output with it
  but for the tests that run a process (`make test-javascript`)
- a playground at soasme.github.io/manyan, built from main on each push
- where `long` is 32 bits, as in WebAssembly: an `ALIAS`'s `_format`
  index past an int is TLC's `IllegalFormatArgumentIndexException`, and
  the count of states generated passes 2^31

2026-11-16 0.13.0:

- etcd's raft trace validation gives TLC's output. CommunityModules'
  `FoldSeq`, `SelectInSeq`, `SelectInSubSeq`, `SelectLastInSeq`,
  `SelectLastInSubSeq`, `IsPrefix`, `FoldBag`, `FoldFunction` and
  `FoldFunctionOnSet` are computed in C, as TLC's Java; `manyan_apply`
  applies an operator argument in the C API. `TLCGet`'s counts in a
  temporal property's atoms are TLC's once it has expanded the state, and
  a finite counterexample found before a deadlocked state is reported in
  its place. Under `VIEW` or symmetry, the steps regenerated for a
  property's actions neither print nor stay in memory. An operator prints
  as `<Operator Name>`
- `Print` in the actions prints again where TLC generates a state's
  successors again: as its tableau checker meets the state anew in a
  temporal property's product, which the search now builds as it goes
  once the actions have printed, and as it rebuilds a counterexample
  from `Init`. A counterexample TLC finds while it expands a state stops
  the search there, as TLC. All 28 traces etcd's interaction tests log
  give TLC's output; `make etcd-bench` logs and checks them
- A definition a configuration puts in place of a name is computed again
  at each use of the name, as TLC, where it prints or draws; at startup,
  again for each module extending the name's. A constant definition of
  the root module is computed once inside an instance too: etcd's
  probe_and_replicate trace takes 3.5 s, from 44.5 s
- TLC's fingerprints, with its polynomial `-fp N` (the first by default,
  where TLC picks one at random): a temporal property's counterexample
  follows TLC's order of a state's successors, model checking draws as
  TLC does, and `TLCFP` gives TLC's value (`fp` in `ManyanOptions`).
  With the same `-fp`, all 900 random graphs of `tests/fuzz.py live`
  print TLC's counterexample, from 897
- Less memory a state: its steps are kept apart, and only for a temporal
  property, and a slot of the fingerprint set holds half the fingerprint,
  the state's record the rest. With one worker the records are mapped
  once and each fingerprint table on its own, unmapped when it grows,
  where malloc kept the blocks it freed. With more, workers put a new
  state's encoding in the store and write 8 bytes a successor, from 24.
  MCKVSSafetySmall holds 511 MB with one worker, from 798, and the search
  753 MB with four, from 1197
- A constant operator whose body loops, over a set or by recursion, is
  computed once for each list of arguments of one value each (Booleans,
  integers, strings, model values), where TLC computes it at each call:
  again where it prints, draws or reads the run, and with an argument
  that prints or fails evaluated as TLC does. A native of `manyan.h` that
  is not a function of its arguments calls `manyan_effect`. Huang's
  `DyadicRationals`, whose GCD is quadratic, checks in 9.5 s, from 36 s
  (TLC 34.6 s)
- `TLCEval` converts its value as TLC does: an interval to its elements,
  a tuple, record or `[x \in S |-> e]` to a function of its pairs, which
  fails as a function when applied outside its domain
- TLC's command lines: `-inv EXPR` and `-invlevel N` add an invariant,
  `-postCondition M!Op` a postcondition, and `-dumpTrace json FILE`
  writes the counterexample in TLC's JSON, as TLC's `_JsonTrace` does;
  `-noGenerateSpecTE`, `-teSpecOutDir`, `-lncheck` and `-h` are taken, so
  etcd's trace validation script runs. In the C API, `invariants`,
  `postconditions`, `dump_trace` and `no_te_spec` of `ManyanOptions`
- `DOMAIN` of a state of `Trace` is its variables' names, not an interval
  of numbers; a postcondition's records keep their order as written for
  `JsonSerialize` after a temporal property's counterexample too
- liveness with workers: the groups of a property's error models, one
  tableau each, are checked by the workers, then in order by the search
  where one is violated or a worker could not tell; a level of fewer
  batches than workers forks no more workers than it has batches. The
  quick bench's liveness 43% faster with 8 workers, SimpleAllocator 79%,
  MCAlternatingBit 73%, DijkstraMutex 37%
- An operator `F(a, b)` the configuration substitutes by a constant `C`
  without parameters (`F <- C`) applies `C`'s value to its arguments, as
  TLC: an operator table `C(2, 0) = 1` was taken whole, so a violated
  invariant could pass
- Under a `VIEW` or `SYMMETRY`, a fairness condition's action is evaluated
  on the steps to the successors themselves: it was evaluated on the step
  to the state kept for the successor's fingerprint, so a fair cycle could
  be missed and a violated property pass
- A filter `{x \in U : P}` of a `UNION` TLC keeps tests the elements of
  its sets in turn, duplicates too, as TLC: it tested them sorted, so the
  states counted, the counterexample and an error of `P` could differ
- Under a `VIEW` or `SYMMETRY`, workers keep the state one process keeps
  for a fingerprint, the first found: they kept the one a worker claimed
  first, so the trace, the invariant checked and the verdict could differ
  from one process's

2026-11-14 0.12.0:

- faster evaluation: Naturals' `<`, `\leq`, `>`, `\geq`, `+`, `-` and `*`
  of two integers are computed where they are called, and `x[k]` of a
  variable reads the state directly. refinement 7%, recursion 7%,
  counters 5% faster with one worker
- liveness with workers: the error models of a property are searched by
  the workers, then in order by the search where one is accepted or a
  worker could not tell. AllocatorImplementation twice as fast with 4
  workers
- liveness with workers: the workers evaluate the conditions a property's
  error models take on every edge, and those of the offers of the
  product's components, before the search takes them. ReadersWriters
  and MCLiveWriteThroughCache twice as fast with 4 workers,
  AllocatorImplementation 10% and TestGraphs 25% faster

2026-11-14 0.11.0:

- experimental: `-typecheck` checks a module's types as Apalache's
  `apalache-mc typecheck` (Snowcat) does: `@type` and `@typeAlias`
  annotations, inference with records, variants and rows, Apalache's
  messages and exit statuses. All 75 of Apalache 0.63.0's type checking
  tests give its outcome (tests/typecheck/apalache, ported by
  tests/apalache_port.py), and of all 62 annotated modules of
  tlaplus/Examples
- `-symbolic` makes Apalache's `Gen(n)` from the types `-typecheck` infers:
  Bug2973 and Bug3158 of Apalache's tests now run, and 182 of them give its
  outcome
- `-symbolic` refuses what Apalache refuses: a type error, a recursive
  operator or function, a set or `<<>>` of an open type, a `Repeat` of no
  literal count, a constant configured with a value not of its type, a
  set of sets of functions it would expand, a `LET` definition of an
  extended module named as a variable of the root, a disjunct that assigns
  other variables than its siblings; 33 more of Apalache's tests,
  those it refuses, give its outcome
- `-symbolic -max-error N` finds up to N violations told apart by the
  configuration's `VIEW`, as Apalache's `--max-error` with `--view`; its
  View, View2 and Test1305 tests give its count of errors
- `-symbolic` checks temporal properties under the specification's weak
  and strong fairness, as TLC does: a counterexample is a fair lasso, or
  one stuttering forever at its last state
- `-symbolic` checks `CONSTRAINT` and `ACTION_CONSTRAINT` as TLC does:
  a state outside them has its invariants checked but is not expanded
- `-symbolic` checks `ENABLED` in an invariant, a property or an action
  as TLC does; with a property under fairness, or constraints, a deadlock is TLC's, a state
  without a successor in any behavior, and a property is reported only
  once no invariant is violated and no state deadlocks
- `-symbolic` exits with TLC's 11 for a deadlock, and prints an invariant
  an initial state violates as TLC does
- `-symbolic` makes `Gen` of strings, uninterpreted types and variants,
  as Apalache does: a string the specification has or a fresh one
- `-symbolic` makes `Gen` in an operator whose parameters leave its type
  open, of the type each call instantiates
- a counterexample prints a state once where it moves only between the
  property's tableau nodes, as TLC does; it printed the state again, as
  an `<Initial predicate>` or a step to itself
- `tests/fuzz.py live` (`make fuzz-live`) checks random temporal
  properties of random state graphs under weak and strong fairness
  against TLC, with ten of its fingerprint polynomials, as the lasso TLC
  picks of several follows its fingerprints: of 900, on three seeds, all
  verdicts and 899 counterexamples are TLC's (before nested properties)
- `{x \in SUBSET S : P}` and `{f \in [D -> R] : P}` take each element in
  turn, as TLC does, keeping only those that pass, so `S` may have more
  than 24 elements and `[D -> R]` more than 100 million: Examples' SpanTreeTest5Nodes, a filter
  of the 2^32 sets of edges of five nodes, gives TLC's result (TLC 590 s,
  Manyan 168 s); it failed with an overflow
- a simulated counterexample that stutters at its end steps by no
  action in `CounterExample`, TLC's `UnnamedAction`, as TLC's simulator
  makes it
- a simulation checks the initial states' invariants as the search
  does, in the scratch arena: a record made there is written by `ToJson`
  in the order it was written, as TLC writes it
- an arena's memory is aligned for a 128-bit integer: `-generate`'s
  random order of a set's elements was stored misaligned (found by
  `make fuzz`)
- a simulated behavior's temporal properties are checked as TLC's
  simulator checks them (LiveCheck1): without its finite stuttering, on
  a product that steps on from the nodes new at each position only;
  `(x = 1) ~> (x = 2)` on a behavior that stays at `x = 1` is no
  violation then, as in TLC; with no fairness, its counterexample is
  the one TLC's search of that product (LiveCheck1) prints
- `tests/fuzz.py sim` runs a model that prints or asks one behavior
  only: TLC's worker goes on past an error until it is stopped, and what
  it prints then races
- a generated behavior's `Trace` writes each state's `_action` first in
  `ToJson`, as TLC's record of a state and its action holds it
- a counterexample's cycle ends with the step into its first state, as
  TLC's does; a move between that state's tableau nodes printed it twice,
  the last labelled `<Initial predicate>`
- `tests/fuzz.py live` checks nested temporal properties too; of 900 on
  three seeds, 896 counterexamples are TLC's
- `tests/tla/Tableau.tla` models the tableau: it accepts exactly the
  lassos a formula holds on, for the formulas of depth three over two
  predicates on every lasso of up to three states
- `[][]A` is `[]A` and `<><>A` is `<>A` in a temporal property, as TLC
  simplifies them: the counterexample to `<>[][]P` went around its cycle
  twice
- a temporal property whose negation has more than 64 eventualities
  `<>A` is checked right: their 65th shared the first's mark of being
  deferred, so a fair cycle that fulfils both at different states was
  missed. A tableau node defers `<>A` when it is among its next formulas
- an error evaluating fairness is the one TLC reports first: weak
  fairness's `ENABLED` is evaluated with the actions on each step, before
  strong fairness's on the state
- `UNION S` of an `S` with an element that is not a set fails as TLC's
  does, "some element of s is nonenumerable"
- the counterexample to `<>[][A]_v` takes a step that is not `A`, as
  TLC's does; it could stutter, a behavior that satisfies the property,
  and named no property violated
- the counterexample to a property under strong fairness goes through a
  component TLC's search finds first: TLC checks SF_v(A) as A eventually
  never enabled, then as A taken infinitely often, so it stutters where A
  is disabled when it can; and as TLC, the cycle starts where the search
  entered the component, not at its node nearest an initial state
- a counterexample's cycle is built as TLC builds it: a walk from its first
  state that takes an edge meeting a fairness condition as soon as it sees
  one, then the shortest way back; it went by a shortest path to each
  condition in turn, through some states again and again
- a counterexample under weak fairness whose action is never taken goes
  through a state where it is disabled, as TLC's does; it stuttered at a
  state where it was enabled, a behavior that is not fair
- a temporal property's actions are evaluated once for each edge of the
  state graph: Examples' AllocatorImplementation 1.34 → 0.99 s
- tests/tla/Liveness.tla models the search for a fair cycle: on every
  product graph of three nodes, under weak and strong fairness, it finds
  a component exactly when there is a fair cycle, and the cycle it prints
  is fair
- tests/tla/InitSlices.tla models how workers slice Init: every Init of
  choices three deep gives its states in one process's order, sliced to
  each depth, one slice or two at a time
- an initial state's invariants keep the values of operator arguments, as
  every other state's do: a recursive operator with an accumulator, in an
  invariant of 5552 initial states, 24.5 → 0.6 s
- `-workers N` evaluates a temporal property's actions on the edges in
  parallel before its check: AllocatorImplementation 0.75 → 0.52 s with 4
- `-workers N` computes the initial states in parallel too, merged in
  the order one process finds them: Examples' MCBakery, 655200 initial
  states, 1.33 → 0.73 s with 4 workers
- `-symbolic` folds `ApaFoldSet` over a set not yet known as Apalache
  encodes it, where its definition's recursion did not end: Apalache's
  FoldSetInInit test runs (191 give its verdict)
- `-symbolic` reads Apalache's `OVERRIDE_X` definitions, for a constant or
  operator `X` the configuration gives none, and refuses a cycle they
  make, as Apalache does (its ConfigUnsorted test)
- `-symbolic` keeps an `\E` of more than 64 bindings in `Next` as one
  action, as Apalache does, where it split it into an action for each
  binding as TLC does: Apalache's factorization test, an `\E` over
  `2..1000000` twice, takes 0.02 s where it ran out of memory; Apalache's
  tests run with `--tuning-options` now run too (190 give its verdict)
- the configuration's `_PERIODIC`, evaluated as TLC does at a
  simulation's last progress report, and `_RL_REWARD`, checked and, as TLC
  does without its reinforcement learning, ignored
- the configuration's `_POSSIBLE`, as TLC 1.8.0 checks it: each state
  or action predicate it names must hold in some state or step of the
  model, or the run fails after the search with the counts TLC prints
- TLCExt's `PickSuccessor` asks on standard input whether to take a step,
  as TLC does
- `-symbolic -run-dir DIR` writes each counterexample in Apalache's ITF,
  as Apalache's `--run-dir` does: `violation1.itf.json`, ... and
  `violation.itf.json`, each value by its type
- CommunityModules' `Json` is built in, with its serializers as TLC's
  override writes them: `ToJson`, `ToJsonArray`, `ToJsonObject`,
  `JsonSerialize`, `ndJsonSerialize`
- TLCExt's `Trace`: the behavior to the state evaluated, in a search, a
  simulation, and an `ALIAS` while the error trace is printed
- TLCExt's `TLCEvalDefinition`: the body of the root module's definition
  of that name, as written; `TLCDefer`: TRUE, its expression evaluated
  when a simulation picks the successor it was met for
- TLCExt's `CounterExample` and `ToTrace`: in a postcondition after an
  error, the behavior TLC reports, its steps with their actions, a
  lasso's step back, and the `ALIAS`'s states where TLC gives them
- With `-continue`, an invariant or action property found violated is
  followed by no check of the postconditions, as in TLC
- An assumption of a level above constant is SANY's level error; an
  error raised in one of TLC's evaluation methods (`TLCEvalDefinition`,
  `TLCCache`, ...) is wrapped in its Java method, as TLC wraps it
- With `-continue`, an error evaluating a step is reported as TLC
  reports it: an error in Next is followed by the state's deadlock, or
  reported again as TLC replays it; one in an invariant or action
  property again as an error of the step. A `CounterExample` is
  `[action, state]` and Naturals' Java methods are its own, as TLC sets
  up no trace spec; so is a successor left incomplete, and a finite
  counterexample
- A property `WF_v(A)` or `SF_v(A)` under the specification's fairness
  gives TLC's fair counterexample, not one stuttering where the
  specification's fairness rules it out
- A successor left incomplete is followed by no check of the
  postconditions, as in TLC; manyan crashed on one using `CounterExample`
- With `-difftrace` and an `ALIAS`, the alias's fields that are unchanged
  are left out, as TLC leaves them out, but an error evaluating it
- With `-continue`, an alias failing to print the behavior to a violated
  invariant or action property fails the check and the step, as in TLC
- With `-continue`, a constraint failing on a successor, or a successor
  TLC cannot fingerprint, is reported again as TLC replays the step
- With `-continue`, an error in Init is followed by the initial states'
  violations again, as TLC replays Init; an error in a property's tableau
  on a state stuttering is found where TLC's search finds it
- With `-view` and `-difftrace`, a state after another is printed as what
  changed, as TLC prints it; with `-continue`, an initial state violating
  an invariant shown as the view is followed by no blank line
- With `-continue`, a deadlock followed by a postcondition TLC cannot
  resolve, or by a finite counterexample, is reported as TLC reports it,
  then again as TLC replays the step; an error in Next is reported again
  as first found
- With `-continue`, a check whose behavior fails to rebuild is an error of
  the step, which TLC replays and which may fail again, as TLC reports it
- In a simulation, `Trace` in an `ALIAS` is the behavior to the state
  printed, as in TLC
- `RandomElement` of a set TLC cannot enumerate, or of functions from or
  to one, fails as TLC fails; `-generate` counts the set it draws a
  successor from first, as TLC does
- With `-continue`, a simulation's `CounterExample` past an initial
  state is empty, as TLC's simulator keeps no behavior for it then
- An error checking the temporal properties of a simulated behavior is
  the one TLC meets first, as in model checking: weak fairness's
  `ENABLED` on each step before strong fairness's on the state
- The product graph of a temporal property is built in TLC's order, and
  each node takes its successors in TLC's order: as TLC's table of a
  state's successors holds them, by fingerprint, for a node there when
  its state is expanded; the stuttering step first, then the actions',
  for one added later. Counterexamples TLC could not print, such as a
  lasso stuttering where TLC's walk leaves the root, are gone
- Properties TLC checks without a tableau, such as `[]<>A`, `<>[]P` or
  `WF_v(A)`, are checked as TLC checks them: each disjunct of the
  disjunctive normal form of the fairness and the negated properties is
  an error model, searched in turn on the state graph by the edges that
  keep its `<>[]` conditions, from the initial states and then from the
  targets of the other edges; the counterexample is the one TLC prints.
  So are properties with a tableau: the disjuncts with the same rest
  share one, and their error models are searched in turn on its product
  with the state graph, its promises fulfilled in the cycle
- `make fuzz-sim` also simulates with `-continue`
- `make fuzz-check` checks the models of tests/spec with random options,
  with Manyan (one or four workers) and with TLC

2026-11-12 0.10.0:

- experimental: `-symbolic` checks invariants and deadlock on behaviors of
  up to `-length` steps with a built-in SAT solver, as Apalache's
  `apalache-mc check` does, and replays each counterexample through the
  evaluator; `-cinit` chooses the constants the configuration leaves, as
  Apalache's `--cinit`, under the assumptions; an invariant with primes is
  an action invariant; Apalache's module is built in. 145 of Apalache
  0.63.0's own integration tests give its outcome (tests/symbolic/apalache,
  ported by tests/apalache_port.py), and the 46 models tlaplus/Examples
  checks with Apalache give its outcome, on average (geometric mean)
  hundreds of times as fast (docs/symbolic-bench.md)
- the test runners kill a run past a memory limit and run only as many at
  once as keep to half the machine's memory
- fix: a spec whose named instances grow the string table no longer
  crashes before any output (since 0.9.0; Paxos/MCPaxos, ewd998/EWD998ChanID)

2026-11-11 0.9.0:

- simulation: an alias whose _format Java cannot apply prints the behavior
  once (#1); a conjunct of Next that is no boolean is reported plainly, as
  TLC's TLCRuntimeException; TLCCache keeps a state's value in the state,
  an initial state's for every behavior from it
- no memory is lost once manyan_check returns: make sanitize checks it on
  Linux, and make sanitize-linux runs that in Docker; manyan_alloc gives a
  native memory that lives as values do

2026-11-10 0.8.0:

- renamed to Manyan (github.com/soasme/manyan): the command is manyan, the
  sources manyan.c, manyan.h, manyan-std.c and manyan-std.h, and the C API
  manyan_*, Manyan* and MANYAN_* in place of tpp_*, TPP* and TPP_*

2026-11-10 0.7.0:

- make full-bench checks tlaplus/Examples against TLC (docs/fullbench.md)
- tpp-std.c: the operators TLC computes in Java, on a public native API in
  tpp.h (tpp_define); CommunityModules' IOUtils, Json deserializers,
  Graphs, UndirectedGraphs, SequencesExt's SetToSeq and SVG (docs/std.md)
- action composition (\cdot, with -Dtlc2.tool.impl.Tool.cdot=true) and
  -Dk=v; fairness of the form <>[][A]_v and P => WF_v(A) with P constant
- under a VIEW, a property's actions are evaluated on the real steps; a
  property that is an instance's operator is named by the call
- the search drops what each quantifier's body and filter's test made
  (MCInnerSerial over 4 GB -> 0.47 GB), at 2-4% of the closure bench

2026-11-08 0.6.1:

- edge cases from tlaplus/Examples and TLC's own test models: instances,
  property splitting, ENABLED, configuration constants, tab columns,
  SUBSET and \subseteq, Bags, TLCGet and TLCSet, safety-like temporal
  properties, and TLC's message wherever a boolean, set or function is
  expected
- TLCExt: AssertError, AssertEq, TLCCache, TLCModelValue,
  TLCGetOrDefault, TLCNoOp, TLCGetAndSet; RealTime and Toolbox modules
- RandomSubset draws from up to 2^31 - 1 numbers without making the
  interval; Init draws on from the assumptions' generator
- a stored state takes one byte for a small number: half the memory for
  states of records (PaxosCommit 2.1 GB -> 1.1 GB)
- a state-level instance substitution is computed once per state
  (refinement bench 0.11 s -> 0.07 s)
- faster comparisons of sets and tuples, r.f, and standard operators
  through instances (Huang 66 s -> 43 s)
- computing initial states drops each candidate's garbage (MCBakery
  1.2 GB -> 0.4 GB)

2026-11-08 0.6.0:

- TLC 1.8.0 (d8fb231) is the oracle; every test is blessed by it, and
  tpp follows its messages, warnings, exit statuses, precedence, step
  labels, random draws and simulation
- ALIAS and POSTCONDITION

2026-11-07 0.5.1:

- make builds tpp profile-guided, 10 to 25% faster; make release removed
- builds without warnings under GCC 15
- examples/DieHard

2026-11-07 0.5.0:

- faster set operations, products, record and function sets, strings,
  constant sets and symmetry (partition 0.27 s -> 0.19 s, GameOfLife
  11.9 s -> 2.8 s, MCBakery 4.5 s -> 2.6 s)
- liveness checking takes 30% less memory and no longer leaks
- UNION S stays lazy as in TLC (MCDisruptor_MPMC now matches TLC)
- constant definitions and assumptions keep only their value
  (MCReachabilityTestAllGraphs 5 GB -> 3 MB)
- fixed: ENABLED recomputed constants, so a RandomElement could differ
- TLC's errors for infinite sets in states and fingerprint stack traces

2026-11-07 0.4.0:

- includes 0.3.0, never tagged
- -view, -userFile, -continue, -difftrace and -simulate file=FILE, also
  in the C API; -fp, -fpmem, -fpbits, -gzip and -cleanup are ignored
- random draws, TLCGet counters and simulation levels as TLC 2.19
- configuration checks, SANY's level rules and duplicate-definition
  warnings, as TLC and SANY
- edge cases from tlaplus/Examples and other public specs: lazy unions,
  recursive functions in actions, UNCHANGED through instances and
  parameters, VIEW with SYMMETRY, TLCSet("exit"), constant definitions
  as Init and Next
- tuples, sets, records, CASE arms and bound names of any number
- symmetry reduction 3x faster
- fixed undefined behavior found by the sanitizers on tlaplus/Examples
- tests/tla/Workers.tla models the parallel search

2026-11-06 0.2.0:

- -dump dot FILE, -nowarning; -metadir is ignored
- instances, the configuration, SYMMETRY and \A in actions as TLC treats
  them
- simulation checks temporal properties as TLC does
- Any, TLCSet, TLCGet
- more benchmarks: liveness, symmetry, partition, recursion, refinement

2026-11-06 0.1.0:

- first release: a TLA+ model checker that checks what TLC checks and
  prints what TLC 2.19 prints
- assumptions, invariants, action properties, deadlock and temporal
  properties under fairness; -workers N with one worker's output
- random simulation; TLC's error messages and exit statuses
- the C API (tpp.h)
- binaries for macOS, Linux and Windows (Cygwin; delete the bundled
  cygwin1.dll inside a Cygwin shell)
