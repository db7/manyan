---- MODULE except_at_primed ----
\* semantics: @' is (<<x>>[1])', which is x', where TLC takes @ in the current state
\* tlaplus#1521: in [f EXCEPT ![d] = e], @ is f[d], so @' is (f[d])'.
\* From x = FALSE, f = <<FALSE>> the next state is x = TRUE, f = <<TRUE>>.
VARIABLES x, f
Init == x = FALSE /\ f = <<FALSE>>
Next == x' = ~x /\ f' = [<<x>> EXCEPT ![1] = @']
Spec == Init /\ [][Next]_<<x, f>>
Inv == x => f[1] = FALSE
====
SPECIFICATION Spec
INVARIANT Inv
