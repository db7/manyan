---- MODULE TLC_x1 ----
RECURSIVE x0(_)
x0(def_arg) == 
    IF def_arg
    THEN "S"
    ELSE x0(~def_arg)
====