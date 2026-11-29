---- MODULE finite_sets_is_finite_set_fun_set ----
\* ValidationTestSuite: FiniteSetsIsFiniteSet with FunSet, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS FiniteSets
VARIABLE
    x,
    y
vars == <<x, y>>
x0 == {"S"}
x1 == {"S"}
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = IsFiniteSet([x0 -> x1]))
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
