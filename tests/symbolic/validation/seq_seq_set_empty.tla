---- MODULE seq_seq_set_empty ----
\* ValidationTestSuite: SeqSeq with SetEmpty, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Sequences, Apalache
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
x1(x2) == 
    LET
        \* @type: (Set(Seq(Str)), Int) => Set(Seq(Str));
        x3(x6, x4) == x6 \union {Append(x5, x7) : x5 \in x6, x7 \in x2}
    IN ApaFoldSet(x3, {<<>>}, {1, 2})
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (<<"Z">> \in x1(
    LET
        \* @type: Set(Str);
        x0 == {}
    IN x0)))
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
