---- MODULE tla_library ----
\* -DTLA-Library: TLC looks for a module in the spec's directory, then in
\* each directory the property names, in order (#40). Helper is in both;
\* lib1's is found.
\* options: -DTLA-Library=lib1:lib2
EXTENDS Helper, Other
VARIABLE x
Init == x = Val
Next == UNCHANGED x
Inv == x = 1 /\ OtherVal
====
INIT Init
NEXT Next
INVARIANT Inv
