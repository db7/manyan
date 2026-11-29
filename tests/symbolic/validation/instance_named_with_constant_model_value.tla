---- MODULE instance_named_with_constant_model_value ----
\* ValidationTestSuite: InstanceNamedWith with ConstantModelValue, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
CONSTANT
    \* @type: Str;
    x4
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
x3 == INSTANCE Apalache_x2 WITH
    x0 <- x4
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x3!x1 /= "Z"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
CONSTANT
    x4 = x4

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
