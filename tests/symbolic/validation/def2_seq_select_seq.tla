---- MODULE def2_seq_select_seq ----
\* ValidationTestSuite: Def2 with SeqSelectSeq, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Sequences
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
\* @type: (Seq(Str)) => Seq(Str);
x2(def_arg) == def_arg
\* @type: ((Seq(Str)) => Seq(Str)) => Seq(Str);
x1(def_arg(_)) == def_arg(SelectSeq(<<"S">>, 
    LAMBDA x0 : x0 /= "Z"))
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x1(x2) /= <<"Z">>))
Spec == Init /\ [][Next]_vars
Inv == x => y
Prop == x' => y'
====
SPECIFICATION
    Spec

CHECK_DEADLOCK
    TRUE

INVARIANT
    Inv
    Prop
