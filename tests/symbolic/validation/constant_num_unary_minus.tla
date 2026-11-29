---- MODULE constant_num_unary_minus ----
\* ValidationTestSuite: Constant with NumUnaryMinus, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Integers
CONSTANT
    \* @type: Int;
    x1
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Int;
x0 == -2
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1 /= 1))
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
