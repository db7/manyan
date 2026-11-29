---- MODULE record_set1 ----
\* ValidationTestSuite: Record with Set1, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ([field0 |-> {x0 \in 
    LET
        \* @type: Set(Str);
        x1 == {"Z"}
    IN x1 : TRUE}] /= [field0 |-> {"Z"}]))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
