---- MODULE tostring_record_order ----
\* ToString and ToJson print a record as TLC's Java keeps it, as written,
\* where Print sorts its fields; a constant TLC computes before the search
\* is sorted, and EXCEPT keeps the order it updates. In the search: before it
\* Manyan sorts them (docs/roadmap.md).
EXTENDS Naturals, Sequences, TLC, Json
VARIABLE x
X == [a |-> 0]
K == [b |-> 1, a |-> 2]
F(n) == [b |-> n, a |-> 2]
Init == x = 0
Next == x' = x
Inv == /\ x = 0
       /\ PrintT([b |-> 1, a |-> 2])
       /\ PrintT(<<"lit", ToString([b |-> 1, a |-> 2]), ToJson([b |-> 1, a |-> 2])>>)
       /\ PrintT(<<"const", ToString(K), ToJson(K)>>)
       /\ PrintT(<<"op", ToString(F(1))>>)
       /\ PrintT(<<"set", ToString({[b |-> 1, a |-> 2]})>>)
       /\ PrintT(<<"except", ToString([[b |-> 1, a |-> 2] EXCEPT !.b = 3]), ToJson([F(1) EXCEPT !.a = 4])>>)
       /\ PrintT(<<"seq", ToString(<<[b |-> 1, a |-> 2]>> \o <<>>)>>)
       /\ PrintT(<<"fcn", ToString([i \in {1} |-> [b |-> i, a |-> 2]][1])>>)
====
INIT Init
NEXT Next
INVARIANT Inv
