---- MODULE extends_constant ----
\* ValidationTestSuite: Extends with Constant, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Apalache_x3
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x2 /= "Z"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
CONSTANT
    x1 <- x0

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
