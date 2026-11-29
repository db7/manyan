---- MODULE instance_with_constant_model_value ----
\* ValidationTestSuite: InstanceWith with ConstantModelValue, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
CONSTANT
    x3
VARIABLE
    x,
    y
vars == <<x, y>>
INSTANCE TLC_x2 WITH
    x0 <- x3
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1 /= "Z"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
CONSTANT
    x3 = x3

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
