---- MODULE choose_bool_false ----
\* ValidationTestSuite: Choose with BoolFalse, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((
    CHOOSE x0 \in 
        LET
            \* @type: Set(Str);
            x1 == {"Z"}
        IN x1 : FALSE) /= "Z"))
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
