"""Port tlaplus/ValidationTestSuite's models to tests/spec/validation and
tests/symbolic/validation.

usage: validation_port.py SPECIFICATION

SPECIFICATION is the directory `python -m testgen -o OUT -s` writes,
OUT/specification. Its test cases each pair two of its features, a case
and a plug, and check with -workers 1, 2 and auto. With 1, each gives the
model TLC checks and the one it is checked against: a reduced model TLC
checks too, or a model Apalache checks. The first two are candidates for
tests/spec, run with the options the suite gives TLC but -fp and
-metadir (Manyan keeps its states in memory without); Apalache's for tests/symbolic, run with -symbolic and the
suite's length, 5. Of each, a test is ported when it reaches code of
manyan its directory's tests do not (its edges, as a build with
SanitizerCoverage counts them: the fewest tests that reach them all,
smallest first), and for each feature no test ported there names, the
smallest test with it as case, else as plug. Tests already ported stay
and count as the directory's, so a rerun adds only what is new. The
suite's anomalous conditions, a check short of memory, disk or handles,
are of the machine and have no test; nor do the tests SKIP names, each
for its reason, nor a model whose counterexample -symbolic cannot replay
where TLA+ leaves the value unspecified. The expected outcomes are then
TLC's and Apalache's own: make bless ONLY=validation/ and make
bless-symbolic ONLY=validation/.
"""
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from spec_runner import ROOT, guarded, workers

OPTIONS = "-lncheck final -messagesAsErrors 4800,4801,1000,2142,2141,2139,2140,2400,2402,2403,2143,2144,2156"
# Each process writes the edges it took to $MANYAN_COV/PID.cov, a bit each.
COVERAGE = r"""
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
static uint8_t *lo, *hi;
void __sanitizer_cov_8bit_counters_init(uint8_t *start, uint8_t *stop) { lo = start; hi = stop; }
__attribute__((destructor)) static void dump(void) {
    const char *dir = getenv("MANYAN_COV");
    char path[4096];
    if (!dir || !lo) return;
    snprintf(path, sizeof path, "%s/%d.cov", dir, (int)getpid());
    FILE *f = fopen(path, "wb");
    if (!f) return;
    for (uint8_t *p = lo; p < hi; p += 8) {
        uint8_t byte = 0;
        for (int i = 0; i < 8 && p + i < hi; i++) byte |= (p[i] != 0) << i;
        fputc(byte, f);
    }
    fclose(f);
}
"""


def build(directory):
    (directory / "coverage.c").write_text(COVERAGE)
    engine = directory / "manyan"
    subprocess.run(["cc", "-O0", "-std=c11", "-fsanitize-coverage=edge,inline-8bit-counters", "manyan.c",
                    "manyan-std.c", str(directory / "coverage.c"), "-lm",
                    "-o", str(engine)], cwd=ROOT, check=True)
    return engine


def edges(directory):
    """The edges the runs that wrote to directory took, as an int's bits."""
    bits = 0
    for run in directory.glob("*.cov"):
        bits |= int.from_bytes(run.read_bytes(), "little")
    return bits


def tlc(case, side, model, specification):
    """A model TLC checks: its test's options, and the engine's for it where the suite has it."""
    library = model["search_paths"]
    where = specification / model["path"]
    return (OPTIONS + (f" -DTLA-Library={':'.join(library)}" if library else ""),
            ([f"-DTLA-Library={':'.join(str(where / p) for p in library)}"] if library else []) + OPTIONS.split()
            + model["cmd_options"])


def apalache(case, side, model, specification):
    deadlock = ["-deadlock"] if "--no-deadlock" in model["cmd_options"] else []
    return " ".join(["-length", "5"] + deadlock), ["-symbolic", "-length", "5"] + deadlock


# A counterexample -symbolic finds that does not replay where TLA+ leaves the
# value unspecified: Apalache's verdict there is of its own value, which TLC's
# evaluator, as Manyan's, refuses.
UNSPECIFIED = re.compile(r"does not replay: (Attempted to (apply (Head|Tail) to the empty sequence|apply function|"
                         r"access index \d+ of tuple|compute the value of an expression of form\nCHOOSE x \\in S: P, "
                         r"but no element)|The \w+ argument of SubSeq must be in the domain)")

# The tests left out, and why.
CHOOSE_TUPLE = "Apalache fails on CHOOSE <<u_0, u_1>> \\in S, an IllegalArgumentException"
EMPTY_BAG = ("Apalache refuses UNCHANGED of an operator that is EmptyBag: inlined, its type is left open, though "
             "annotated, as it is not in x' = EmptyBag")
SKIP = {
    "tests/symbolic/validation/unchanged_bag_empty_bag": EMPTY_BAG,
    "tests/symbolic/validation/unchanged_bag_empty_bag_no_deadlock": EMPTY_BAG,
    "tests/symbolic/validation/choose_in_def_in_def2": CHOOSE_TUPLE,
    "tests/symbolic/validation/choose_in_def_in_def2_no_deadlock": CHOOSE_TUPLE,
}

# Each directory a port writes: the runner of its tests, the options it
# runs them with too, the models it takes and how it says what checks them.
TARGETS = [
    ("tests/spec/validation", "tests/spec_runner.py", ["", " -workers 4"], tlc,
     {("ref-tlc", "tlc"): "the model TLC checks", ("ref-tlc", "ref"): "the reduced model TLC is checked against",
      ("ref-apalache", "tlc"): "the model TLC checks"}),
    ("tests/symbolic/validation", "tests/symbolic_runner.py", [""], apalache,
     {("ref-apalache", "ref"): "the model Apalache checks TLC against"}),
]


def models(cases, sides, options, specification):
    """Each distinct model with -workers 1 of a test case's side in sides."""
    found = {}
    for case in cases:
        if case["type"] == "skipped" or case["tlc"]["cmd_options"] != ["-workers", "1"]:
            continue
        for side in ("tlc", "ref"):
            if (case["type"], side) not in sides:
                continue
            model = case[side]
            key = hashlib.sha1(json.dumps([[m["path"], m["digest"]] for m in model["modules"]] +
                                          [model["cfg"]["digest"], model["search_paths"],
                                           model["cmd_options"]]).encode()).hexdigest()
            found.setdefault(key, dict(model, desc=case["desc"], which=sides[case["type"], side],
                                       reduced=(case["type"], side) == ("ref-tlc", "ref"),
                                       options=options(case, side, model, specification)))
    return found


def name(model):
    """record_let_def_fun, symmetry_symm1_i_pos_v_no_deadlock: the case's
    feature and the plug's, or the symmetry test's, in snake case; then
    whether it checks for no deadlock, and whether it is a reduced model."""
    desc = model["desc"]
    words = [desc["case_feature"], desc["plug_feature"]] if "case_feature" in desc else \
        [model["path"].split("/")[0].removesuffix("-dl")]
    text = "_".join(re.sub(r"(?<=[a-z0-9])(?=[A-Z])|-", "_", w).lower() for w in words)
    return text + ("" if desc["check_deadlock"] else "_no_deadlock") + ("_reduced" if model["reduced"] else "")


def features(model):
    desc = model["desc"]
    return {desc["case_feature"], desc["plug_feature"]} if "case_feature" in desc else set()


def port(model, specification, out):
    """Write model as a test: its main module renamed, its configuration
    after it, the modules it uses in NAME.files where they are."""
    test, source = name(model), specification / model["path"]
    main = model["main_module"]
    desc = model["desc"]
    what = (f"{desc['case_feature']} with {desc['plug_feature']}" if "case_feature" in desc else
            f"SYMMETRY {desc['symmetry']}; invariant {desc['invariant']}, property {desc['property']}"
            + (", with a VIEW" if desc["view"] else ""))
    what += f", CHECK_DEADLOCK {str(desc['check_deadlock']).upper()}"
    header = f"\\* ValidationTestSuite: {what}; {model['which']}.\n\\* options: {model['options'][0]}\n"
    text = (source / f"{main}.tla").read_text()
    text = re.sub(rf"^(-{{4,}}\s*MODULE\s+){main}\b(.*)\n", lambda m: f"{m.group(1)}{test}{m.group(2)}\n{header}",
                  text, count=1, flags=re.MULTILINE)
    config = re.sub(r"^\\\* CONFIG.*\n", "", (source / model["cfg"]["file"]).read_text(), flags=re.MULTILINE)
    (out / f"{test}.tla").write_text(text.rstrip("\n") + "\n" + config.strip("\n") + "\n")
    for module in model["modules"]:
        if module["name"] != main:
            target = out / f"{test}.files" / module["path"] / f"{module['name']}.tla"
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy(source / module["path"] / f"{module['name']}.tla", target)


def select(found, covered, reached, named, specification):
    """The keys of the fewest models that reach what covered does not, then
    of the smallest not reduced that names each feature named does not,
    as case first."""
    size = {key: (sum((specification / m["path"] / x["path"] / f"{x['name']}.tla").stat().st_size for x in m["modules"]),
                  m["path"]) for key, m in found.items()}
    wanted, picked = 0, []
    for bits in reached.values():
        wanted |= bits
    wanted &= ~covered
    while wanted:
        key = min(reached, key=lambda k: (-(reached[k] & wanted).bit_count(), size[k]))
        picked.append(key)
        wanted &= ~reached[key]
    for key in picked:
        named |= features(found[key])
    for role in ("case_feature", "plug_feature"):
        for key in sorted(found, key=lambda k: size[k]):
            feature = found[key]["desc"].get(role)
            if feature and feature not in named and not found[key]["reduced"]:
                picked.append(key)
                named |= features(found[key])
    return picked


def main():
    specification = Path(sys.argv[1])
    cases = list(json.loads((specification / "specification.json").read_text())["testcases"].values())
    with tempfile.TemporaryDirectory() as scratch:
        scratch = Path(scratch)
        engine = build(scratch)
        for directory, runner, variants, options, sides in TARGETS:
            out = ROOT / directory
            out.mkdir(parents=True, exist_ok=True)
            named = set()
            for test in out.glob("*.tla"):
                found = re.search(r"^\\\* ValidationTestSuite: (\w+) with (\w+),", test.read_text(), flags=re.MULTILINE)
                named |= set(found.groups()) if found else set()
            baseline = scratch / "baseline"
            baseline.mkdir()
            for variant in variants:
                subprocess.run([sys.executable, str(ROOT / runner), f"{engine}{variant}"], stdout=subprocess.DEVNULL,
                               check=False, env=dict(os.environ, MANYAN_COV=str(baseline)))
            covered = edges(baseline)
            shutil.rmtree(baseline)
            found = {key: m for key, m in models(cases, sides, options, specification).items()
                     if f"{directory}/{name(m)}" not in SKIP}

            def reach(item):
                key, model = item
                runs = scratch / key
                runs.mkdir()
                command = (["env", f"MANYAN_COV={runs}", str(engine)] + model["options"][1]
                           + ["-config", model["cfg"]["file"], model["main_module"] + ".tla"])
                output = guarded(command, specification / model["path"], 120, 1000)[1]
                reached = edges(runs)
                shutil.rmtree(runs)
                return key, None if UNSPECIFIED.search(output) else reached
            with ThreadPoolExecutor(workers(1000)) as pool:
                reached = dict(pool.map(reach, found.items()))
            unspecified = [key for key, bits in reached.items() if bits is None]
            for key in unspecified:
                del found[key], reached[key]
            picked = select(found, covered, reached, named, specification)
            for key in picked:
                port(found[key], specification, out)
            print(len(picked), "tests added,", len(list(out.glob("*.tla"))), "in", directory + ";",
                  len(unspecified), "left out, their verdicts of values TLA+ leaves unspecified")


if __name__ == "__main__":
    main()
