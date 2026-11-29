---- MODULE def1_recursive_def_fun_recursive ----
\* ValidationTestSuite: Def1Recursive with DefFunRecursive, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
VARIABLE
    x,
    y
vars == <<x, y>>
x0[arg \in BOOLEAN] == 
    IF arg
    THEN "S"
    ELSE (x0[~arg])
RECURSIVE x1(_)
x1(def_arg) == 
    IF def_arg
    THEN x0
    ELSE x1(~def_arg)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1(FALSE) /= [x2 \in {TRUE} |-> "Z"]))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
