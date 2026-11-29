---- MODULE record_let_def_fun_recursive_reduced ----
\* ValidationTestSuite: Record with LetDefFunRecursive, CHECK_DEADLOCK TRUE; the reduced model TLC is checked against.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>
x0[arg \in BOOLEAN] == "S"
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ([field0 |-> x0] /= [field0 |-> [x1 \in {TRUE} |-> "Z"]]))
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
