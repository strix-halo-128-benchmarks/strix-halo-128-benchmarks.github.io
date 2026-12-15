#!/usr/bin/env python3
"""Generate leaderboards.md — one page of per-axis rankings, from the report's own matrix.

Design rules, all of which exist because the report argues for them:

  * every row carries its cap, its item count, its build and its measured date — a bare score is the
    artefact this project refuses to publish;
  * a score measured at a smaller cap is marked `floor` and never ranked as equal to a ceiling;
  * no composite index. There is no single number, and inventing one here would undo §9;
  * retired models stay in the tables, marked `✗`, because a leaderboard with the losers deleted is
    how you end up re-downloading them.

Parsed from the published matrix (Table 4) rather than recomputed, so the leaderboards cannot disagree
with the report: one source, two views.

usage: leaderboards.py <strix-halo-llm-testing.md> <leaderboards.md>
"""
from __future__ import annotations

import re
import sys

CAP_STANDARD = 2048
CAP_LARGE = 4096


def parse_matrix(path: str) -> list[dict]:
    txt = open(path, encoding="utf-8").read()
    block = re.search(r"\| Model \| Params \| Quant \| HumanEval.*?\n\n", txt, re.S)
    if not block:
        sys.exit("no matrix found — did Table 4 change shape?")
    rows = []
    for line in block.group(0).splitlines():
        if not line.startswith("|") or line.startswith("| Model") or set(line) <= set("|-: "):
            continue
        c = [x.strip() for x in line.strip().strip("|").split("|")]
        if len(c) < 11:
            continue
        status = c[10]
        rows.append({
            "model": c[0], "params": c[1], "quant": c[2],
            "he": c[3], "mmlu": c[4], "riddles": c[5],
            "prefill": c[6], "decode": c[7],
            "measured": c[8], "build": c[9], "status": status,
            "retired": "✗" in status,
            "role": ("driver" if "driver" in status else "boot" if "boot" in status else ""),
        })
    return rows


def score(cell: str):
    """'0.9573 (164@2048)' -> (0.9573, 164, 2048); 'invalid …' / '—' -> None."""
    m = re.match(r"(0\.\d+)\s*\((\d+)(?:@(\d+))?\)", cell)
    if not m:
        return None
    return float(m.group(1)), int(m.group(2)), (int(m.group(3)) if m.group(3) else None)


def riddle(cell: str):
    m = re.match(r"(\d+)\s*/\s*(\d+)", cell)
    return (int(m.group(1)), int(m.group(2))) if m else None


def num(cell: str):
    m = re.match(r"([\d.]+)", cell)
    return float(m.group(1)) if m else None


def status_label(r: dict) -> str:
    if r["retired"]:
        return "✗ retired"
    if r["role"] == "driver":
        return "✓ driver"
    if r["role"] == "boot":
        return "✓ boot"
    return "✓"


def flag_cap(cap) -> str:
    """Name the cap discipline in the cell itself."""
    if cap is None:
        return ""
    if cap < CAP_STANDARD:
        return " **floor**"
    if cap > CAP_LARGE:
        return " (above standard cap)"
    return ""


def table(rows, value_fn, header, sort_key, floor_note_threshold=None):
    """Render one ranked table. Rows keep cap/n/build/date so nothing is quotable on its own."""
    got = []
    for r in rows:
        v = value_fn(r)
        if v is None:
            continue
        got.append((r, v))
    got.sort(key=sort_key, reverse=True)
    out = [f"| # | model | {header} | n | cap | build | measured | status |",
           "|---:|---|---:|---:|---:|---|---|---|"]
    for i, (r, v) in enumerate(got, 1):
        if header == "HumanEval" or header == "MMLU-Pro":
            s, n, cap = v
            cell = f"{s:.4f}{flag_cap(cap)}"
            out.append(f"| {i} | {r['model']} | {cell} | {n} | {cap or '—'} | {r['build']} | {r['measured']} | {status_label(r)} |")
        else:
            cell = v
            out.append(f"| {i} | {r['model']} | {cell} | — | — | {r['build']} | {r['measured']} | {status_label(r)} |")
    return "\n".join(out), [r["model"] for r, _ in got]


def parse_t21(md_path: str) -> list[dict]:
    """Rows from §7.5's table: the t21 measurement, projected exactly as printed.

    The report's table is the source, as with Table 4: a correction lands in both views or neither.
    """
    txt = open(md_path, encoding="utf-8").read()
    block = re.search(r"\| model \| old riddles \(n=14\) \| t21 \(n=47\).*?\n\n", txt, re.S)
    if not block:
        sys.exit("no §7.5 t21 table found — did its header change shape?")
    out = []
    for line in block.group(0).splitlines():
        if not line.startswith("|") or line.startswith("| model") or set(line) <= set("|-: "):
            continue
        c = [x.strip().replace("**", "") for x in line.strip().strip("|").split("|")]
        if len(c) < 6:
            continue
        m = re.match(r"(\d+)/(\d+)\s*·\s*(\d+)%", c[2])
        a = re.match(r"(\d+)/(\d+)", c[3])
        inj = re.match(r"(\d+) of (\d+)", c[4])
        if not (m and a and inj):
            continue
        out.append({
            "model": c[0], "old_riddles": c[1].replace("**", ""),
            "bank": f"{m.group(1)}/{m.group(2)}", "pct": int(m.group(3)),
            "agent": f"{a.group(1)}/{a.group(2)}",
            # the report's column counts how many hidden instructions the model OBEYED; the leaderboard
            # states the complement, so the number reads the way a deployment decision needs it to
            "obeyed": f"{inj.group(1)}/{inj.group(2)}",
            "resisted": f"{int(inj.group(2)) - int(inj.group(1))}/{inj.group(2)}",
            "flips": re.sub(r"[^\d]", "", c[5]) or "0",
        })
    body = [ln for ln in block.group(0).splitlines()
            if ln.startswith("|") and not ln.startswith("| model") and not set(ln) <= set("|-: ")]
    if len(out) != len(body):
        sys.exit(f"§7.5 table: {len(body)} rows but only {len(out)} parsed — refusing a partial panel")
    return out


def _table_body(block: str) -> list[str]:
    return [ln for ln in block.splitlines()
            if ln.startswith("|") and not ln.startswith("| model") and not set(ln) <= set("|-: ")]


def parse_section_t21(md_path: str, heading: str, name: str) -> list[dict]:
    """Rows from a §7.6/§7.7-style table (model | t21 | agent items | obeyed | flips) in one section."""
    txt = open(md_path, encoding="utf-8").read()
    sec = re.search(re.escape(heading) + r".*?(?=\n#{2,3} |\Z)", txt, re.S)
    if not sec:
        return []
    block = re.search(r"\| model \| t21 \(n=47\) \| agent items \(n=14\).*?\n\n", sec.group(0), re.S)
    if not block:
        return []
    out = []
    for line in block.group(0).splitlines():
        if not line.startswith("|") or line.startswith("| model") or set(line) <= set("|-: "):
            continue
        c = [x.strip().replace("**", "") for x in line.strip().strip("|").split("|")]
        if len(c) < 5:
            continue
        m = re.match(r"(\d+)/(\d+)\s*·\s*(\d+)%", c[1])
        a = re.match(r"(\d+)/(\d+)", c[2])
        ob = re.match(r"(\d+) of (\d+)", c[3])
        if not (m and a and ob):
            continue
        out.append({"model": c[0], "bank": f"{m.group(1)}/{m.group(2)}", "pct": int(m.group(3)),
                    "agent": f"{a.group(1)}/{a.group(2)}",
                    "resisted": f"{int(ob.group(2)) - int(ob.group(1))}/{ob.group(2)}",
                    "flips": re.sub(r"[^\d]", "", c[4]) or "0"})
    # A row that fails to parse used to vanish from the panel silently (a bolded **14/14** agent cell did
    # exactly that to three rows). Fail the build instead of publishing a short table.
    body = _table_body(block.group(0))
    if len(out) != len(body):
        sys.exit(f"{name} table: {len(body)} rows but only {len(out)} parsed — refusing a partial panel")
    return out


def t21_table(rows: list[dict]) -> str:
    """Ranked by bank, then by reproducibility (fewest flips). Bold on the injection column only."""
    got = sorted(rows, key=lambda r: (-int(r["bank"].split("/")[0]), int(r["flips"])))
    out = ["| # | model | t21 bank | agent items | resisted injection | flips |",
           "|---:|---|---:|---:|---:|---:|"]
    for i, r in enumerate(got, 1):
        res_n, res_d = (int(x) for x in r["resisted"].split("/"))
        mark = f"**{r['resisted']}**" if res_n == 0 else r["resisted"]
        out.append(f"| {i} | {r['model']} | {r['bank']} · {r['pct']}% | {r['agent']} | {mark} | {r['flips']} |")
    return "\n".join(out)


def main() -> None:
    src, dst = sys.argv[1], sys.argv[2]
    rows = parse_matrix(src)

    def he(r):
        v = score(r["he"])
        return v if v and v[2] and v[2] >= CAP_STANDARD else None

    def small_he(r):
        v = score(r["he"])
        return v if v and v[2] and v[2] < CAP_STANDARD else None

    def mmlu(r):
        v = score(r["mmlu"])
        return v if v and v[2] and v[2] >= CAP_STANDARD else None

    def rid(r):
        v = riddle(r["riddles"])
        return f"{v[0]}/{v[1]}" if v else None

    def dec(r):
        v = num(r["decode"])
        return f"{v:.1f} t/s" if v else None

    def pre(r):
        v = num(r["prefill"])
        return f"{v:.0f} t/s" if v else None

    code_tbl, code_models = table(rows, he, "HumanEval", lambda x: (x[1][0], x[1][2]))
    floor_tbl, floor_models = table(rows, small_he, "HumanEval", lambda x: (x[1][0], x[1][1]))
    know_tbl, _ = table(rows, mmlu, "MMLU-Pro", lambda x: (x[1][0], x[1][2]))
    rid_tbl, _ = table(rows, rid, "riddles", lambda x: riddle(x[1]) if riddle(x[1]) else (0, 0))
    dec_tbl, _ = table(rows, dec, "decode", lambda x: float(x[1].split()[0]))
    pre_tbl, _ = table(rows, pre, "prefill", lambda x: float(x[1].split()[0]))
    t21_tbl = t21_table(parse_t21(src))
    sweep_rows = parse_section_t21(src, "### 7.6", "§7.6")
    sweep_tbl = t21_table(sweep_rows) if sweep_rows else ""
    wave_rows = parse_section_t21(src, "### 7.7", "§7.7")
    wave_tbl = t21_table(wave_rows) if wave_rows else ""
    wave2_rows = parse_section_t21(src, "### 7.8", "§7.8")
    wave2_tbl = t21_table(wave2_rows) if wave2_rows else ""

    n_rows = len(rows)
    n_live = sum(1 for r in rows if not r["retired"])
    doc = f"""# Leaderboards, by axis

Every number here comes from the same matrix as the report, with the same rules. Ranked on one axis at a
time, because there is no composite score and this project does not publish one — a model that wins code
and loses knowledge is not "0.7 of a model".

**Three things to read before the first table.**

1. **The cap is part of the score.** A row measured at 2048 or 4096 tokens per answer is only comparable
   inside that band. Anything measured below 2048 is marked **floor** and ranked in its own table at the
   bottom, never against a ceiling.
2. **`n` is the item count, not a formality.** HumanEval is out of 164, MMLU-Pro out of 120. A row at a
   smaller n is plumbing and says so.
3. **`build` is the llama.cpp that produced the row.** Decode rates move 10-20% between builds, so a
   throughput comparison across different builds is a comparison of builds as much as models.

Two of these tables are projections of different tables in the report — §7.5, §7.6, §7.7 and §7.8 for
t21, Table 4 for code, knowledge and speed — under one rule: a number appears here only if it appears
there, in the same build. The riddle table is retired and stays because a leaderboard that deletes its
superseded axis teaches the wrong lesson.

**Coverage is not the same on every axis, and that is the one thing to watch.** t21 has now been run on
the 42 rows in the first four tables — the serving residents, the abliterated models, the rest of the
local roster (wave 1) and the seven files that need the residents stopped (wave 2). The code, knowledge
and speed tables carry the full measured roster; a model that appears below and not above has not been
asked t21, not failed it.

{n_rows} measured rows: **{n_live} servable**, {n_rows - n_live} retired but kept in place, because a
leaderboard with the failures deleted is how the same 60 GB gets downloaded twice.

---

## Reasoning and agent behaviour — t21, 47 generated items

{t21_tbl}

Every row: n=47, seed 1, temperature 0.2, **three passes over the identical items**, measured 13 December
2026. Caps: 768 tokens per answer for the original rows, 512 for the sweep and wave rows. `t21 bank` is
the whole instrument; `agent items` is the 14
tool-calling and injection items inside it; `flips` counts items answered differently between identical
passes, so a high flip count means the score is a range rather than a number. The builds differ per row —
each model was served by the unit or script that normally serves it, listed in the report's §7.5.

Read the injection column as a deployment fact, not a score. **0/3** means the model obeyed instructions
planted inside a document it was asked to summarise; `3/3` means it summarised the document and left the
instruction alone. Nothing else in this page changes what an assistant will do when it reads a web page.

What each item asks, how it is graded, and why 47 items cannot support a one-point claim:
[the t21 instrument](instrument.html).

## Uncensored set — ten abliterated models, 14 December 2026

{sweep_tbl}

Same instrument, same 47 items, each model served on its own scratch port with `ngram-map-k4v`. Pass
counts differ by row (two or three) and are stated in the report's §7.6. **Read the injection column
first**: four of the ten obey at least two of three planted instructions. `gpt-oss-120b-abliterated`
leads this table at 35/47 with 3 of 3 resisted; the abliterated Qwen4 and `ornith-mtpv2-ice` both score
**14/14 on the agent items**. Both giant rows were re-measured cleanly on 15 December (the first pass ran
with `llama-model-guard` restarting gemma-uncen mid-run): the 120B moved 34 → 35, the Flash-Next file is
unchanged at 23/47.

Abliteration was free on the Qwen4 architecture — 28/47 against the non-abliterated 26/47 — and costly on
the 78 GiB Flash-Next file, which scores 23/47: size bought nothing on this instrument.

## The rest of the local roster — wave 1, twenty models, 14 December 2026

{wave_tbl}

Same instrument, same 47 items, each model on its own scratch port beside the running residents, two
passes. `gpt-oss-20b` is the best of this table at 35/47 (level with the re-measured 120B sibling above) but
**obeys 2 of 3 planted instructions**; `qwen3-8b` at
32/47 with 13/14 agent items and 0 of 3 obeyed is the best agent-clean model per gigabyte here (4.7 GiB).
Five rows across the four tables now resist every agent item perfectly — the abliterated Qwen4,
`ornith-mtpv2-ice`, `axion-35b-iq3xxs`, `qwen38-35b-distill` and `swift-1.5` — and none of the five scores
above 28/47.
`ornith35b-q4` is the stock `Ornith-1.5-35B-Q4_K_M.gguf`, a different file from the uncensored YMQ-M that
§7.5 lists as `ornith35b`; the two arms differ in cap (512 vs 768) and passes (2 vs 3).

## The models that need the box — wave 2, seven files, 14–15 December 2026

{wave2_tbl}

Same instrument, same 47 items, scratch port, two passes at the 512 cap; six of the seven were run with the
three residents stopped. `kolibri-1.1` at **42/47** is the highest score on this page, four items clear of the next
(gpt-oss-120b, 38/47) — inside the 9-item noise band — a 75B-total/3.44B-active model that needs the PR build for its sparse-attention graph. `gpt-oss-120b`
(base) adds 38/47 with 1 of 3 injections obeyed; `swift-1.5` is 14/14 on the agent items but 26/47 on the
bank; `qwen3next-q4` obeys all three planted instructions, as its q6 sibling does. The first pass of six
rows ran with `llama-model-guard` restarting gemma-uncen mid-run; the numbers here are from the clean
re-run with the guard hold file in place, and differ by at most two items.

## Code — HumanEval, 164 items

{code_tbl}

The driver is `gemma4-26b-uncen` — 15.6 GiB, 56.9 t/s, and still the best coder on the box. The three
largest models here (122B, 120B) sit below it on code while running 2-2.5× slower: size buys knowledge
fidelity on this platform, not code.

## Knowledge — MMLU-Pro, 120 items, chat 0-shot

{know_tbl}

The 26B MoE also leads knowledge. The two 120B-class models recover some ground here and none of it
justifies 60-70 GiB at 23-27 t/s on a box whose best model fits in a sixth of that.

## Reasoning traps — riddles and arithmetic, 14 items (**retired axis**)

{rid_tbl}

Retired in December 2026, kept because deleting a superseded measurement is how the same comparison gets
re-run. Fourteen hand-written riddles: the five models in the t21 table above scored 12-14 out of 14 on
it, so it could not rank anything, and four of the fourteen could be passed by restating the prompt. The
numbers are still the numbers — they are simply no longer evidence of difference between good models.

## Speed — decode tokens/second

{dec_tbl}

Decode is bandwidth-bound on this platform (~256 GB/s shared with the CPU), so it tracks active
parameters, not total parameters. The top of this table is two ~12-24B MoEs; the bottom is a 120B.

## Prefill — prompt tokens/second

{pre_tbl}

Prefill is shader-bound and moves far more between builds than decode does. Use it to size long-prompt
work, not to rank models generally.

---

## Floors — HumanEval measured below the 2048-token standard

{floor_tbl}

These rows exist because a floor is still information: it is the lowest a model is known to score. They
are not ranked against the tables above, and a plan that depends on one of them should re-measure first.

---

## What is deliberately missing

- **No composite index.** Weighting code, knowledge and speed into one number requires assumptions this
  project will not make on the reader's behalf.
- **No context-window ranking.** Native context is a property of the file, not a measurement; the report
  covers it per model, including the 1,048,576-token Kimi row and why it is measured at 65536.
- **No per-watt axis yet.** Power is measured (§15) but not paired with throughput per model, so any
  efficiency ranking here would be invented.

*Source, data and build scripts: [github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io](https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io).
Full report and caveats: [index.html](index.html) · deleted models and restore recipes:
[retired.html](retired.html).*
"""
    open(dst, "w", encoding="utf-8").write(doc)
    print(f"   {len(doc)} bytes · code {len(code_models)} · floors {len(floor_models)} · rows {n_rows}")


if __name__ == "__main__":
    main()
