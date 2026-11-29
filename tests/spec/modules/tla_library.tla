---- MODULE tla_library ----
\* -DTLA-Library: TLC looks for a module in the spec's directory, then in
\* each directory the property names, in order (#40): Helper is beside
\* the spec and in lib, and the spec's is found; Other only in lib.
\* options: -DTLA-Library=lib
EXTENDS Helper, Other
VARIABLE x
Init == x = Val
Next == UNCHANGED x
Inv == x = 1 /\ OtherVal
====
INIT Init
NEXT Next
INVARIANT Inv
