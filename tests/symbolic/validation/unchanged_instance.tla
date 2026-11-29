---- MODULE unchanged_instance ----
\* ValidationTestSuite: Unchanged with Instance, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Str;
x0 == "S"
INSTANCE Apalache_x2
Init == (x = TRUE) /\ (y = TRUE)
Next == ((x' = ~x) /\ (y' = x)) /\ (UNCHANGED x1)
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
