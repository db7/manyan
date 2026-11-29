---- MODULE seq_len_tlc_sort_seq_reduced ----
\* ValidationTestSuite: SeqLen with TlcSortSeq, CHECK_DEADLOCK TRUE; the reduced model TLC is checked against.
\* options: -lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156
EXTENDS Sequences, Naturals
VARIABLE
    x,
    y
vars == <<x, y>>

x0(s, Op(_, _)) ==
    LET
        dom == 1..Len(s)
        opts == { f \in [dom -> dom] : { f[u] : u \in dom } = dom /\ \A i, j \in dom : i >= j \/ Op(s[f[i]], s[f[j]]) }
    IN
        IF s = <<>>
        THEN <<>>
        ELSE
            LET
                g == CHOOSE o \in opts : TRUE
            IN
                [w \in dom |-> s[g[w]]]

x1(u, v) == Len(u) <= Len(v)
Init == (x = TRUE) /\ (y = TRUE)
Next == (x' = ~x) /\ (y' = (Len(x0(<<"S">>, x1)) /= 1))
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
