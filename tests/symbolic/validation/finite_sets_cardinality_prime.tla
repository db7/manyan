---- MODULE finite_sets_cardinality_prime ----
\* ValidationTestSuite: FiniteSetsCardinality with Prime, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS FiniteSets
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (Cardinality({"S"}') /= 1))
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
