---- MODULE def1_recursive_constant_rank1 ----
\* ValidationTestSuite: Def1Recursive with ConstantRank1, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
CONSTANT
    x1(_)
VARIABLE
    x,
    y
vars == <<x, y>>
x0(def_arg) == def_arg
RECURSIVE x2(_)
x2(def_arg) == 
    IF def_arg
    THEN x1("S")
    ELSE x2(~def_arg)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x2(FALSE) /= "Z"))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
CONSTANT
    x1 <- x0

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
