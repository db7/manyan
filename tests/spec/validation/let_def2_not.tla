---- MODULE let_def2_not ----
\* ValidationTestSuite: LetDef2 with Not, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>
x2(def_arg) == def_arg
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (
    LET
        x0(x1(_)) == x1(~x)
    IN x0(x2)))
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
