---- MODULE fun_app_constant_model_value ----
\* ValidationTestSuite: FunApp with ConstantModelValue, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
CONSTANT
    \* @type: Str;
    x0
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Str -> Str;
x2 == [v \in {
    LET
        \* @type: Str;
        x1 == x0
    IN x1} |-> v]
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = ((x2[
    LET
        \* @type: Str;
        x1 == x0
    IN x1]) /= "Z"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
CONSTANT
    x0 = x0

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
