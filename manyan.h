/* manyan: a TLA+ model checker. See docs/manual.md. */
#ifndef MANYAN_H
#define MANYAN_H

#include <stddef.h>
#include <stdint.h>

#define MANYAN_VERSION "0.20.1"

/* Exit statuses, as TLC reports them (docs/standards/tla2.md, 11.3). */
enum {
    MANYAN_OK = 0,
    MANYAN_ERROR_SYSTEM = 1,
    MANYAN_VIOLATION_ASSUMPTION = 10,
    MANYAN_VIOLATION_DEADLOCK = 11,
    MANYAN_VIOLATION_SAFETY = 12,
    MANYAN_VIOLATION_LIVENESS = 13,
    MANYAN_VIOLATION_ASSERT = 14,
    MANYAN_FAILURE_EVAL = 75,
    MANYAN_FAILURE_SAFETY_EVAL = 76,
    MANYAN_FAILURE_LIVENESS_EVAL = 77,
    MANYAN_ERROR_PARSE = 150,
    MANYAN_ERROR_CONFIG = 151,
    MANYAN_ERROR = 255
};

/* What a check found, as values (below): manyan_check fills it in where
   ManyanOptions.result points. The values live until the next check. */
typedef struct ManyanValue ManyanValue;
typedef struct {
    size_t length;                /* the states of the first counterexample TLC reports, 0 for none */
    ManyanValue *const *states;   /* each a record of the variables that have a value */
    ManyanValue *const *actions;  /* the step into each state, as TLCGet("action") gives it, the
                                     initial predicate's for the first; with a loop, actions[length] steps back */
    size_t loop;                  /* the state, from 1, the last steps back to: its own where it stutters; 0 for none */
    const char *const *violated;  /* the invariants and properties TLC names violated, NULL-terminated */
    int64_t generated, distinct, left, depth;   /* the counts TLC reports last, -1 where it reports none */
} ManyanResult;

typedef struct {
    const char *spec;    /* path of the root module, with or without .tla */
    const char *config;  /* path of the model configuration; NULL for SPEC.cfg */
    int check_deadlock;  /* 0 turns deadlock checking off, as -deadlock does */
    const char *dump;    /* write the state graph in dot format to this file, or NULL */
    int dump_actions;    /* label the dump's steps with their actions (-dump dot,actionlabels) */
    int dump_text;       /* write the dump's states as a trace prints them instead, as -dump FILE */
    int nowarning;       /* TLC's warnings off, as -nowarning */
    int difftrace;       /* print only what each step of a trace changes, as -difftrace */
    int view;            /* a trace shows each state as the VIEW's value, as -view */
    int keep_going;      /* report each violated invariant and action property, and go on (-continue) */
    int stack;           /* expressions nest and calls go at most this deep, then TLC's StackOverflowError; 0 for calls 5000 deep (-stack) */
    const char *user_file;   /* write Print's output to this file instead, or NULL (-userFile) */
    int workers;         /* processes expanding states; 0 or 1 for one */
    int simulate;        /* random behaviors instead of the state graph, as -simulate */
    int generate;        /* simulation: each successor built by random choices, as -generate */
    long traces;         /* simulation: behaviors to make, 0 for no end (-simulate num=N) */
    long depth;          /* simulation: states in a behavior, 0 for 100 (-depth) */
    long long seed;      /* the seed, when seed_given (-seed): a simulation's, and model checking's for RandomElement */
    int seed_given;
    int fp;              /* TLC's fingerprint polynomial, 0 to 130 (-fp): 0 for the first, where TLC picks one at random */
    long long aril;      /* simulation: draws to skip after seeding (-aril) */
    const char *trace_file;  /* simulation: write behavior N to FILE_0_N, or NULL (-simulate file=FILE) */
    const char *const *properties;  /* Java system properties, "k=v" each, NULL-terminated (-Dk=v) */
    int symbolic;        /* check behaviors of up to length steps with a solver, as Apalache does (-symbolic) */
    long length;         /* symbolic checking: the steps in a behavior, 0 for 10 unless length_given (-length) */
    int length_given;
    const char *cinit;   /* symbolic checking: the operator that chooses the constants the configuration leaves, as Apalache's --cinit (-cinit) */
    long max_error;      /* symbolic checking: the invariant violations to find, 0 for 1, which the configuration's VIEW tells apart, as Apalache's --max-error (-max-error) */
    const char *run_dir; /* symbolic checking: the directory each counterexample is written to in ITF, as Apalache's --run-dir (-run-dir) */
    int typecheck;       /* type the specification as Apalache's type checker does, and check nothing else (-typecheck) */
    int lint;            /* check syntax, semantics, levels and lint as SANY does, without checking a model (-lint) */
    int fmt;             /* format the module to standard output, its meaning unchanged (-fmt) */
    const char *const *invariants;      /* expressions checked as invariants after the configuration's, NULL-terminated (-inv) */
    const char *const *postconditions;  /* "Module!Operator" each, checked before the configuration's postconditions, NULL-terminated (-postCondition) */
    const char *dump_trace;  /* write a counterexample to this file in TLC's JSON, or NULL (-dumpTrace json) */
    const char *const *dump_traces;  /* after dump_trace, FORMAT and FILE in turn, NULL-terminated: write a counterexample to each FILE, as -dumpTrace FORMAT FILE in order; FORMAT json or tla, each once */
    int no_te_spec;      /* TLC sets up no trace exploration spec, which shows in the order of CounterExample's fields (-noGenerateSpecTE) */
    const char *metadir;  /* the directory of runs' files; the states found are mapped onto files of the run's, which the system pages out as memory fills, or NULL (-metadir) */
    double fpmem;         /* with metadir, the memory of the fingerprint set, past which its older fingerprints go to a file: a fraction of the memory, 0 for 0.25, or bytes past 1 (-fpmem) */
    double checkpoint;    /* minutes between checkpoints of the search, in the run's directory, of metadir or else states; 0 for none (-checkpoint) */
    const char *recover;  /* a run's directory, to go on from its checkpoint, or NULL (-recover) */
    int gzip;             /* checkpoints are compressed by gzip (-gzip) */
    const char *messages_as_errors;  /* TLC's and SANY's message codes, comma-separated, whose warnings are errors, or NULL (-messagesAsErrors) */
    ManyanResult *result;  /* filled in with what the check found, or NULL */
} ManyanOptions;

/* Check the model and print TLC's report to standard output. Returns an
   exit status. Each check is as the first in a process; one runs at a
   time, and frees what the last made as it starts. */
int manyan_check(const ManyanOptions *options);

/* == Native operators ==
   TLC computes some operators of its modules in Java instead of from
   their definitions. A native operator is that Java in C: manyan_define
   binds it to the operator NAME of every module named MODULE that a spec
   loads, by name, as TLC binds its Java, and only when the definition
   takes ARITY arguments. JAVA is the method as TLC names it in an error
   in it. ARITY MANYAN_LAZY makes it take its arguments unevaluated, as TLC's
   evaluation methods do, with manyan_arg; it may then give NULL, which
   leaves the call to the definition. manyan-std.c defines TLC's own modules
   and CommunityModules' with these (docs/std.md). Define before
   manyan_check; returns 0, or -1 when out of memory. */
typedef struct ManyanCall ManyanCall;   /* the call being evaluated */
typedef ManyanValue *(*ManyanNative)(ManyanCall *call, ManyanValue **args);
#define MANYAN_LAZY (-1)
int manyan_define(const char *module, const char *name, int arity, ManyanNative fn, const char *java);

/* == Modules ==
   manyan_module gives the text of the module NAME, which a spec loads when
   no file beside it has that name, as TLC loads one from its class path.
   manyan-std.c gives Apalache's (docs/std.md). Give before manyan_check;
   returns 0, or -1 when out of memory. */
int manyan_module(const char *name, const char *text);

/* Values live until the evaluation that made them ends; a native's
   arguments, as they are given, and what it makes. Sets and functions are
   given in TLC's order: sorted. */
typedef enum { MANYAN_BOOL, MANYAN_INT, MANYAN_STRING, MANYAN_MODEL, MANYAN_TUPLE, MANYAN_FUNCTION, MANYAN_SET, MANYAN_OTHER } ManyanKind;
ManyanKind manyan_kind(ManyanValue *);   /* a record is a function, from strings; a tuple a function on 1..n */
ManyanValue *manyan_bool(int);
ManyanValue *manyan_int(int64_t);
ManyanValue *manyan_string(const char *, size_t);
ManyanValue *manyan_tuple(size_t n, ManyanValue *const *elems);
ManyanValue *manyan_function(size_t n, ManyanValue *const *keys, ManyanValue *const *values);   /* keys distinct, any order */
ManyanValue *manyan_record(size_t n, ManyanValue *const *names, ManyanValue *const *values);   /* names strings, as manyan_function's keys */
ManyanValue *manyan_set(size_t n, ManyanValue *const *elems);   /* any order, duplicates too */
int manyan_is_true(ManyanValue *);
int64_t manyan_int_value(ManyanValue *);
const char *manyan_string_value(ManyanValue *, size_t *len);
/* A tuple's or function's size, keys and values; a set's elements, which
   manyan_elements gives it. */
size_t manyan_size(ManyanValue *);
ManyanValue *manyan_key(ManyanValue *, size_t);
ManyanValue *manyan_value(ManyanValue *, size_t);
ManyanValue *manyan_field(ManyanValue *record, const char *name);   /* NULL when it has none */
ManyanValue *manyan_elements(ManyanValue *set);   /* enumerated, as TLC's toSetEnum; NULL for a set it cannot enumerate, or another value */
ManyanValue *manyan_element(ManyanValue *elements, size_t);
int manyan_compare(ManyanValue *, ManyanValue *);   /* TLC's order of values: <0, 0 or >0 */
const char *manyan_print(ManyanValue *);         /* as TLC prints it */
const char *manyan_to_string(ManyanValue *);     /* as TLC's toString gives it: on one line */
const char *manyan_class(ManyanValue *);         /* the Java class TLC keeps it in, as "IntValue" */
size_t manyan_kept(ManyanValue *record, size_t i);   /* the index of field i as TLC's Java sees a record it has not normalized: as written */
void *manyan_alloc(size_t);   /* zeroed memory that lives as values do: freed by the next check, so a failing native loses none */
/* Java's String.format(fmt, args...), each arg a string; its exception
   the native's, as manyan_throw. */
ManyanValue *manyan_format(ManyanCall *, const char *fmt, size_t n, const char *const *args);
ManyanValue *manyan_arg(ManyanCall *, int i);       /* a MANYAN_LAZY native's argument i, evaluated */
/* A native whose value is not a function of its arguments, or that changes
   anything, such as a file, calls this as it is called: Manyan then keeps
   nothing it computed with it, and computes it again where TLC would. */
void manyan_effect(ManyanCall *);
/* op, an operator argument (MANYAN_OTHER), applied to n values, as TLC's OpValue.eval. */
ManyanValue *manyan_apply(ManyanCall *, ManyanValue *op, size_t n, ManyanValue *const *args);
/* An error in the native: manyan_fail one TLC reports as its own, as an
   EvalException; manyan_throw another exception of its Java, which TLC
   reports with the method that threw it. */
#if defined(__GNUC__)
__attribute__((noreturn, format(printf, 2, 3)))
#endif
void manyan_fail(ManyanCall *, const char *fmt, ...);
#if defined(__GNUC__)
__attribute__((noreturn, format(printf, 2, 3)))
#endif
void manyan_throw(ManyanCall *, const char *fmt, ...);

#endif
