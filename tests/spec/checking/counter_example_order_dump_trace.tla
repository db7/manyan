---- MODULE counter_example_order_dump_trace ----
\* With -dumpTrace, TLC's trace module names CounterExample.state first:
\* Print sorts its fields, state first, where ToString and the written
\* file have them as TLC builds the record, action first, but in
\* the configuration's postconditions of a run that sets up a trace spec.
\* options: -dumpTrace json trace.json
EXTENDS Naturals, TLC, TLCExt
VARIABLE x
Init == x = 0
Next == x' = (x + 1) % 3
Spec == Init /\ [][Next]_x
Inv == x < 1
Post == LET c == CounterExample IN PrintT(DOMAIN c) /\ PrintT(c) /\ PrintT(ToString(c))
====
SPECIFICATION Spec
INVARIANT Inv
POSTCONDITION Post
