---- MODULE def2_constant_model_value ----
\* ValidationTestSuite: Def2 with ConstantModelValue, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
CONSTANT
    x0
VARIABLE
    x,
    y
vars == <<x, y>>
x2(def_arg) == def_arg
x1(def_arg(_)) == def_arg(x0)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1(x2) /= "Z"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
CONSTANT
    x0 = x0

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
