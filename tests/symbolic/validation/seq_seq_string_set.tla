---- MODULE seq_seq_string_set ----
\* ValidationTestSuite: SeqSeq with StringSet, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Sequences, Apalache
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
x0(x1) == 
    LET
        \* @type: (Set(Seq(Str)), Int) => Set(Seq(Str));
        x2(x5, x3) == x5 \union {Append(x4, x6) : x4 \in x5, x6 \in x1}
    IN ApaFoldSet(x2, {<<>>}, {1, 2})
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (<<"Z">> \in x0(STRING)))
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
