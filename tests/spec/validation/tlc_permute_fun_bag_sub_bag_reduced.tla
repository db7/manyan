---- MODULE tlc_permute_fun_bag_sub_bag_reduced ----
\* ValidationTestSuite: TlcPermuteFun with BagSubBag, CHECK_DEADLOCK TRUE; the reduced model TLC is checked against.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS Bags, TLC, Sequences, Naturals, FiniteSets
VARIABLE
    x,
    y
vars == <<x, y>>

x1_BagToSeq(B) ==
    LET
        Dom == { u \in DOMAIN B : B[u] > 0 }
        Range(f) == { f[q] : q \in DOMAIN f }
        F[n \in 0..Cardinality(Dom)] ==
            IF n = 0
            THEN <<>>
            ELSE
                Append(F[n - 1], CHOOSE w \in (Dom \ Range(F[n - 1])) : TRUE)
    IN
        F[Cardinality(Dom)]

x1(B) ==
    LET seq == x1_BagToSeq(B)
        F[e \in 0..Len(seq)] ==
            IF e = 0
            THEN {<<>>}
            ELSE
                LET
                    elem == seq[e]
                    n == B[elem]
                IN
                    F[e - 1] \union { f @@ (elem :> cnt) : f \in F[e - 1], cnt \in 1..n }
    IN F[Len(seq)]


x2(S) == { f \in [S -> S] : { f[u] : u \in S } = S }

Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (x2(x1([x0 \in {"S"} |-> 1])) /= {[x5 \in {[x3 \in {"Z"} |-> 1]} |-> [x4 \in {"Z"} |-> 1]]}))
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
