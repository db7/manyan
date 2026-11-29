---- MODULE tlc_extend_fun_tlc_singleton_fun ----
\* ValidationTestSuite: TlcExtendFun with TlcSingletonFun, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS TLC
VARIABLE
    x,
    y
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((("S" :> "S") @@ [x0 \in {"Z"} |-> "Z"]) /= [x1 \in {"Z"} |-> "Z"]))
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
