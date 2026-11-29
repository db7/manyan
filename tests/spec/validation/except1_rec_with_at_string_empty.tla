---- MODULE except1_rec_with_at_string_empty ----
\* ValidationTestSuite: Except1RecWithAt with StringEmpty, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((([[field0 |-> "Z"] EXCEPT !.field0 = 
    IF ("" = @)
    THEN @
    ELSE ""]).field0) /= ""))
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
