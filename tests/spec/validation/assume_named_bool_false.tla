---- MODULE assume_named_bool_false ----
\* ValidationTestSuite: AssumeNamed with BoolFalse, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>
ASSUME x0 == FALSE
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = x)
Spec == Init /\ [][Next]_vars
Inv == TRUE = TRUE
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
