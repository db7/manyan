---- MODULE variable_num_range ----
\* ValidationTestSuite: Variable with NumRange, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS Naturals
VARIABLE
    x0,
    x,
    y
vars == <<x0, x, y>>
Init == ((x0 = {1}) /\ (x = TRUE)) /\ (y = TRUE)
Next == ((x' = ~x) /\ (y' = x)) /\ (x0' = (0..1))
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
