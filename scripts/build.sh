#!/usr/bin/env bash
# Regenerate the published site from the measurement pipeline. Idempotent: run it after any new
# benchmark, then commit. Nothing here edits the source documents — it sanitises copies of them.
set -euo pipefail

DOCS="${DOCS:-$HOME/docs}"
RUNS="${RUNS:-$HOME/runs}"
LOCAL="${LOCAL:-$HOME/llama-local}"
REPO="$(cd "$(dirname "$0")/.." && pwd)"
PY="$DOCS/.venv/bin/python"
SKILL="$HOME/.hermes/skills/software-development/local-model-benchmark-suite"
LEAKS='mss1-max|192\.168\.|100\.115\.|/home/|@g\.us'

leakcheck() {  # $1 = file to test
  if grep -qEI "$LEAKS" "$1"; then
    echo "REFUSING TO PUBLISH: identifier found in $1"
    grep -nEI "$LEAKS" "$1" | head -5
    exit 1
  fi
}

echo "== 1. catalogue from the run archive"
"$PY" "$SKILL/scripts/runs-catalogue.py"

echo "== 2. figures from the catalogue (needs matplotlib, hence $PY)"
(cd "$DOCS" && "$PY" charts.py)
echo "== 2b. figures for the 16 GiB page (same archive, same conventions)"
(cd "$DOCS" && "$PY" charts16.py)
echo "== 2c. the Aider Polyglot figure (per-case results, reviewed allowlists)"
(cd "$DOCS" && "$PY" polyglot_charts.py)

echo "== 3. sanitised report"
mkdir -p "$REPO/charts" "$REPO/data"
python3 - "$DOCS/strix-halo-llm-testing.md" "$REPO/strix-halo-llm-testing.md" <<'PY'
import sys
src, dst = sys.argv[1], sys.argv[2]
txt = open(src, encoding="utf-8").read()
# Privacy pass: the internal document names the host and its monitor; the public copy must not.
for a, b in (("`mss1-max`", "the reference host"),
             ("`mss1-max-hwinfo`", "the hardware monitor"),
             ("mss1-max-hwinfo", "the hardware monitor"),
             ("(hardware monitor, tailnet-only)", "(hardware monitor, private network only)")):
    txt = txt.replace(a, b)
banner = ("\n> **Also published:** [Leaderboards by axis](leaderboards.html) — code, knowledge, "
          "reasoning, decode and prefill, each row with its cap and build · [The t21 instrument](instrument.html) "
          "— what each test asks, how it is graded, and what it cannot measure · [The t22v2 instrument](t22v2-instrument.html) "
          "— multi-turn tool loops, scored and bounded · [The Aider Polyglot repo-editing "
          "instrument](polyglot.html) — the coding-agent axis: exercise sets, staged gates and scoring · "
          "[EvalPlus results](evalplus-instrument.html) — an auxiliary HumanEval+ / MBPP+ code screen · "
          "[Retired models — what was "
          "deleted, why, with hashes and restore recipes](retired.html) · [Change log](changelog.html) "
          "— every correction and the numbers that forced it · [16 GiB of VRAM — local LLMs](16gb.html) — what "
          "fits on a 16 GiB card, what it scores, and why the answer changes with the memory architecture.\n")
if "**Also published:**" not in txt:
    i = txt.find("\n", txt.find("# "))
    txt = txt[:i] + banner + txt[i:]
footer = ("\n---\n\n*Source, data and build scripts: "
          "[github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io]"
          "(https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io). "
          "Every row above is backed by a run id in "
          "[`data/catalogue.json`](data/catalogue.json); corrections are welcome as issues there.*\n")
if "Source, data and build scripts" not in txt:
    txt = txt.rstrip("\n") + "\n" + footer
open(dst, "w", encoding="utf-8").write(txt)
print(f"   {len(txt)} bytes")
PY
leakcheck "$REPO/strix-halo-llm-testing.md"

echo "== 3b. retirement ledger"
python3 - "$LOCAL/RETIRED-models.md" "$REPO/retired-models.md" <<'PY'
import sys
src, dst = sys.argv[1], sys.argv[2]
txt = open(src, encoding="utf-8").read()
nav = ("\n> Part of [Local LLM benchmarks on AMD Strix Halo](index.html). Every deletion here is "
       "reversible: each entry carries file sizes, sha256s, the upstream repo and the flags that "
       "worked.\n")
if "index.html" not in txt:
    i = txt.find("\n", txt.find("# "))
    txt = txt[:i] + nav + txt[i:]
footer = ("\n---\n\n*Source: [github.com/strix-halo-128-benchmarks/"
          "strix-halo-128-benchmarks.github.io](https://github.com/strix-halo-128-benchmarks/"
          "strix-halo-128-benchmarks.github.io). Entries written after 2026-10-30 record the "
          "sha256 before deleting; earlier ones say when a hash was never captured.*\n")
if "Source: [github.com/strix-halo-128-benchmarks" not in txt:
    txt = txt.rstrip("\n") + "\n" + footer
open(dst, "w", encoding="utf-8").write(txt)
print(f"   {len(txt)} bytes")
PY
leakcheck "$REPO/retired-models.md"

echo "== 3b2. change log page (its own document, so the report stays about the measurement)"
python3 - "$DOCS/strix-halo-changelog.md" "$REPO/changelog.md" <<'PY'
import sys
src, dst = sys.argv[1], sys.argv[2]
txt = open(src, encoding="utf-8").read()
for a, b in (("`mss1-max`", "the reference host"), ("mss1-max-hwinfo", "the hardware monitor")):
    txt = txt.replace(a, b)
footer = ("\n---\n\n*Source, data and build scripts: "
          "[github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io]"
          "(https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io).*\n")
if "Source, data and build scripts" not in txt:
    txt = txt.rstrip("\n") + "\n" + footer
open(dst, "w", encoding="utf-8").write(txt)
print(f"   {len(txt)} bytes")
PY
leakcheck "$REPO/changelog.md"

echo "== 3c. leaderboards by axis (from the published matrix, so the two cannot disagree)"
python3 "$REPO/scripts/leaderboards.py" "$REPO/strix-halo-llm-testing.md" "$REPO/leaderboards.md" \
        "$DOCS/polyglot.json" "$DOCS/t22v2.json"
# The leaderboards hold no independent numbers — every row is a projection of the report's Table 4 — so they
# get no version of their own. They do state which edition they were cut from, written here from the report's
# own version line so the two cannot drift.
python3 - "$REPO/leaderboards.md" <<'PY'
import re, sys, datetime
p = sys.argv[1]
txt = open(p, encoding="utf-8").read()
rep = open(p.replace("leaderboards.md", "strix-halo-llm-testing.md"), encoding="utf-8").read()
m = re.search(r"\*\*Document version:\*\*\s*\*\*(\d+\.\d+)\*\*", rep)
ver = m.group(1) if m else "unknown"
line = (f"\n> **Cut from the main report v{ver}** on {datetime.date.today().isoformat()}. This page has no "
        f"version of its own: every row below is a projection — Table 4 for the code, knowledge and speed axes, "
        f"§7.5–§7.8 for t21, `data/polyglot.json` for Aider Polyglot FULL-225, `data/t22v2.json` for t22v2 — "
        f"regenerated on each build by `scripts/leaderboards.py`, "
        f"so a correction appears here in the same build it appears there.\n")
txt = re.sub(r"\n> \*\*Cut from the main report v[\d.]+.*?\n", "\n", txt)   # idempotent
i = txt.find("\n", txt.find("# "))
txt = txt[:i] + line + txt[i:]
open(p, "w", encoding="utf-8").write(txt)
print(f"   provenance line: cut from report v{ver}")
PY
leakcheck "$REPO/leaderboards.md"

echo "== 3d. 16 GiB VRAM page (its own document: the class is defined by the card, not by this box)"
python3 - "$DOCS/16gb-vram.md" "$REPO/16gb-vram.md" <<'PY'
import sys
src, dst = sys.argv[1], sys.argv[2]
txt = open(src, encoding="utf-8").read()
for a, b in (("`mss1-max`", "the reference host"), ("`mss1-max-hwinfo`", "the hardware monitor"),
             ("mss1-max-hwinfo", "the hardware monitor"), ("mss1-max", "the reference host"),
             ("/home/dom", "~")):
    txt = txt.replace(a, b)
banner = ("\n> **Also published:** [the main report](index.html) — the wider model matrix on this "
          "platform · [leaderboards by axis](leaderboards.html) · [the t21 instrument](instrument.html) · "
          "[the t22v2 instrument](t22v2-instrument.html) · [Aider Polyglot](polyglot.html) · "
          "[EvalPlus results](evalplus-instrument.html) · [retired models](retired.html) · "
          "[change log](changelog.html).\n")
if "leaderboards.html" not in txt.split("## 1.")[0]:
    i = txt.find("\n", txt.find("# "))
    txt = txt[:i] + banner + txt[i:]
footer = ("\n---\n\n*Source, data and build scripts: "
          "[github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io]"
          "(https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io). "
          "Text, figures and data: CC BY 4.0.*\n")
if "Source, data and build scripts" not in txt:
    txt = txt.rstrip("\n") + "\n" + footer
open(dst, "w", encoding="utf-8").write(txt)
print(f"   {len(txt)} bytes")
PY
leakcheck "$REPO/16gb-vram.md"

echo "== 3e. the t21 instrument page (its own document: it explains the tests, the report stays about results)"
python3 - "$DOCS/t21-instrument.md" "$REPO/instrument.md" <<'PY'
import sys
src, dst = sys.argv[1], sys.argv[2]
txt = open(src, encoding="utf-8").read()
for a, b in (("`mss1-max`", "the reference host"), ("mss1-max-hwinfo", "the hardware monitor"),
             ("/home/dom", "~")):
    txt = txt.replace(a, b)
banner = ("\n> **Part of the local LLM report:** [results and the model matrix](index.html) · "
          "[leaderboards by axis](leaderboards.html) · [t22v2 instrument](t22v2-instrument.html) · "
          "[Aider Polyglot](polyglot.html) · [EvalPlus results](evalplus-instrument.html) · "
          "[change log](changelog.html). This page documents the t21 instrument itself — what is asked, "
          "how it is graded, and what it cannot measure.\n")
if "**Part of the local LLM report:**" not in txt:
    i = txt.find("\n", txt.find("# "))
    txt = txt[:i] + banner + txt[i:]
footer = ("\n---\n\n*Source, data and build scripts: "
          "[github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io]"
          "(https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io). "
          "The instrument's code, graders and validators are in that repository's sibling harness "
          "(`t21.py`, `items3.py`, `items4.py`, `items5.py`, `validate3.py`, `validate5.py`).*\n")
if "Source, data and build scripts" not in txt:
    txt = txt.rstrip("\n") + "\n" + footer
open(dst, "w", encoding="utf-8").write(txt)
print(f"   {len(txt)} bytes")
PY
leakcheck "$REPO/instrument.md"

echo "== 3f. the Aider Polyglot instrument page (its own document: repo-editing axis)"
python3 - "$DOCS/polyglot-instrument.md" "$REPO/polyglot-instrument.md" <<'PY'
import sys
src, dst = sys.argv[1], sys.argv[2]
txt = open(src, encoding="utf-8").read()
for a, b in (("`mss1-max`", "the reference host"), ("mss1-max-hwinfo", "the hardware monitor"),
             ("/home/dom", "~")):
    txt = txt.replace(a, b)
banner = ("\n> **Part of the local LLM report:** [results and the model matrix](index.html) · "
          "[leaderboards by axis](leaderboards.html) · [t21 instrument](instrument.html) · "
          "[t22v2 instrument](t22v2-instrument.html) · [EvalPlus results](evalplus-instrument.html) · "
          "[change log](changelog.html). This page documents the Aider Polyglot repo-editing instrument — "
          "what is asked, how it is scored, and what it cannot measure. "
          "Run records: [data/polyglot.json](data/polyglot.json).\n")
if "**Part of the local LLM report:**" not in txt:
    i = txt.find("\n", txt.find("# "))
    txt = txt[:i] + banner + txt[i:]
footer = ("\n---\n\n*Source, data and build scripts: "
          "[github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io]"
          "(https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io). "
          "Run records: `data/polyglot.json`. Harness: Aider Polyglot repo editing, whole edit format, "
          "two attempts, 32K context.*\n")
if "Source, data and build scripts" not in txt:
    txt = txt.rstrip("\n") + "\n" + footer
open(dst, "w", encoding="utf-8").write(txt)
print(f"   {len(txt)} bytes")
PY
leakcheck "$REPO/polyglot-instrument.md"

echo "== 3g. the t22v2 instrument page (multi-turn tool loops)"
python3 - "$DOCS/t22v2-instrument.md" "$REPO/t22v2-instrument.md" <<'PY'
import re, sys
src, dst = sys.argv[1], sys.argv[2]
txt = open(src, encoding="utf-8").read()
for a, b in (("`~/mss1-max-hwinfo`", "the hardware monitor"), ("`mss1-max`", "the reference host"),
             ("mss1-max-hwinfo", "the hardware monitor"), ("/home/dom", "~")):
    txt = txt.replace(a, b)
txt = re.sub(r"\n> \*\*Local reading copy\.\*\*.*?not a public report edition\.\n", "\n", txt, flags=re.S)
txt = re.sub(r"\s*·\s*\*\*Status:\*\* draft for owner proof-read; not published", "", txt)
banner = ("\n> **Part of the local LLM report:** [results and the model matrix](index.html) · "
          "[leaderboards by axis](leaderboards.html) · [t21 instrument](instrument.html) · "
          "[Aider Polyglot](polyglot.html) · [EvalPlus results](evalplus-instrument.html) · "
          "[change log](changelog.html). This page documents the t22v2 instrument — what it asks, "
          "how a transcript is graded, and what it cannot measure. Run records: "
          "[data/t22v2.json](data/t22v2.json).\n")
if "**Part of the local LLM report:**" not in txt:
    i = txt.find("\n", txt.find("# "))
    txt = txt[:i] + banner + txt[i:]
footer = ("\n---\n\n*Source, data and build scripts: "
          "[github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io]"
          "(https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io). "
          "Run records: `data/t22v2.json`. Harness: 24 generated items, six families, deterministic "
          "transcript graders, temperature 0.0, seed 1.*\n")
if "Source, data and build scripts" not in txt:
    txt = txt.rstrip("\n") + "\n" + footer
open(dst, "w", encoding="utf-8").write(txt)
print(f"   {len(txt)} bytes")
PY
leakcheck "$REPO/t22v2-instrument.md"

echo "== 3h. the EvalPlus results page (auxiliary HumanEval+ / MBPP+ screen)"
python3 - "$DOCS/evalplus-instrument.md" "$REPO/evalplus-instrument.md" <<'PY'
import re, sys
src, dst = sys.argv[1], sys.argv[2]
txt = open(src, encoding="utf-8").read()
for a, b in (("`~/mss1-max-hwinfo`", "the hardware monitor"), ("`mss1-max`", "the reference host"),
             ("mss1-max-hwinfo", "the hardware monitor"), ("/home/dom", "~")):
    txt = txt.replace(a, b)
txt = re.sub(r"\n> \*\*Local reading copy\.\*\*.*?not a public report edition\.\n", "\n", txt, flags=re.S)
txt = re.sub(r"\s*·\s*\*\*Status:\*\* draft for owner proof-read; not published", "", txt)
banner = ("\n> **Part of the local LLM report:** [results and the model matrix](index.html) · "
          "[leaderboards by axis](leaderboards.html) · [t21 instrument](instrument.html) · "
          "[t22v2 instrument](t22v2-instrument.html) · [Aider Polyglot](polyglot.html) · "
          "[change log](changelog.html). This page reports the auxiliary EvalPlus code screen — "
          "HumanEval+ and MBPP+ results for ten models.\n")
if "**Part of the local LLM report:**" not in txt:
    i = txt.find("\n", txt.find("# "))
    txt = txt[:i] + banner + txt[i:]
footer = ("\n---\n\n*Source, data and build scripts: "
          "[github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io]"
          "(https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io). "
          "Auxiliary screen, not a ranking axis. Harness: official EvalPlus prompt, sanitiser and "
          "evaluator, greedy temperature 0.0, one sample per task.*\n")
if "Source, data and build scripts" not in txt:
    txt = txt.rstrip("\n") + "\n" + footer
open(dst, "w", encoding="utf-8").write(txt)
print(f"   {len(txt)} bytes")
PY
leakcheck "$REPO/evalplus-instrument.md"

echo "== 4. figures into the repo"
cp "$DOCS"/charts/*.svg "$REPO/charts/"

echo "== 4b. licence notice and citation block on every document"
python3 - "$REPO" <<'PY'
import os, sys
repo = sys.argv[1]
top = ("\n> **© 2026 Dom Ashworth (https://github.com/barmynon) · strix-halo-128-benchmarks.** "
       "Text, figures and data: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — reuse and "
       "quote with credit, a link to the licence, and a note of any changes. Scripts: [MIT]"
       "(https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io/blob/main/LICENSE-MIT). "
       "Model weights keep their own licences. **Cite:** Dom Ashworth, *Local LLM benchmarks on AMD "
       "Strix Halo (gfx1151), and the 16 GiB VRAM class* (2026), "
       "https://strix-halo-128-benchmarks.github.io/ — see `CITATION.cff`.\n")
foot = ("\n\n*Licence and citation: © 2026 Dom Ashworth (github.com/barmynon), strix-halo-128-benchmarks. "
        "Text, figures and data are CC BY 4.0 — reuse with credit, a link to the licence "
        "(https://creativecommons.org/licenses/by/4.0/), and a note of any changes. Scripts are MIT. Cite via `CITATION.cff` or: Dom Ashworth, Local LLM benchmarks on AMD "
        "Strix Halo (gfx1151), and the 16 GiB VRAM class (2026), "
        "https://strix-halo-128-benchmarks.github.io/. Benchmarks belong to their authors (HumanEval MIT; "
        "MMLU-Pro MIT; IFEval Apache-2.0); the t21 items are this project's own and CC BY 4.0.*\n")
for name in ("strix-halo-llm-testing.md", "retired-models.md", "changelog.md",
             "leaderboards.md", "16gb-vram.md", "instrument.md", "polyglot-instrument.md",
             "t22v2-instrument.md", "evalplus-instrument.md"):
    p = os.path.join(repo, name)
    if not os.path.exists(p):
        continue
    txt = open(p, encoding="utf-8").read()
    if "© 2026 Dom Ashworth" not in txt:
        i = txt.find("\n", txt.find("# "))
        txt = txt[:i] + top + txt[i:]
    if "Licence and citation:" not in txt:
        txt = txt.rstrip("\n") + foot
    open(p, "w", encoding="utf-8").write(txt)
    print(f"   {name}: licence notice added")
PY

echo "== 5. render both pages"
PUBLIC_URL="${PUBLIC_URL:-https://strix-halo-128-benchmarks.github.io}"
export PUBLIC_URL
MEAS=$(grep -oE 'Measurements:\*\* [0-9]{4}-[0-9]{2}-[0-9]{2} → [0-9]{4}-[0-9]{2}-[0-9]{2}' "$DOCS/strix-halo-llm-testing.md" | head -1 | sed 's/Measurements:\*\* //; s/ → / to /')
[ -n "$MEAS" ] || { echo "FAIL: report header has no Measurements line"; exit 1; }
DESC="Measured capability and throughput for local LLMs on AMD Strix Halo (gfx1151): HumanEval, MMLU-Pro, t21, t22v2 and IFEval at stated token caps, prefill/decode, quant and build identity per run, ${MEAS}."
"$PY" "$DOCS/md2html.py" "$REPO/strix-halo-llm-testing.md" "$REPO/index.html" \
      "Local LLM benchmarks on AMD Strix Halo (gfx1151)" "$DESC"
"$PY" "$DOCS/md2html.py" "$REPO/retired-models.md" "$REPO/retired.html" \
      "Retired local models — restore recipes" \
      "Every local model retired from the Strix Halo benchmark box: why it went, the scores that justified it, file sizes, sha256s and the flags to restore it."
"$PY" "$DOCS/md2html.py" "$REPO/changelog.md" "$REPO/changelog.html" \
      "Change log — local LLM benchmarks on AMD Strix Halo" \
      "Every version of the Strix Halo LLM report: what changed, and the measurement that forced the change."
"$PY" "$DOCS/md2html.py" "$REPO/leaderboards.md" "$REPO/leaderboards.html" \
      "Leaderboards by axis — local LLMs on AMD Strix Halo" \
      "Per-axis rankings of local LLMs measured on Strix Halo: HumanEval, MMLU-Pro, reasoning traps, decode and prefill, each row with its token cap, item count and llama.cpp build."
"$PY" "$DOCS/md2html.py" "$REPO/16gb-vram.md" "$REPO/16gb.html" \
      "16 GiB of VRAM: which local LLMs fit, and what they score" \
      "Which local LLMs fit a 16 GiB graphics card and what they score: HumanEval, MMLU-Pro and IFEval at stated caps, fit and KV-cache arithmetic, context budgets, dense versus MoE, a decision map, twelve 16 GB cards compared, plus the reference host, and the licence on the data."
"$PY" "$DOCS/md2html.py" "$REPO/instrument.md" "$REPO/instrument.html" \
      "The t21 instrument — what each local-LLM test asks and how it is graded" \
      "The test instrument behind the Strix Halo local-LLM benchmarks: 47 generated items across puzzles, structured reasoning, tool calling and prompt injection, the four design rules, deterministic mutation-tested graders, the three-pass noise floor, and the limits of what 47 items can tell you."
"$PY" "$DOCS/md2html.py" "$REPO/polyglot-instrument.md" "$REPO/polyglot.html" \
      "The Aider Polyglot instrument — repo editing, scored and bounded" \
      "The repo-editing test instrument behind the Strix Halo local-LLM benchmarks: Aider Polyglot with the whole edit format and two attempts, the GATE-50 / STAGE2-100 / SUBSET-90 / FULL exercise sets, the staged gates, per-language test runners, the run-record schema and the limits of what the axis can tell you."
"$PY" "$DOCS/md2html.py" "$REPO/t22v2-instrument.md" "$REPO/t22v2-instrument.html" \
      "The t22v2 instrument — multi-turn tool loops, scored and bounded" \
      "The multi-turn tool-loop instrument behind the Strix Halo local-LLM benchmarks: 24 generated items in six families over a canned tool world, deterministic transcript graders, ten models with a completed Polyglot FULL-225 run, the family matrix and the limits of a 24-item screen."
"$PY" "$DOCS/md2html.py" "$REPO/evalplus-instrument.md" "$REPO/evalplus-instrument.html" \
      "EvalPlus on the Strix Halo roster — HumanEval+ and MBPP+ results" \
      "EvalPlus (HumanEval+ 164, MBPP+ 378) results for ten local models on AMD Strix Halo: greedy one-sample scores with base and plus pass rates, Wilson intervals, truncation, wall time, method, and the limits of an auxiliary 2021 single-turn code screen."

# Visit counter: GoatCounter (cookie-free, no personal data, daily-deduplicated visitor hash on their side).
# Adds the tracker script to every page head and a read-only counter at the end of each page body.
GC="${GOATCOUNTER_SITE:-https://strix-halo-benchmarks.goatcounter.com}"
python3 - "$REPO" "$GC" <<'PY'
import os, sys
repo, site = sys.argv[1], sys.argv[2].rstrip("/")
head = ('<script>window.goatcounter = {path: location.pathname === "/" ? "/index.html" : location.pathname};</script>\n'
        '<script data-goatcounter="' + site + '/count" async src="https://gc.zgo.at/count.js"></script>\n')
body = ("<div class=\"visit-counter\" style=\"margin-top:2em;font-size:0.9em;color:#777\">"
        "Visits: <span id=\"vc-count\">&#8211;</span> "
        "<span style=\"font-size:0.9em\" title=\"Counted by GoatCounter without cookies; "
        "visitors are deduplicated per day\">(no cookies \u00b7 visitors deduplicated per day)</span></div>\n"
        "<script>(function(){var e=document.querySelector('.visit-counter');if(!e)return;"
        "var p = location.pathname === '/' ? '/index.html' : location.pathname;"
        "fetch('" + site + "/counter/'+p+'.json',{mode:'cors'})"
        ".then(function(r){return r.json()})"
        ".then(function(d){document.getElementById('vc-count').textContent=d.count_unique||d.count})"
        ".catch(function(){e.style.display='none'})})();</script>\n")
for name in ("index.html", "16gb.html", "leaderboards.html", "instrument.html",
             "polyglot.html", "t22v2-instrument.html", "evalplus-instrument.html",
             "changelog.html", "retired.html"):
    p = os.path.join(repo, name)
    if not os.path.exists(p):
        continue
    txt = open(p, encoding="utf-8").read()
    if "data-goatcounter" not in txt:
        txt = txt.replace("</head>", head + "</head>", 1)
    if "visit-counter" not in txt:
        if "</main>" in txt:
            txt = txt.replace("</main>", body + "</main>", 1)
        else:
            txt = txt.replace("</body>", body + "</body>", 1)
    open(p, "w", encoding="utf-8").write(txt)
    print(f"   {name}: GoatCounter script + counter inserted")
PY

echo "== 5b. discovery files (robots + sitemap)"
cat > "$REPO/robots.txt" <<ROBOTS
User-agent: *
Allow: /

Sitemap: ${PUBLIC_URL}/sitemap.xml
ROBOTS
printf '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n' > "$REPO/sitemap.xml"
for page in "" "leaderboards.html" "retired.html" "changelog.html" "16gb.html" "instrument.html" "polyglot.html" "t22v2-instrument.html" "evalplus-instrument.html"; do
  printf '  <url><loc>%s/%s</loc><lastmod>%s</lastmod></url>\n' "$PUBLIC_URL" "$page" "$(date +%F)" >> "$REPO/sitemap.xml"
done
printf '</urlset>\n' >> "$REPO/sitemap.xml"
echo "   robots.txt + sitemap.xml written"

echo "== 5c. provenance manifest (repo + licence + verified hashes per artefact)"
cp "$LOCAL/provenance.json" "$REPO/data/provenance.json"
python3 - "$REPO/data/provenance.json" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
v = sum(1 for x in d.values() if x.get("verified"))
print(f"   {len(d)} artefacts, {v} verified against upstream LFS ids")
PY
leakcheck "$REPO/data/provenance.json"

echo "== 6. sanitised data export"
python3 - "$RUNS/catalogue.json" "$REPO/data/catalogue.json" <<'PY'
import json, sys
rows = json.load(open(sys.argv[1]))
out = []
for r in rows:
    r = dict(r)
    for k in ("build_path", "boot_id"):   # absolute paths and per-boot ids stay private
        r.pop(k, None)
    out.append(r)
json.dump(out, open(sys.argv[2], "w"), indent=1)
print(f"   {len(out)} rows")
PY

echo "== 6b. Polyglot run records (separate data file, never merged into the catalogue)"
cp "$DOCS/polyglot.json" "$REPO/data/polyglot.json"
python3 - "$REPO/data/polyglot.json" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
ids = [r["run_id"] for r in d["runs"]]
assert len(ids) == len(set(ids)), "duplicate polyglot run_id"
print(f"   data/polyglot.json: {len(ids)} runs")
PY
leakcheck "$REPO/data/polyglot.json"

echo "== 6c. t22v2 run records (separate data file, never merged into the catalogue)"
cp "$DOCS/t22v2.json" "$REPO/data/t22v2.json"
python3 - "$REPO/data/t22v2.json" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
runs = d.get("runs") or []
assert len(runs) == 10, f"expected 10 t22v2 runs, got {len(runs)}"
assert len({r["label"] for r in runs}) == 10, "duplicate t22v2 label"
print(f"   data/t22v2.json: {len(runs)} runs")
PY
leakcheck "$REPO/data/t22v2.json"

echo "== 7. gate"
# README counts are derived from the catalogue, never hand-maintained.
python3 - "$REPO/README.md" "$REPO/data/catalogue.json" <<'PY'
import json, re, sys
txt = open(sys.argv[1], encoding="utf-8").read()
rows = json.load(open(sys.argv[2]))
models = {r.get("model") for r in rows if r.get("model")}
when = [r["when"] for r in rows if r.get("when")]
wall = [r["wall_s"] for r in rows if r.get("wall_s")]
want = (f"{len(rows)} rows across {len(models)} model aliases, {min(when)[:10]} → {max(when)[:10]}",
        f"{len(rows)} measured rows", f"{len(wall)} that record a wall time", f"{sum(wall)/3600:.1f} hours")
for w in want:
    if w not in txt:
        print(f"FAIL: README is missing the derived count '{w}'")
        sys.exit(1)
print(f"   ok: README counts — {len(rows)} rows, {len(models)} aliases, {len(wall)} wall times, {sum(wall)/3600:.1f} h")
PY
grep -q '{{svg' "$REPO/index.html" && { echo "FAIL: unresolved figure placeholder"; exit 1; } || true
test "$(grep -c '<svg' "$REPO/index.html")" -ge 10 || { echo "FAIL: expected 10 inline figures"; exit 1; }
grep -q 'retired.html' "$REPO/index.html" || { echo "FAIL: report does not link the ledger"; exit 1; }
grep -q 'index.html'          "$REPO/retired.html" || { echo "FAIL: ledger does not link the report"; exit 1; }
grep -q 'leaderboards.html'   "$REPO/index.html"    || { echo "FAIL: report does not link the leaderboards"; exit 1; }
grep -q 'changelog.html'      "$REPO/index.html"    || { echo "FAIL: report does not link the change log"; exit 1; }
grep -q 'index.html'          "$REPO/changelog.html" || { echo "FAIL: change log does not link the report"; exit 1; }
grep -q '16gb.html'        "$REPO/index.html"    || { echo "FAIL: report does not link the 16 GiB page"; exit 1; }
grep -q 'instrument.html'  "$REPO/index.html"    || { echo "FAIL: report does not link the instrument page"; exit 1; }
grep -q 'index.html'       "$REPO/instrument.html" || { echo "FAIL: instrument page does not link the report"; exit 1; }
test "$(grep -c "<table" "$REPO/instrument.html")" -ge 5 || { echo "FAIL: instrument page should carry its tables"; exit 1; }
grep -q 'polyglot.html'    "$REPO/index.html"       || { echo "FAIL: report does not link the Polyglot instrument page"; exit 1; }
grep -q 'index.html'       "$REPO/polyglot.html"   || { echo "FAIL: Polyglot instrument page does not link the report"; exit 1; }
test "$(grep -c "<table" "$REPO/polyglot.html")" -ge 5 || { echo "FAIL: Polyglot instrument page should carry its tables"; exit 1; }
grep -q 'Polyglot pass@2 by evaluation set' "$REPO/index.html" || { echo "FAIL: report lost the Polyglot figure"; exit 1; }
grep -q 'data/polyglot.json' "$REPO/polyglot.html" || { echo "FAIL: Polyglot page does not point at its data"; exit 1; }
grep -q 't22v2-instrument.html' "$REPO/index.html" || { echo "FAIL: report does not link the t22v2 instrument page"; exit 1; }
grep -q 'evalplus-instrument.html' "$REPO/index.html" || { echo "FAIL: report does not link the EvalPlus page"; exit 1; }
grep -q 'index.html' "$REPO/t22v2-instrument.html" || { echo "FAIL: t22v2 page does not link the report"; exit 1; }
grep -q 'index.html' "$REPO/evalplus-instrument.html" || { echo "FAIL: EvalPlus page does not link the report"; exit 1; }
grep -q 'data/t22v2.json' "$REPO/t22v2-instrument.html" || { echo "FAIL: t22v2 page does not point at its data"; exit 1; }
test "$(grep -c '<table' "$REPO/t22v2-instrument.html")" -ge 5 || { echo "FAIL: t22v2 page should carry its tables"; exit 1; }
test "$(grep -c '<table' "$REPO/evalplus-instrument.html")" -ge 5 || { echo "FAIL: EvalPlus page should carry its tables"; exit 1; }
grep -q 't22v2-instrument.html' "$REPO/leaderboards.html" || { echo "FAIL: leaderboards do not link the t22v2 page"; exit 1; }
grep -q 'evalplus-instrument.html' "$REPO/leaderboards.html" || { echo "FAIL: leaderboards do not link the EvalPlus page"; exit 1; }
grep -q 't22v2-instrument.html' "$REPO/sitemap.xml" || { echo "FAIL: sitemap has no t22v2 page"; exit 1; }
grep -q 'evalplus-instrument.html' "$REPO/sitemap.xml" || { echo "FAIL: sitemap has no EvalPlus page"; exit 1; }
grep -q 'index.html'       "$REPO/16gb.html"     || { echo "FAIL: 16 GiB page does not link the report"; exit 1; }
test "$(grep -c '<svg' "$REPO/16gb.html")" -ge 6 || { echo "FAIL: 16 GiB page should inline 6 figures"; exit 1; }
! grep -q 'missing figure' "$REPO/16gb.html"     || { echo "FAIL: 16 GiB page has an unresolved figure"; exit 1; }
python3 "$REPO/scripts/check-prose.py" "$REPO/strix-halo-llm-testing.md" "$REPO/changelog.md" "$RUNS" \
    || { echo "FAIL: a prose score disagrees with the matrix"; exit 1; }
python3 "$REPO/scripts/check-derived.py" "$REPO/16gb-vram.md" "$HOME/bench/16gb/matrix.json" "$RUNS" "$REPO/16gb.html" \
    || { echo "FAIL: 16 GiB page prose disagrees with the archive"; exit 1; }
python3 "$REPO/scripts/check-crosspage.py" "$REPO/strix-halo-llm-testing.md" "$REPO/16gb-vram.md" "$HOME/bench/16gb/matrix.json" "$RUNS/catalogue.json" \
    || { echo "FAIL: 16 GiB page and master report disagree on coverage"; exit 1; }
grep -q 'index.html'          "$REPO/leaderboards.html" || { echo "FAIL: leaderboards do not link the report"; exit 1; }
for pg in index 16gb leaderboards instrument polyglot t22v2-instrument evalplus-instrument changelog retired; do
  grep -q 'rel="license"' "$REPO/$pg.html" || { echo "FAIL: $pg.html has no rel=license link"; exit 1; }
  grep -q '"license":"https://creativecommons.org/licenses/by/4.0/"' "$REPO/$pg.html" || { echo "FAIL: $pg.html has no JSON-LD license"; exit 1; }
done
grep -q 'retired.html' "$REPO/leaderboards.html" || { echo "FAIL: leaderboards do not link the ledger"; exit 1; }
test "$(grep -c '<table' "$REPO/leaderboards.html")" -ge 8 || { echo "FAIL: expected at least 8 leaderboard tables"; exit 1; }
for f in "$REPO"/*.md "$REPO"/*.html "$REPO"/tools/*.py "$REPO"/tools/*.md; do leakcheck "$f"; done
# The report now carries its own version line, so it can be quoted without the change log. Keep the two
# from drifting: the header version must be the newest changelog entry, and both pages must state one.
VER_REPORT=$(grep -oE '^\s*-\s*\*\*Document version:\*\* \*\*[0-9]+\.[0-9]+\*\*' "$REPO/strix-halo-llm-testing.md" | grep -oE '[0-9]+\.[0-9]+' | head -1 || true)
VER_CHANGELOG=$(grep -oE '^### Version [0-9]+\.[0-9]+' "$DOCS/strix-halo-changelog.md" | head -1 | grep -oE '[0-9]+\.[0-9]+' || true)
[ -n "$VER_REPORT" ] || { echo "FAIL: report header has no 'Document version' line"; exit 1; }
[ "$VER_REPORT" = "$VER_CHANGELOG" ] || { echo "FAIL: report says v$VER_REPORT, newest changelog entry is v$VER_CHANGELOG"; exit 1; }
VER_16=$(grep -oE '^\s*-\s*\*\*Document version:\*\* \*\*[0-9]+\.[0-9]+\*\*' "$REPO/16gb-vram.md" | grep -oE '[0-9]+\.[0-9]+' | head -1 || true)
[ -n "$VER_16" ] || { echo "FAIL: 16 GiB page has no 'Document version' line"; exit 1; }
VER_CFF=$(grep -oE '^version: *[0-9]+\.[0-9]+' "$REPO/CITATION.cff" | grep -oE '[0-9]+\.[0-9]+' | head -1 || true)
[ "$VER_CFF" = "$VER_REPORT" ] || { echo "FAIL: CITATION.cff says v$VER_CFF, report is v$VER_REPORT"; exit 1; }
echo "   ok: versions — report v$VER_REPORT (== newest changelog entry == CITATION.cff), 16 GiB page v$VER_16"
echo "   ok: report $(stat -c%s "$REPO/index.html") B / $(grep -c '<svg' "$REPO/index.html") figures," \
     "ledger $(stat -c%s "$REPO/retired.html") B, cross-linked"
echo "== done — review 'git diff', then commit"
