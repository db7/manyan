---- MODULE cross2_cross2 ----
\* ValidationTestSuite: Cross2 with Cross2, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>
x0 == {"S"}
x1 == {"S"}
x2 == {"S"}
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (((x0 \X x1) \X x2) /= {<<<<"Z", "Z">>, "Z">>}))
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
