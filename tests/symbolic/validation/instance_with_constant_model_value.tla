---- MODULE instance_with_constant_model_value ----
\* ValidationTestSuite: InstanceWith with ConstantModelValue, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
CONSTANT
    \* @type: Str;
    x3
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
INSTANCE Apalache_x2 WITH
    x0 <- x3
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1 /= "Z"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
CONSTANT
    x3 = x3

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
