---- MODULE tlc_sort_seq_tlc_eval ----
\* ValidationTestSuite: TlcSortSeq with TlcEval, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS TLC, Sequences, Naturals
VARIABLE
    x,
    y
vars == <<x, y>>
x0(u, v) == Len(u) <= Len(v)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (SortSeq(TLCEval(<<"S">>), x0) /= <<"Z">>))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
