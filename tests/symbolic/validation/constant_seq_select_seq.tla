---- MODULE constant_seq_select_seq ----
\* ValidationTestSuite: Constant with SeqSelectSeq, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Sequences
CONSTANT
    \* @type: Seq(Str);
    x2
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: Seq(Str);
x1 == SelectSeq(<<"S">>, 
    LAMBDA x0 : x0 /= "Z")
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x2 /= <<"Z">>))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
CONSTANT
    x2 <- x1

SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
