---- MODULE def1_recursive_seq_select_seq ----
\* ValidationTestSuite: Def1Recursive with SeqSelectSeq, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS Sequences
VARIABLE
    x,
    y
vars == <<x, y>>
RECURSIVE x1(_)
x1(def_arg) == 
    IF def_arg
    THEN SelectSeq(<<"S">>, 
        LAMBDA x0 : x0 /= "Z")
    ELSE x1(~def_arg)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1(FALSE) /= <<"Z">>))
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
