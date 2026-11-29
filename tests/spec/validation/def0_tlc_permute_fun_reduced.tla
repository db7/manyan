---- MODULE def0_tlc_permute_fun_reduced ----
\* ValidationTestSuite: Def0 with TlcPermuteFun, CHECK_DEADLOCK TRUE; the reduced model TLC is checked against.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>

x0(S) == { f \in [S -> S] : { f[u] : u \in S } = S }

x1 == x0({"S"})
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1 /= {[x2 \in {"Z"} |-> "Z"]}))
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
