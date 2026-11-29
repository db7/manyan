---- MODULE unchanged_variable ----
\* ValidationTestSuite: Unchanged with Variable, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Str;
    x0,
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Str, Bool, Bool>>;
vars == <<x0, x, y>>
Init == ((x0 = "S") /\ (x = TRUE)) /\ (y = TRUE)
Next == (UNCHANGED x0) /\ (((x' = ~x) /\ (y' = x)) /\ (UNCHANGED x0))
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
