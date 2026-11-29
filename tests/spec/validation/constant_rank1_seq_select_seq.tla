---- MODULE constant_rank1_seq_select_seq ----
\* ValidationTestSuite: ConstantRank1 with SeqSelectSeq, CHECK_DEADLOCK TRUE; the model TLC checks.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS Sequences
CONSTANT
    x2(_)
VARIABLE
    x,
    y
vars == <<x, y>>
x1(def_arg) == def_arg
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x2(SelectSeq(<<"S">>, 
    LAMBDA x0 : x0 /= "Z")) /= <<"Z">>))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == [][x' => y']_vars
====
CONSTANT
    x2 <- x1

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv

PROPERTY
    Prop
