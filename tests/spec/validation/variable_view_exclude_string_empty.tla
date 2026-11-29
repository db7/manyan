---- MODULE variable_view_exclude_string_empty ----
\* ValidationTestSuite: VariableViewExclude with StringEmpty, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x0,
    x,
    y
vars == <<x0, x, y>>
x1 == <<x, y>>
Init == ((x0 = "Z") /\ (x = TRUE)) /\ (y = TRUE)
Next == ((x' = ~x) /\ (y' = x)) /\ (x0' = "")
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

VIEW
    x1
