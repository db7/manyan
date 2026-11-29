---- MODULE except_at_primed ----
\* @' is (f[d])': here x', so from x = FALSE the next f[1] is TRUE
\* (tlaplus#1521).
\* options: -length 2
VARIABLES
    \* @type: Bool;
    x,
    \* @type: Int -> Bool;
    f
Init == x = FALSE /\ f = [i \in {1} |-> FALSE]
Next == x' = ~x /\ f' = [[i \in {1} |-> x] EXCEPT ![1] = @']
Inv == x => f[1] = FALSE
====
INIT Init
NEXT Next
INVARIANT Inv
