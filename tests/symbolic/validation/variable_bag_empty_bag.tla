---- MODULE variable_bag_empty_bag ----
\* ValidationTestSuite: Variable with BagEmptyBag, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Bags
VARIABLE
    \* @type: Str -> Int;
    x3,
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Str -> Int, Bool, Bool>>;
vars == <<x3, x, y>>
\* @type: Str -> Int;
x1 == EmptyBag
Init == ((x3 = [x2 \in {"Z"} |-> 1]) /\ (x = TRUE)) /\ (y = TRUE)
Next == ((x' = ~x) /\ (y' = x)) /\ (x3' = x1)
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
