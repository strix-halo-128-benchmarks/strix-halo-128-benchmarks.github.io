# EvalPlus on the Strix Halo roster: HumanEval+ and MBPP+ results for ten models
> **© 2026 Dom Ashworth (https://github.com/barmynon) · strix-halo-128-benchmarks.** Text, figures and data: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — reuse and quote with credit, a link to the licence, and a note of any changes. Scripts: [MIT](https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io/blob/main/LICENSE-MIT). Model weights keep their own licences. **Cite:** Dom Ashworth, *Local LLM benchmarks on AMD Strix Halo (gfx1151), and the 16 GiB VRAM class* (2026), https://strix-halo-128-benchmarks.github.io/ — see `CITATION.cff`.

> **Part of the local LLM report:** [results and the model matrix](index.html) · [leaderboards by axis](leaderboards.html) · [t21 instrument](instrument.html) · [t22v2 instrument](t22v2-instrument.html) · [Aider Polyglot](polyglot.html) · [change log](changelog.html). This page reports the auxiliary EvalPlus code screen — HumanEval+ and MBPP+ results for ten models.


**Document version:** 1.0 · **Date:** 1 January 2027 · **Instrument:** EvalPlus 0.3.1 (HumanEval+ 164 tasks, MBPP+ 378 tasks; greedy temperature 0.0, one sample per task) · **Models:** 10, the rows with a completed Aider Polyglot FULL-225 run

This page reports the EvalPlus results for the ten local models that have a completed Aider
Polyglot FULL-225 row. EvalPlus is an auxiliary, historical code screen: it asks the 2021
HumanEval and MBPP prompts and grades the generated functions against the original tests (base)
and the EvalPlus extra tests (plus). It is not a peer ranking beside the [Aider Polyglot
report](polyglot.html), the [t21 instrument](instrument.html) or the [t22v2 instrument](t22v2-instrument.html), and no composite is formed with them. Every number here traces to a
run file or command named in section 6.

## 1. What EvalPlus is and where it sits

EvalPlus takes two single-turn code benchmarks — HumanEval, 164 Python function-completion
tasks, and MBPP, 378 short Python problems — and adds many more tests to each task than the
originals carry. A model is scored twice on the same generated code: base pass rate against the
original tests, and plus pass rate against the original tests together with the EvalPlus
additions. The gap between the two is the point of the instrument: base scores overstate
functional correctness by 10.3 to 14.8 percentage points on this roster (section 4).

The screen is auxiliary because the prompts are old and single-turn. HumanEval and MBPP date
from 2021, so their solutions may sit in pre-training data in ways a 2026 exercise set does not;
EvalPlus's added tests test the code more thoroughly, not the model on unseen problems. Each
task is one prompt and one reply with no tools, no repository and no second turn. A high score
is evidence that the model writes working Python at interview-exercise scale under the official
EvalPlus prompt; it says nothing about repository editing, tool use or multi-turn behaviour,
which the [Aider Polyglot](polyglot.html), [t21](instrument.html) and
[t22v2](t22v2-instrument.html) instruments cover. The main report's core HumanEval axis
(§7.2 of the [main report](index.html)) grades the original 164 tasks under the harness's own
prompt and cap conventions; EvalPlus base scores are close in spirit but are a separate run.

## 2. Method: models, recipes and scoring

Ten rows were measured — every model with a completed Polyglot FULL-225 run, the same roster as
the t22v2 page. All ten are Mixture-of-Experts checkpoints served by `llama-server` on the
Strix Halo iGPU; each row is a serving configuration (quantisation, build and reasoning mode
differ), not a controlled architecture comparison.

**Table 1 — The ten models and the serving recipe of each row.** Labels are the harness labels
used by the hwinfo panes and the run files. The `gpt-oss-20b` file contributes two rows, one at
reasoning effort auto and one at effort low.

| Model (label) | File and quantisation | Build | Reasoning | Max tokens | Run phase |
|---|---|---|---|---|---|
| `qwen38fn-q3kx` | Qwen3.8-Flash-Next UD-Q3_K_XL, 4 shards | halo-box-strix fork | off | 2048 | solo |
| `qwen38fn` | Qwen3.8-Flash-Next UD-IQ3_XXS, 4 shards | halo-box-strix fork | off | 2048 | solo |
| `qwen38fn-abl` | Qwen3.8-Flash-Next GSQ-RCO abliterated IQ3_S, 2 shards | halo-box-strix fork | off | 2048 | solo |
| `groot19b` | GrootTeam Groot-19B-A3B-261023 Q4_K_M | halo-box-strix fork | off | 2048 | pilot |
| `qwen38-35b-distill` | Qwen3.8-35B-A3B-Distill Q4_K_M | halo-box-strix fork | off | 2048 | beside |
| `minicpm-v47` | MiniCPM-V-4.7-35B-A3B Q6_K plus mmproj | upstream-master-bolt | off | 2048 | beside |
| `gptoss20b` | gpt-oss-20b MXFP4 | halo-box-strix fork | auto | 4096 | pilot |
| `ornith-mtpv2-ice` | Ornith-1.5-35B-A3B-Abliterated-MTPv2-21G-ICE | halo-box-strix fork | off | 2048 | beside |
| `gptoss120b` | gpt-oss-120b MXFP4 | halo-box-strix fork | auto | 4096 | solo |
| `gptoss20b-low` | gpt-oss-20b MXFP4 (same file as `gptoss20b`) | halo-box-strix fork | auto, effort low | 4096 | beside |

Generation used the official EvalPlus chat prompt — the instruction prefix "Please provide a
self-contained Python script that solves the following problem in a markdown code block:"
followed by the task prompt in a fenced Python block, with leading and trailing whitespace
stripped — and the official `evalplus.sanitize` sanitiser. Temperature was 0.0 and one sample
was drawn per task, matching the greedy pass@1 convention the public EvalPlus leaderboard
reports for chat models. Scoring ran the official `evalplus.evaluate` over each model's two
sample files; the evaluator executes model-generated Python, so it ran inside a Bubblewrap
sandbox with the network unshared and only the run directory writable. No failure is dropped:
the denominators are all 164 and 378 tasks in every row.

**Table 2 — Data, decoding and scoring settings shared by all ten rows.**

| Setting | Value |
|---|---|
| Datasets | HumanEval+ 164 tasks (dataset hash `fe585eb4df8c88d844eeb463ea4d0302`), MBPP+ 378 tasks (dataset hash `ee43ecabebf20deef4bb776a405ac5b1`) |
| Prompt | Official EvalPlus chat prompt (instruction prefix plus fenced task prompt, `.strip()`) |
| Sampling | Greedy temperature 0.0, one sample per task |
| Context | n_ctx 8192; max_tokens 2048 with reasoning off, 4096 with reasoning auto or low |
| Sanitiser | Official `evalplus.sanitize` |
| Evaluator | Official `evalplus.evaluate`, datasets evaluated sequentially, `--parallel 6` |
| Sandbox | `bwrap --unshare-net`, read-only root, writable run directory |
| Time limits | `min_time_limit` 1.0 s, `gt_time_limit_factor` 4.0 |
| Versions | EvalPlus 0.3.1, Python 3.14.9, Bubblewrap 0.13.1 |
| Scores | Base and plus pass@1; combined plus is pooled over 542 tasks; macro is the arithmetic mean of the two dataset plus percentages; 95% Wilson interval on the pooled count |
| Wall | From start of generation to end of evaluation over both datasets |

Two aggregate conventions are used in the tables. Combined plus pools the 542 tasks and so
weights MBPP+ at 378/542 (69.7%) and HumanEval+ at 164/542 (30.3%). Macro averages the two
dataset percentages equally. Because every model scores 10.4 to 16.6 percentage points lower on
MBPP+ than on HumanEval+, the pooled figure is 2.1 to 3.3 points lower than the macro figure in
every row; both are reported, and the combined plus score is the primary sort.

## 3. Results

All ten runs completed with exit code 0 and every task produced a sample. The highest raw
combined count is `qwen38fn-q3kx` at 462 of 542 (85.2%); the lowest is `gptoss20b-low` at 393
of 542 (72.5%); the spread is 12.7 percentage points. Across the ten rows, 4,353 of 5,420
task-passes succeeded (80.3%; 4,987 base, 92.0%).

**Table 3 — EvalPlus results, one row per model, sorted by combined plus score and then label.**
Plus is base tests plus EvalPlus extra tests; the 95% interval is Wilson on the pooled 542
tasks. Trunc counts tasks whose reply ended at the token limit (`finish_reason` length). Wall
is the runner's total over generation and evaluation: `qwen38fn-q3kx`, `qwen38fn`,
`qwen38fn-abl` and `gptoss120b` ran solo with the three resident models stopped; `groot19b`
and `gptoss20b` ran in the pilot with residents up; `qwen38-35b-distill`, `minicpm-v47`,
`ornith-mtpv2-ice` and `gptoss20b-low` ran beside the residents. Wall is therefore not a speed
comparison.

| Model | Reasoning / cap | HE base | HE plus | MBPP base | MBPP plus | Combined plus | Combined base | Macro | Plus 95% CI | Trunc | Wall |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `qwen38fn-q3kx` | off / 2048 | 158/164 | 155/164 | 360/378 | 307/378 | 462/542 (85.2%) | 518/542 (95.6%) | 87.8% | 82.0–88.0 | 1 | 62 min |
| `qwen38fn` | off / 2048 | 159/164 | 155/164 | 355/378 | 303/378 | 458/542 (84.5%) | 514/542 (94.8%) | 87.3% | 81.2–87.3 | 3 | 60 min |
| `qwen38fn-abl` | off / 2048 | 160/164 | 155/164 | 351/378 | 299/378 | 454/542 (83.8%) | 511/542 (94.3%) | 86.8% | 80.4–86.6 | 1 | 68 min |
| `groot19b` | off / 2048 | 160/164 | 152/164 | 350/378 | 297/378 | 449/542 (82.8%) | 510/542 (94.1%) | 85.7% | 79.4–85.8 | 16 | 73 min |
| `qwen38-35b-distill` | off / 2048 | 154/164 | 148/164 | 343/378 | 293/378 | 441/542 (81.4%) | 497/542 (91.7%) | 83.8% | 77.9–84.4 | 3 | 26 min |
| `minicpm-v47` | off / 2048 | 156/164 | 149/164 | 336/378 | 287/378 | 436/542 (80.4%) | 492/542 (90.8%) | 83.4% | 76.9–83.6 | 3 | 44 min |
| `gptoss20b` | auto / 4096 | 152/164 | 142/164 | 346/378 | 283/378 | 425/542 (78.4%) | 498/542 (91.9%) | 80.8% | 74.8–81.7 | 12 | 116 min |
| `ornith-mtpv2-ice` | off / 2048 | 149/164 | 143/164 | 335/378 | 282/378 | 425/542 (78.4%) | 484/542 (89.3%) | 80.9% | 74.8–81.7 | 1 | 37 min |
| `gptoss120b` | auto / 4096 | 147/164 | 136/164 | 343/378 | 274/378 | 410/542 (75.6%) | 490/542 (90.4%) | 77.7% | 71.9–79.1 | 4 | 189 min |
| `gptoss20b-low` | low / 4096 | 147/164 | 138/164 | 326/378 | 255/378 | 393/542 (72.5%) | 473/542 (87.3%) | 75.8% | 68.6–76.1 | 1 | 71 min |

## 4. What the numbers show

The top of the table is a cluster, not a ranked ladder. The three `qwen38fn` rows — three
different quantisations of the same base family, one abliterated — stand four to eight tasks
apart (462, 458, 454 of 542). On the identical 542 tasks, the exact McNemar test gives nominal
two-sided p-values of 0.39 (`qwen38fn-q3kx` vs `qwen38fn`), 0.48 (`qwen38fn` vs `qwen38fn-abl`)
and 0.15 (`qwen38fn-q3kx` vs `qwen38fn-abl`); none of the three can be separated from another at
one sample. `groot19b` (449) follows five tasks behind the third Qwen row and is nominally lower than
`qwen38fn-q3kx` (exact p=0.03); `qwen38-35b-distill` (441) and `minicpm-v47` (436) are lower
still (nominal p=0.003 and p<0.0001 against `qwen38fn-q3kx`). No multiplicity correction is applied to these pairwise
p-values, and the unpaired two-row 95% band at pooled n=542 is about ±4.8 percentage points at
p≈0.80; the paired tests are the sharper check because every model answered the same tasks.

At the bottom, the two `gpt-oss-20b` arms differ by 32 tasks (425 auto vs 393 effort low;
exact p=0.0002), the one comparison here that changes only reasoning effort on the same file.
`gptoss120b` (410) falls between them and is not separated nominally from either (`gptoss20b` vs
`gptoss120b` p=0.09; `gptoss120b` vs `gptoss20b-low` p=0.09). `gptoss20b` and
`ornith-mtpv2-ice` tie at 425 of 542: their discordant sets mirror each other (35 tasks each
way, exact p=1.00), and their macro figures differ by 0.1 points only because the two tasks
they split across datasets differ by one in each direction.

The defining EvalPlus gap is base versus plus. Across the roster, base pass rate is 92.0% and
plus is 80.3%; per model the drop runs from 10.3 to 14.8 percentage points (Table 4). Almost
all of it lands on MBPP+: HumanEval+ falls by 1.8 to 6.7 points from base to plus, while MBPP+
falls by 13.0 to 18.7 points. Table 5 shows the same fact by failure class: every model fails
between 56 and 80 tasks that its code passes under the original tests but fails under the
EvalPlus additions, and 49 to 71 of those falls are in MBPP+ against 3 to 11 in HumanEval+. The
reasoning-on `gpt-oss` rows and the low-effort arm have the widest base-to-plus drops, but the
rows also differ in quantisation and cap, so the drop is a property of the serving row.

**Table 4 — Base to plus drop by dataset, in percentage points.**

| Model | HE base | HE plus | HE drop | MBPP base | MBPP plus | MBPP drop | Combined drop |
|---|---|---|---|---|---|---|---|
| `qwen38fn-q3kx` | 96.3% | 94.5% | 1.8 | 95.2% | 81.2% | 14.0 | 10.4 |
| `qwen38fn` | 97.0% | 94.5% | 2.5 | 93.9% | 80.2% | 13.7 | 10.3 |
| `qwen38fn-abl` | 97.6% | 94.5% | 3.1 | 92.9% | 79.1% | 13.8 | 10.5 |
| `groot19b` | 97.6% | 92.7% | 4.9 | 92.6% | 78.6% | 14.0 | 11.3 |
| `qwen38-35b-distill` | 93.9% | 90.2% | 3.7 | 90.7% | 77.5% | 13.2 | 10.3 |
| `minicpm-v47` | 95.1% | 90.9% | 4.2 | 88.9% | 75.9% | 13.0 | 10.4 |
| `gptoss20b` | 92.7% | 86.6% | 6.1 | 91.5% | 74.9% | 16.6 | 13.5 |
| `ornith-mtpv2-ice` | 90.9% | 87.2% | 3.7 | 88.6% | 74.6% | 14.0 | 10.9 |
| `gptoss120b` | 89.6% | 82.9% | 6.7 | 90.7% | 72.5% | 18.2 | 14.8 |
| `gptoss20b-low` | 89.6% | 84.1% | 5.5 | 86.2% | 67.5% | 18.7 | 14.8 |

**Table 5 — Failure classes across the 542 tasks.** Base fails fail the original tests;
plus-only fails pass the base tests and fail at least one EvalPlus extra test; truncated counts
tasks with `finish_reason` length, of which the last column also fails plus.

| Model | Base fails | Plus-only HE | Plus-only MBPP | Plus-only total | Truncated | Truncated and failing |
|---|---|---|---|---|---|---|
| `qwen38fn-q3kx` | 24 | 3 | 53 | 56 | 1 | 1 |
| `qwen38fn` | 28 | 4 | 52 | 56 | 3 | 3 |
| `qwen38fn-abl` | 31 | 5 | 52 | 57 | 1 | 1 |
| `groot19b` | 32 | 8 | 53 | 61 | 16 | 11 |
| `qwen38-35b-distill` | 45 | 6 | 50 | 56 | 3 | 2 |
| `minicpm-v47` | 50 | 7 | 49 | 56 | 3 | 3 |
| `gptoss20b` | 44 | 10 | 63 | 73 | 12 | 11 |
| `ornith-mtpv2-ice` | 58 | 6 | 53 | 59 | 1 | 0 |
| `gptoss120b` | 52 | 11 | 69 | 80 | 4 | 4 |
| `gptoss20b-low` | 69 | 9 | 71 | 80 | 1 | 1 |

Truncation is small: 45 of 5,420 task replies across the roster (0.8%) hit the token limit, the
16 in `groot19b` and 12 in `gptoss20b` being the only rows above four. Thirty-seven of the 45
also fail plus, so the cap cost those tasks their pass; removing the 45 truncated replies from the
pass count entirely would move combined plus by at most 1.6 percentage points (`groot19b` and
`gptoss20b`; 0.6 or less for every other row), and they are kept as failures.

Wall times reflect the queue conditions, not model speed alone: the four solo rows ran with the
resident models stopped, while the pilot and beside rows shared the GPU with three residents.
Even so, the extremes are large (`gptoss120b` 189 min against `qwen38-35b-distill` 26 min),
and the reasoning-on rows took longer than the fastest reasoning-off rows.

## 5. Noise, limits and what this cannot tell you

- **Contamination and age.** HumanEval and MBPP are 2021 prompts and may be in the training
  data of models measured in 2026. EvalPlus adds tests to catch shallow solutions; it does not
  make the tasks new. Treat this as a screen of Python correctness on known prompts, not a
  measure of generalisation.
- **One sample, greedy decoding.** Each task has one temperature-0 sample, as the EvalPlus
  greedy convention specifies. There is no pass@k, no sampling-variance estimate, and no
  temperature sensitivity check; small row differences (a few tasks) are within what one
  sample can resolve.
- **Paired tasks, unpaired bands.** All ten rows answered the same 542 tasks, so head-to-head
  comparisons are paired. The unpaired band quoted in section 4 is an illustrative benchmark
  only; the exact McNemar p-values are nominal, without a multiple-comparison correction.
  Intervals in Table 3 are Wilson intervals for one row, not difference intervals.
- **Rows are serving configurations, not models.** Quantisation differs (Q3_K_XL, IQ3_XXS,
  IQ3_S, Q4_K_M, Q6_K with mmproj, MXFP4), reasoning mode and cap differ, and two rows share one
  file at different effort levels. The table cannot attribute a difference to architecture,
  quantisation or reasoning mode.
- **Auxiliary scope.** Single-turn function completion only; no repository editing, no tools,
  no multi-turn loops, no long-context use. EvalPlus does not enter the main report's axis
  rankings, its aggregate tables or the t22v2/Polyglot orderings.
- **Environment.** Runs used EvalPlus 0.3.1 on Python 3.14.9 with Bubblewrap 0.13.1; the upstream
  package git revision was not recorded, while both dataset hashes are recorded per run. The
  evaluator runs model-written code, sandboxed with the network unshared and a read-only root.
- **No leaderboard comparisons.** Published EvalPlus figures come from other software versions,
  prompts and sampling settings; this page does not compare its numbers with them.

## 6. Provenance and reproduce

- **Run files:** `~/bench/runs/evalplus/evalplus-<label>.json`, ten files, each with a
  `summary` block and 542 per-task rows (`base_pass`, `plus_pass`, `finish_reason`, `trunc`,
  `raw_len`, `sanitized_len`, `seg`). Per-model samples and `_eval_results.json` files sit in
  `~/bench/runs/evalplus/<label>/`.
- **Summary generator:** `python3 ~/bench/evalplus_summary.py` prints the tables and paired
  comparisons on this page from the ten run files (`~/bench/runs/evalplus/summary-table.txt`
  holds the last output).
- **Runner:** `~/bench/evalplus_run.py`, invoked per row as
  `~/.venvs/evalplus/bin/python ~/bench/evalplus_run.py --port 8182 --label <label> --alias
  <alias> --datasets humaneval,mbpp --max-tokens <2048|4096> --reasoning <off|auto|low>
  --parallel 6 --recipe '<phase>; reasoning=...; fork build' --status ~/bench/evalplus_status.json
  --out runs/evalplus/evalplus-<label>.json`. The runner resumes per task from the sample
  `.jsonl`, moves any stale `*_eval_results.json` aside before evaluating (never passes
  `--i_just_wanna_run`), and wraps `evalplus.evaluate` in
  `bwrap --unshare-net` with a read-only root and the run directory writable.
- **Queue:** `~/bench/evalplus_queue.sh pilot|solo|beside`, resume-safe (it skips a label whose
  run file exists; `FORCE=1` redoes it). Solo ran with `~/llama-local/llama-guard-hold on` and
  the three residents stopped; the pilot and beside phases ran with residents up. The log is
  `~/bench/logs/evalplus-batch.log` and the batch lines are in
  `~/bench/runs/evalplus/batch-results.txt`.
- **Instrument identity:** EvalPlus 0.3.1 in `~/.venvs/evalplus` (Python 3.14.9), datasets
  HumanEval+ 164 (hash `fe585eb4df8c88d844eeb463ea4d0302`) and MBPP+ 378 (hash
  `ee43ecabebf20deef4bb776a405ac5b1`), timeouts `min_time_limit` 1.0 s and
  `gt_time_limit_factor` 4.0, prompt and sanitiser as in Table 2.
- **Pane and reviews:** the read-only view is the EvalPlus tab of the local hwinfo page
  (`~/the hardware monitor/evalplus.py`, `~/bench/runs/evalplus/`); it shows queue, runs and
  per-task detail. The instrument design review (2026-12-31, NOT READY with four MUSTs, all
  fixed before the pilot) and the results-page design review (2027-01-01, READY with MUST-FIX
  wording points applied here) are under `~/docs/consultations/`:
  `2026-12-31-evalplus-instrument-DESIGN.md` and `2026-12-31-evalplus-instrument-review.{txt,json}`,
  and `2027-01-01-evalplus-results-DESIGN.md` and
  `2027-01-01-evalplus-results-review.{txt,json}`.

## 7. Appendix — per-dataset ledger

The per-dataset percentages and Wilson intervals behind Table 3 are listed here for reference;
the combined score pools both datasets and weights MBPP+ at 69.7%.

**Table 6 — Per-dataset plus and base rates with 95% Wilson intervals.** Macro is the
arithmetic mean of the two plus percentages (a derived column), not a separately measured score.

| Model | HE+ plus | HE+ base | HE+ 95% CI | MBPP+ plus | MBPP+ base | MBPP+ 95% CI | Macro |
|---|---|---|---|---|---|---|---|
| `qwen38fn-q3kx` | 155/164 (94.5%) | 158/164 (96.3%) | 89.9–97.1 | 307/378 (81.2%) | 360/378 (95.2%) | 77.0–84.8 | 87.8% |
| `qwen38fn` | 155/164 (94.5%) | 159/164 (97.0%) | 89.9–97.1 | 303/378 (80.2%) | 355/378 (93.9%) | 75.8–83.9 | 87.3% |
| `qwen38fn-abl` | 155/164 (94.5%) | 160/164 (97.6%) | 89.9–97.1 | 299/378 (79.1%) | 351/378 (92.9%) | 74.7–82.9 | 86.8% |
| `groot19b` | 152/164 (92.7%) | 160/164 (97.6%) | 87.6–95.8 | 297/378 (78.6%) | 350/378 (92.6%) | 74.2–82.4 | 85.7% |
| `qwen38-35b-distill` | 148/164 (90.2%) | 154/164 (93.9%) | 84.7–93.9 | 293/378 (77.5%) | 343/378 (90.7%) | 73.0–81.4 | 83.8% |
| `minicpm-v47` | 149/164 (90.9%) | 156/164 (95.1%) | 85.5–94.4 | 287/378 (75.9%) | 336/378 (88.9%) | 71.4–80.0 | 83.4% |
| `gptoss20b` | 142/164 (86.6%) | 152/164 (92.7%) | 80.5–91.0 | 283/378 (74.9%) | 346/378 (91.5%) | 70.3–79.0 | 80.8% |
| `ornith-mtpv2-ice` | 143/164 (87.2%) | 149/164 (90.9%) | 81.2–91.5 | 282/378 (74.6%) | 335/378 (88.6%) | 70.0–78.7 | 80.9% |
| `gptoss120b` | 136/164 (82.9%) | 147/164 (89.6%) | 76.4–87.9 | 274/378 (72.5%) | 343/378 (90.7%) | 67.8–76.7 | 77.7% |
| `gptoss20b-low` | 138/164 (84.1%) | 147/164 (89.6%) | 77.8–88.9 | 255/378 (67.5%) | 326/378 (86.2%) | 62.6–72.0 | 75.8% |

---

*Source, data and build scripts: [github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io](https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io). Auxiliary screen, not a ranking axis. Harness: official EvalPlus prompt, sanitiser and evaluator, greedy temperature 0.0, one sample per task.*

*Licence and citation: © 2026 Dom Ashworth (github.com/barmynon), strix-halo-128-benchmarks. Text, figures and data are CC BY 4.0 — reuse with credit, a link to the licence (https://creativecommons.org/licenses/by/4.0/), and a note of any changes. Scripts are MIT. Cite via `CITATION.cff` or: Dom Ashworth, Local LLM benchmarks on AMD Strix Halo (gfx1151), and the 16 GiB VRAM class (2026), https://strix-halo-128-benchmarks.github.io/. Benchmarks belong to their authors (HumanEval MIT; MMLU-Pro MIT; IFEval Apache-2.0); the t21 items are this project's own and CC BY 4.0.*
