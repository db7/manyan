---- MODULE except2_fun_tuple_constant ----
\* ValidationTestSuite: Except2FunTuple with Constant, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
CONSTANT
    x1
VARIABLE
    x,
    y
vars == <<x, y>>
x0 == <<"S", "S">>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((([[x2 \in {x1} |-> TRUE] EXCEPT ![x1[1], x1[2]] = FALSE])[x1]) = FALSE))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
CONSTANT
    x1 <- x0

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
