"""Port tlaplus/ValidationTestSuite's models to tests/spec/validation.

usage: validation_port.py SPECIFICATION

SPECIFICATION is the directory `python -m testgen -o OUT -s` writes,
OUT/specification. Its test cases each pair two of its features, a case
and a plug, and check with -workers 1, 2 and auto; with 1, each gives the
model TLC checks and, where it checks TLC against TLC, the reduced
model, which is checked too. Of those, a test is ported when it reaches
code of manyan that tests/spec does not (its edges, as a build with
SanitizerCoverage counts them: the fewest tests that reach them all,
smallest first), and for each feature no test in tests/spec/validation
names, the smallest test with it as case, else as plug. Each runs with
the options the suite gives TLC but -fp and -metadir. Tests already
ported stay, and are part of tests/spec, so a rerun adds only what is
new. The suite's anomalous conditions, a check short of memory, disk or
handles, are of the machine and have no test. The expected outcomes are
then TLC's own: make bless ONLY=validation/.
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

OUT = ROOT / "tests/spec/validation"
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


def models(specification):
    """Each distinct model with -workers 1, with the test case it is of."""
    found = {}
    for case in json.loads((specification / "specification.json").read_text())["testcases"].values():
        if case["type"] not in ("ref-tlc", "ref-apalache") or case["tlc"]["cmd_options"] != ["-workers", "1"]:
            continue
        for side in ("tlc", "ref") if case["type"] == "ref-tlc" else ("tlc",):
            model = case[side]
            key = hashlib.sha1(json.dumps([[m["path"], m["digest"]] for m in model["modules"]] +
                                          [model["cfg"]["digest"], model["search_paths"]]).encode()).hexdigest()
            found.setdefault(key, dict(model, desc=case["desc"], side=side))
    return found


def name(model):
    """record_let_def_fun, symmetry_symm1_i_pos_v_no_deadlock: the case's
    feature and the plug's, or the symmetry test's, in snake case; then
    whether it checks for no deadlock, and whether it is a reduced model."""
    desc = model["desc"]
    words = [desc["case_feature"], desc["plug_feature"]] if "case_feature" in desc else \
        [model["path"].split("/")[0].removesuffix("-dl")]
    text = "_".join(re.sub(r"(?<=[a-z0-9])(?=[A-Z])|-", "_", w).lower() for w in words)
    return text + ("" if desc["check_deadlock"] else "_no_deadlock") + ("_reduced" if model["side"] == "ref" else "")


def features(model):
    desc = model["desc"]
    return {desc["case_feature"], desc["plug_feature"]} if "case_feature" in desc else set()


def port(model, specification):
    """Write model as a test: its main module renamed, its configuration
    after it, the modules it uses in NAME.files where they are."""
    test, source = name(model), specification / model["path"]
    main = model["main_module"]
    desc = model["desc"]
    what = (f"{desc['case_feature']} with {desc['plug_feature']}" if "case_feature" in desc else
            f"SYMMETRY {desc['symmetry']}; invariant {desc['invariant']}, property {desc['property']}"
            + (", with a VIEW" if desc["view"] else ""))
    what += f", CHECK_DEADLOCK {str(desc['check_deadlock']).upper()}"
    which = "the reduced model TLC is checked against" if model["side"] == "ref" else "the model TLC checks"
    library = f" -DTLA-Library={':'.join(model['search_paths'])}" if model["search_paths"] else ""
    header = f"\\* ValidationTestSuite: {what}; {which}.\n\\* options: {OPTIONS}{library}\n"
    text = (source / f"{main}.tla").read_text()
    text = re.sub(rf"^(-{{4,}}\s*MODULE\s+){main}\b(.*)\n", lambda m: f"{m.group(1)}{test}{m.group(2)}\n{header}",
                  text, count=1, flags=re.MULTILINE)
    config = re.sub(r"^\\\* CONFIG.*\n", "", (source / model["cfg"]["file"]).read_text(), flags=re.MULTILINE)
    (OUT / f"{test}.tla").write_text(text.rstrip("\n") + "\n" + config.strip("\n") + "\n")
    for module in model["modules"]:
        if module["name"] != main:
            target = OUT / f"{test}.files" / module["path"] / f"{module['name']}.tla"
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy(source / module["path"] / f"{module['name']}.tla", target)


def main():
    specification = Path(sys.argv[1])
    OUT.mkdir(parents=True, exist_ok=True)
    named = set()
    for test in OUT.glob("*.tla"):
        found = re.search(r"^\\\* ValidationTestSuite: (\w+) with (\w+),", test.read_text(), flags=re.MULTILINE)
        named |= set(found.groups()) if found else set()
    found = models(specification)
    with tempfile.TemporaryDirectory() as scratch:
        scratch = Path(scratch)
        engine = build(scratch)
        (scratch / "spec").mkdir()
        for command in (str(engine), f"{engine} -workers 4"):
            subprocess.run([sys.executable, str(ROOT / "tests/spec_runner.py"), command], stdout=subprocess.DEVNULL, check=False,
                           env=dict(os.environ, MANYAN_COV=str(scratch / "spec")))
        covered = edges(scratch / "spec")

        def reach(item):
            key, model = item
            runs = scratch / key
            runs.mkdir()
            library = ([f"-DTLA-Library={':'.join(str(specification / model['path'] / p) for p in model['search_paths'])}"]
                       if model["search_paths"] else [])
            command = (["env", f"MANYAN_COV={runs}", str(engine)] + library + OPTIONS.split() + ["-metadir", str(runs / "meta")] +
                       model["cmd_options"] + ["-config", model["cfg"]["file"], model["main_module"] + ".tla"])
            guarded(command, specification / model["path"], 120, 1000)
            reached = edges(runs)
            shutil.rmtree(runs)
            return key, reached
        with ThreadPoolExecutor(workers(1000)) as pool:
            reached = dict(pool.map(reach, found.items()))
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
    for key in sorted(found, key=lambda k: size[k]):
        desc = found[key]["desc"]
        if "case_feature" in desc and desc["case_feature"] not in named and found[key]["side"] == "tlc":
            picked.append(key)
            named |= features(found[key])
    for key in sorted(found, key=lambda k: size[k]):
        missing = features(found[key]) - named
        if missing and found[key]["side"] == "tlc":
            picked.append(key)
            named |= missing
    for key in picked:
        port(found[key], specification)
    print(len(picked), "tests added,", len(list(OUT.glob("*.tla"))), "in", OUT.relative_to(ROOT))


if __name__ == "__main__":
    main()
