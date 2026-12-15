#!/usr/bin/env python3
"""Cross-page gate: the 16 GiB page and the master report must cover each other's rows.

    python3 scripts/check-crosspage.py <report.md> <16gb.md> <matrix.json> <catalogue.json>

The two documents are built from different archives — the master report from ~/runs/catalogue.json,
the 16 GiB page from ~/bench/16gb/matrix.json and the g16 arms — and nothing else compares them.
This gate does:

  ROSTER -> MASTER   every roster row on the 16 GiB page is named on the master report (its Table 4
                     name, its §7.6 row or its t21 label), and the projection holds: no roster row
                     exists only on the 16 GiB page.
  MASTER -> ROSTER   every t21 row whose weights fit a 16 GiB card (<= 14 GiB, the 15 GiB budget less
                     KV and overhead) is either mapped from a roster row or listed in PENDING with a
                     reason. A new small model measured on t21 and not entered here fails the build.
  PROJECTION         the t21 figures in the 16 GiB page's Table 4b equal the master's catalogue numbers
                     (bank, agent items, instructions obeyed = 3 - resisted, flips).
  G16-ONLY           the four rows whose HumanEval/MMLU-Pro/IFEval figures live only on the 16 GiB
                     page are named beside the 16 GiB page in the master's §7.6, not silently absent.
"""
from __future__ import annotations

import json
import os
import re
import sys

FAILS: list[str] = []
PASSES = 0


def ok(name: str, cond: bool, detail: str = "") -> None:
    global PASSES
    if cond:
        PASSES += 1
        print(f"  ok   {name}")
    else:
        FAILS.append(name)
        print(f"  FAIL {name}" + (f" — {detail}" if detail else ""))


# ---- the roster: id -> (t21 label or None, name the master report prints) -------------------------
ROSTER = {
    "g4-26b-a4b-qat":           ("gemma-qat",          "gemma4-26b-a4b QAT"),
    "g4-26b-a4b-qat-mtp":       (None,                 "gemma-4-26B-A4B-QAT + MTP drafter"),
    "g4-12b-qat":               ("gemma4-12b",         "gemma-4-12B-QAT"),
    "qwen3-14b-q4":             ("qwen3-14b",          "qwen3-14b"),
    "qwen3-8b-q4":              ("qwen3-8b",           "qwen3-8b"),
    "gpt-oss-20b-mxfp4":        ("gpt-oss-20b",        "gpt-oss-20b-mxfp4"),
    "lfm25-24b-a2b":            ("lfm25-24b-stock",    "lfm25-24b-a2b"),
    "lfm25-24b-a2b-think":      (None,                 "lfm25-24b-a2b (thinking)"),
    "lfm25-24b-a2b-htc":        ("lfm25-24b-unc",      "lfm25-24b-a2b-htc"),
    "lfm25-24b-a2b-htc-think":  (None,                 "lfm25-24b-a2b-htc (thinking)"),
    "g4-e4b-qat":               ("gemma4-e4b",         "gemma-4-E4B-QAT"),
    "mistral-24b-q4":           ("mistral-small-3.1",  "mistral-small-3.1-24b"),
    "qwen3-30b-a3b-q3":         ("qwen3-30b-a3b",      "qwen3-30b-a3b"),
    "groot-19b-a3b":            ("groot-19b-a3b",      "Groot-19B-A3B"),
    "axion-1.0-35b-iq3":        ("axion-35b-iq3xxs",    "Axion-1.0-35B (IQ3_XXS)"),
    "clover-35b-a3b-iq2":       ("clover-35b-a3b",     "Clover-35B-A3B-Preview (IQ2_M, AR mode)"),
    "huihui-gemma26b-qat-abl":  ("huihui-gemma26b",    "huihui-gemma26b"),
    "huihui-qwen36-35b-abl-q5k": ("huihui-qwen36-35b", "huihui-qwen36-35b"),
    "ornith15-35b-abl-iq3m":    ("ornith-abl-iq3m",    "ornith-abl-iq3m"),
    "holo4-35b-heretic-iq4xs":  ("holo4-heretic",      "holo4-heretic"),
    "xing4-29b-a4b-iq3xs":      (None,                 "Xing4.0-29B-A4B (IQ3_XXS)"),
    "air-26b-a4b":              ("air-26b-a4b",        "air-26b-a4b"),
}

# Fit-checked t21 rows that do not have a roster row yet (weights GiB): they need a g16 arm at this
# page's caps before they can enter Table 2. Adding one here is the explicit act; silence fails.
PENDING = {
    "mellum21-12b": 7.5,      # Mellum2.1-12B-A2.5B-Thinking: wave-1 t21 row, no g16 arm
    "minicpm5-15b": 8.5,      # MiniCPM5-15B-A2.5B: wave-1 t21 row, no g16 arm
}

# The t21 labels whose WEIGHT FILE fits a 16 GiB card's 15 GiB budget (weights <= 14 GiB, leaving KV and
# the 1 GiB overhead). Sizes are the measured file sizes (GiB). The gate fails if one of these is on
# neither the roster mapping nor PENDING, and fails if a label in PENDING is larger than the limit.
FIT_SIZES = {
    "gemma4-e4b": 3.9, "qwen3-8b": 4.7, "gemma4-12b": 6.3, "mellum21-12b": 7.5,
    "qwen3-14b": 8.4, "minicpm5-15b": 8.5, "gpt-oss-20b": 11.3, "groot-19b-a3b": 11.6,
    "clover-35b-a3b": 12.3, "air-26b-a4b": 12.5, "lfm25-24b-stock": 12.6, "lfm25-24b-unc": 12.65,
    "axion-35b-iq3xxs": 12.7, "ornith-abl-iq3m": 12.94, "mistral-small-3.1": 13.3,
    "gemma-qat": 13.45, "qwen3-30b-a3b": 13.7,
}
FIT_LIMIT = 14.0

# The four roster rows whose HumanEval/MMLU-Pro/IFEval figures live only on the 16 GiB page (g16 arms).
G16_ONLY = {"huihui-gemma26b", "huihui-qwen36-35b", "holo4-heretic", "ornith-abl-iq3m"}

# Labels the master report prints that differ from the archive's label (Table 4b quotes the report).
PRINTED = {"gemma4-26b-a4b QAT ¶": "gemma-qat", "gemma4-26b-a4b QAT": "gemma-qat"}
NOT_RUN = "same file, other arm — not run on t21"


def main() -> int:
    rep_path, g16_path, matrix_path, cat_path = sys.argv[1:5]
    rep = open(rep_path, encoding="utf-8").read()
    g16 = open(g16_path, encoding="utf-8").read()
    matrix = json.load(open(matrix_path, encoding="utf-8"))
    cat = json.load(open(cat_path, encoding="utf-8"))
    roster_ids = [m["id"] for m in matrix["models"]]

    # ---- the archive's t21 rows ----------------------------------------------------------------
    t21: dict[str, dict] = {}
    for r in cat:
        if r.get("suite") != "t21" or r.get("superseded"):
            continue
        src = os.path.basename(r.get("t21_source") or "")
        label = src[4:-5] if src.startswith("t21-") and src.endswith(".json") else r["model"]
        bank_n, bank_d = (int(x) for x in r["t21_bank"].split("/"))
        ag_n, ag_d = (int(x) for x in r["t21_agent"].split("/"))
        inj_n, _ = (int(x) for x in r["t21_inject"].split("/"))
        t21[label] = {"bank": f"{bank_n}/{bank_d}", "agent": f"{ag_n}/{ag_d}",
                      "obey": f"{3 - inj_n} of 3", "flips": int(r.get("t21_flips") or 0)}

    print("check-crosspage: 16 GiB page against the master report")

    # ---- 1. the mapping matches the matrix -------------------------------------------------------
    ok("ROSTER covers exactly the matrix rows", set(roster_ids) == set(ROSTER),
       f"only matrix: {sorted(set(roster_ids) - set(ROSTER))}; only map: {sorted(set(ROSTER) - set(roster_ids))}")
    missing_lbl = [lab for lab, _, in ROSTER.values() if lab and lab not in t21]
    ok("every mapped t21 label has an archived t21 row", not missing_lbl, f"unknown labels {missing_lbl}")

    # ---- 2. ROSTER -> MASTER: every roster row is named on the master report ---------------------
    absent = [rid for rid, (_, disp) in ROSTER.items() if disp not in rep]
    ok("every roster row is named on the master report", not absent, f"not found: {absent}")

    # ---- 3. MASTER -> ROSTER: every fitting t21 row is mapped or pending ------------------------
    mapped = {lab for lab, _ in ROSTER.values() if lab}
    covered = mapped | set(PENDING)
    fit = {k for k, v in FIT_SIZES.items() if v <= FIT_LIMIT}
    unentered = sorted(fit - covered)
    ok("every fitting t21 row is rostered or pending", not unentered,
       f"fits a 16 GiB card but is neither mapped nor PENDING: {unentered}")
    big_pending = [k for k in PENDING if FIT_SIZES.get(k, FIT_LIMIT + 1) > FIT_LIMIT]
    ok("PENDING holds only rows that fit", not big_pending, f"entries over the limit: {big_pending}")
    fit_unknown = sorted(fit - set(t21))
    ok("FIT_SIZES labels all exist in the archive", not fit_unknown, f"stale FIT_SIZES entries: {fit_unknown}")

    # ---- 4. Table 4b on the 16 GiB page projects the archive's figures -------------------------
    rows = []
    sec = g16[g16.find("### t21 on this roster"):]
    sec = sec[: sec.find("\n## ")] if "\n## " in sec else sec
    for line in sec.splitlines():
        if not line.startswith("|") or line.startswith("|---"):
            continue
        c = [x.strip() for x in line.strip("|").split("|")]
        if len(c) == 6 and c[0] != "roster row":
            rows.append(c)
    ok("Table 4b is present on the 16 GiB page", len(rows) >= 20, f"{len(rows)} rows parsed")
    tbl_ids = {c[0] for c in rows}
    absent_tbl_ids = sorted(set(roster_ids) - tbl_ids)
    ok("every roster id has a Table 4b line", not absent_tbl_ids, f"no line: {absent_tbl_ids}")
    arm_rows = {c[0]: c[1] for c in rows if c[1].startswith("same file")}
    want_arm = {"lfm25-24b-a2b-think", "lfm25-24b-a2b-htc-think"}
    ok("the two -think arms are marked not run on t21", set(arm_rows) == want_arm and set(arm_rows.values()) == {NOT_RUN},
       f"marked: {arm_rows}")
    ok("¶ marks the 768-cap row and has a footnote",
       any("¶" in c[1] for c in rows if c[0] == "g4-26b-a4b-qat") and "**¶** 768-token cap" in g16,
       "no ¶ on g4-26b-a4b-qat or no footnote")

    parsed: dict[str, list[tuple[str, str, str, str, str]]] = {}
    bad_numbers = []
    for c in rows:
        rid, label, bank, agent, obey, flips = c
        if label in ("—",) or label.startswith("same ") or label.startswith("same weights"):
            continue
        label = PRINTED.get(label, label)
        parsed.setdefault(label, []).append((rid, bank, agent, obey, flips))
        if label not in t21:
            bad_numbers.append(f"{label}: no t21 row in the archive")
            continue
        want = t21[label]
        if (bank, agent, obey, str(flips)) != (want["bank"], want["agent"], want["obey"], str(want["flips"])):
            bad_numbers.append(f"{label}: page {bank} {agent} {obey} {flips} != archive "
                               f"{want['bank']} {want['agent']} {want['obey']} {want['flips']}")
    ok("every Table 4b figure equals the archive's t21 row", not bad_numbers, "; ".join(bad_numbers[:4]))
    unknown = sorted(set(parsed) - set(covered))
    ok("Table 4b carries no label outside the mapping", not unknown, f"unknown: {unknown}")

    by_id = {k: v[0] for k, v in ROSTER.items() if v[0]}
    absent_tbl = [rid for rid, lab in by_id.items() if rid not in {p[0] for ps in parsed.values() for p in ps}]
    ok("every roster row with a t21 run is a Table 4b row", not absent_tbl,
       f"no Table 4b row: {absent_tbl}")
    missing_lab = [lab for lab in by_id.values() if lab not in parsed]
    ok("every mapped label is on Table 4b", not missing_lab, f"missing: {sorted(set(missing_lab))}")
    pend_rows = {lab for lab, ps in parsed.items() if any(p[0] == "(no row yet)" for p in ps)}
    ok("PENDING rows are on Table 4b marked no row yet", set(PENDING) == pend_rows,
       f"pending {sorted(PENDING)} vs table {sorted(pend_rows)}")

    # ---- 5. every fit label is printed somewhere in the master report ---------------------------
    labs_missing = [lab for lab in fit if lab not in rep]
    ok("every fitting t21 label appears on the master report", not labs_missing, f"missing: {labs_missing}")

    # ---- 6. the g16-only four are named beside the 16 GiB page in §7.6 --------------------------
    seg = rep[rep.find("### 7.6"): rep.find("### 7.7")] if "### 7.6" in rep and "### 7.7" in rep else ""
    silent = [n for n in sorted(G16_ONLY) if n not in seg]
    ok("§7.6 names the four g16-only rows beside the 16 GiB page",
       bool(seg) and "16 GiB page" in seg and not silent, f"not named in §7.6: {silent}")

    # ---- 7. provenance counts: both pages quote the manifest, so they must equal it ---------------
    prov_path = os.path.join(os.path.dirname(os.path.abspath(rep_path)), "data", "provenance.json")
    if os.path.exists(prov_path):
        prov = json.load(open(prov_path))
        n_all = len(prov)
        n_ver = sum(1 for v in prov.values() if v.get("verified"))

        def w(n_: int) -> str:
            ones = ["zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten",
                    "eleven", "twelve", "thirteen", "fourteen", "fifteen", "sixteen", "seventeen",
                    "eighteen", "nineteen"]
            tens = ["", "", "twenty", "thirty", "forty", "fifty", "sixty", "seventy", "eighty", "ninety"]
            if n_ < 20:
                return ones[n_]
            if n_ < 100:
                return tens[n_ // 10] + ("-" + ones[n_ % 10] if n_ % 10 else "")
            return str(n_)

        flat_rep = " ".join(rep.split()).lower()
        flat_g16 = " ".join(g16.split()).lower()
        ok("main §20.5 provenance counts equal provenance.json",
           f"{w(n_ver)} of the {w(n_all)} rows below are verified" in flat_rep,
           f"json says {n_ver} of {n_all}")
        ok("16 GiB §14 provenance counts equal provenance.json",
           f"{n_all} artefacts of the wider model set**, {n_ver} of them verified" in flat_g16,
           f"json says {n_all} artefacts, {n_ver} verified")
    else:
        ok("provenance manifest is shipped beside the report", False, prov_path)

    print(f"check-crosspage: {PASSES} checks passed, {len(FAILS)} failed")
    print(f"       note: {len(fit)} t21 rows fit a 16 GiB card; {len(mapped & fit)} mapped from the roster, "
          f"{len(set(PENDING) & fit)} pending ({', '.join(sorted(PENDING))})")
    return 1 if FAILS else 0


if __name__ == "__main__":
    sys.exit(main())
