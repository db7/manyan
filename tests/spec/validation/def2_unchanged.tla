---- MODULE def2_unchanged ----
\* ValidationTestSuite: Def2 with Unchanged, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>
x1(def_arg) == def_arg
x0(def_arg(_)) == def_arg(UNCHANGED "S")
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = x0(x1))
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
