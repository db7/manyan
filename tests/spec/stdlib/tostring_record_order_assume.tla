---- MODULE tostring_record_order_assume ----
\* ToString and ToJson print a record as written before the search too (an
\* ASSUME, a constant-level invariant), and a variable's record as written
\* in its state's invariants, its fields read or not.
EXTENDS Naturals, TLC, Json
VARIABLE x
K == [b |-> 1, a |-> 2]
ASSUME PrintT(<<"assume", [b |-> 1, a |-> 2], ToString([b |-> 1, a |-> 2]), ToJson(K)>>)
ASSUME LET r == [b |-> 1, a |-> 2] IN r.a = 2 /\ PrintT(<<"read", ToString(r), ToString([r EXCEPT !.b = 3])>>)
ASSUME \A r \in [b : {1}, a : {2}] : PrintT(<<"rcdset", ToString(r)>>)
CInv == PrintT(<<"cinv", ToString([b |-> 1, a |-> 2])>>)
Init == x = [q |-> 1, p |-> 2]
Next == x.q < 2 /\ x' = [q |-> x.q + 1, p |-> 2]
Inv == x.p = 2 /\ PrintT(<<"inv", ToString(x), ToJson(x)>>)
====
INIT Init
NEXT Next
INVARIANT CInv
INVARIANT Inv
