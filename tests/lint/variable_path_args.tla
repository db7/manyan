---- MODULE variable_path_args ----
\* A path from a variable is refused before its arguments are resolved:
\* Small's missing argument is not reported, as SANY.
VARIABLE s
Small(e) == e
P == s!Q(Small)
====
