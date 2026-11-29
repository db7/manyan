---- MODULE instance_named_in_folder_bool_true ----
\* ValidationTestSuite: InstanceNamedInFolder with BoolTrue, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156 -DTLA-Library=x2
VARIABLE
    x,
    y
vars == <<x, y>>
x3 == INSTANCE TLC_x1
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = x3!x0)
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
