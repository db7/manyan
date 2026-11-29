---- MODULE seq_seq_nat_set ----
\* ValidationTestSuite: SeqSeq with NatSet, CHECK_DEADLOCK TRUE; the model Apalache checks TLC against.
\* options: -length 5
EXTENDS Naturals, Sequences, Apalache
VARIABLE
    \* @type: Bool;
    x,
    \* @type: Bool;
    y
\* @type: <<Bool, Bool>>;
vars == <<x, y>>
x0(x1) == 
    LET
        \* @type: (Set(Seq(Int)), Int) => Set(Seq(Int));
        x2(x5, x3) == x5 \union {Append(x4, x6) : x4 \in x5, x6 \in x1}
    IN ApaFoldSet(x2, {<<>>}, {1, 2})
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (<<1>> \in x0(Nat)))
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
