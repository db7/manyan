---- MODULE def2_constant_model_value ----
\* ValidationTestSuite: Def2 with ConstantModelValue, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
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
\* @type: (Str) => Str;
x2(def_arg) == def_arg
\* @type: ((Str) => Str) => Str;
x1(def_arg(_)) == def_arg(x0)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1(x2) /= "Z"))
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
