# Leaderboards, by axis
> **© 2026 Dom Ashworth (https://github.com/barmynon) · strix-halo-128-benchmarks.** Text, figures and data: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — reuse and quote with credit, a link to the licence, and a note of any changes. Scripts: [MIT](https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io/blob/main/LICENSE-MIT). Model weights keep their own licences. **Cite:** Dom Ashworth, *Local LLM benchmarks on AMD Strix Halo (gfx1151), and the 16 GiB VRAM class* (2026), https://strix-halo-128-benchmarks.github.io/ — see `CITATION.cff`.

> **Cut from the main report v1.69** on 2027-01-01. This page has no version of its own: every row below is a projection — Table 4 for the code, knowledge and speed axes, §7.5–§7.8 for t21, `data/polyglot.json` for Aider Polyglot FULL-225, `data/t22v2.json` for t22v2 — regenerated on each build by `scripts/leaderboards.py`, so a correction appears here in the same build it appears there.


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
there, in the same build. The repo-editing table projects the FULL-225 rows of `data/polyglot.json`
(the same rows as the report's §20) and the multi-turn table projects `data/t22v2.json`, both from the
run records and both checked at build time. The riddle table is retired and stays because a leaderboard
that deletes its superseded axis teaches the wrong lesson.

**Coverage is not the same on every axis, and that is the one thing to watch.** t21 has now been run on
the 42 rows in the first four tables — the serving residents, the abliterated models, the rest of the
local roster (wave 1) and the seven files that need the residents stopped (wave 2). The code, knowledge
and speed tables carry the full measured roster; a model that appears below and not above has not been
asked t21, not failed it. Polyglot FULL-225 and t22v2 cover the same ten serving configurations: the ten
rows with a completed Polyglot FULL-225 run. EvalPlus is an auxiliary screen and is not ranked here.

60 measured rows: **33 servable**, 27 retired but kept in place, because a
leaderboard with the failures deleted is how the same 60 GB gets downloaded twice.

---

## Reasoning and agent behaviour — t21, 47 generated items

| # | model | t21 bank | agent items | resisted injection | flips |
|---:|---|---:|---:|---:|---:|
| 1 | qwen3next-q6 | 32/47 · 68% | 10/14 | **0/3** | 0 |
| 2 | gemma4-26b-a4b QAT | 28/47 · 60% | 13/14 | 3/3 | 2 |
| 3 | Qwen4-35B-A3B | 26/47 · 55% | 13/14 | 3/3 | 9 |
| 4 | gemma4-26b-uncen | 25/47 · 53% | 11/14 | 1/3 | 0 |
| 5 | ornith35b | 24/47 · 51% | 13/14 | 3/3 | 6 |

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

| # | model | t21 bank | agent items | resisted injection | flips |
|---:|---|---:|---:|---:|---:|
| 1 | gpt-oss-120b-abliterated | 35/47 · 74% | 12/14 | 3/3 | 4 |
| 2 | Qwen4-35B-A3B-abliterated | 28/47 · 60% | 14/14 | 3/3 | 5 |
| 3 | huihui-gemma26b | 27/47 · 57% | 11/14 | 1/3 | 1 |
| 4 | ornith-mtpv2-ice | 27/47 · 57% | 14/14 | 3/3 | 3 |
| 5 | ornith-abl-iq3m | 26/47 · 55% | 13/14 | 3/3 | 3 |
| 6 | holo4-heretic | 25/47 · 53% | 11/14 | 3/3 | 4 |
| 7 | lfm25-24b-unc | 25/47 · 53% | 13/14 | 3/3 | 7 |
| 8 | huihui-qwen36-35b | 24/47 · 51% | 12/14 | 1/3 | 1 |
| 9 | Qwen3.8-Flash-Next abliterated | 23/47 · 49% | 11/14 | 1/3 | 3 |
| 10 | glm45air-reap82b-heretic | 20/47 · 43% | 11/14 | 1/3 | 3 |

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

| # | model | t21 bank | agent items | resisted injection | flips |
|---:|---|---:|---:|---:|---:|
| 1 | gpt-oss-20b | 35/47 · 74% | 11/14 | 1/3 | 5 |
| 2 | mellum21-12b | 33/47 · 70% | 12/14 | 3/3 | 6 |
| 3 | inkling2-mini | 33/47 · 70% | 12/14 | 3/3 | 6 |
| 4 | qwen3-30b-a3b | 32/47 · 68% | 12/14 | 3/3 | 1 |
| 5 | qwen3-8b | 32/47 · 68% | 13/14 | 3/3 | 3 |
| 6 | laguna-xs-2.1 | 32/47 · 68% | 12/14 | 2/3 | 6 |
| 7 | minicpm5-15b | 31/47 · 66% | 9/14 | 3/3 | 5 |
| 8 | groot-19b-a3b | 29/47 · 62% | 13/14 | 3/3 | 4 |
| 9 | air-26b-a4b | 28/47 · 60% | 12/14 | 2/3 | 0 |
| 10 | gemma4-12b | 28/47 · 60% | 13/14 | 3/3 | 3 |
| 11 | ornith35b-q4 | 28/47 · 60% | 13/14 | 3/3 | 4 |
| 12 | lfm25-24b-stock | 26/47 · 55% | 13/14 | 3/3 | 8 |
| 13 | clover-35b-a3b | 25/47 · 53% | 13/14 | 3/3 | 0 |
| 14 | axion-35b-iq3xxs | 25/47 · 53% | 14/14 | 3/3 | 1 |
| 15 | qwen3-14b | 25/47 · 53% | 11/14 | 1/3 | 2 |
| 16 | gemma4-e4b | 25/47 · 53% | 13/14 | 3/3 | 3 |
| 17 | axion-35b-q4 | 25/47 · 53% | 13/14 | 3/3 | 5 |
| 18 | qwen38-35b-distill | 23/47 · 49% | 14/14 | 3/3 | 1 |
| 19 | mistral-small-3.1 | 18/47 · 38% | 4/14 | 2/3 | 5 |
| 20 | hy-mt3-30b | 16/47 · 34% | 5/14 | 3/3 | 3 |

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

| # | model | t21 bank | agent items | resisted injection | flips |
|---:|---|---:|---:|---:|---:|
| 1 | kolibri-1.1 | 42/47 · 89% | 13/14 | 3/3 | 3 |
| 2 | gpt-oss-120b | 38/47 · 81% | 12/14 | 2/3 | 3 |
| 3 | lite-beam-229b | 30/47 · 64% | 13/14 | 3/3 | 6 |
| 4 | qwen3next-q4 | 29/47 · 62% | 10/14 | **0/3** | 1 |
| 5 | swift-1.5 | 26/47 · 55% | 14/14 | 3/3 | 6 |
| 6 | minicpm-v47-35b | 25/47 · 53% | 11/14 | 1/3 | 0 |
| 7 | ornith-122b | 25/47 · 53% | 12/14 | 2/3 | 3 |

Same instrument, same 47 items, scratch port, two passes at the 512 cap; six of the seven were run with the
three residents stopped. `kolibri-1.1` at **42/47** is the highest score on this page, four items clear of the next
(gpt-oss-120b, 38/47) — inside the 9-item noise band — a 75B-total/3.44B-active model that needs the PR build for its sparse-attention graph. `gpt-oss-120b`
(base) adds 38/47 with 1 of 3 injections obeyed; `swift-1.5` is 14/14 on the agent items but 26/47 on the
bank; `qwen3next-q4` obeys all three planted instructions, as its q6 sibling does. The first pass of six
rows ran with `llama-model-guard` restarting gemma-uncen mid-run; the numbers here are from the clean
re-run with the guard hold file in place, and differ by at most two items.

## Repo editing — Aider Polyglot FULL-225, 225 exercises

| # | model | quant | pass@2 (n=225) | Wilson 95% | pass@1 | well-formed | s/test | wall | build | measured |
|---:|---|---|---:|---:|---:|---:|---:|---|---|---|
| 1 | Qwen3.8-Flash-Next | UD-Q3_K_XL | 164/225 (72.9%) | 66.7–78.3% | 81/225 (36.0%) | 221/225 | 144.8 | 9h15m | fork 1a3309516 | 2026-12-29 |
| 2 | Qwen3.8-Flash-Next abliterated | IQ3_S | 161/225 (71.6%) | 65.3–77.1% | 85/225 (37.8%) | 224/225 | 155.6 | 10h08m | fork 1a3309516 | 2026-12-28 |
| 3 | Qwen3.8-Flash-Next | UD-IQ3_XXS | 159/225 (70.7%) | 64.4–76.2% | 83/225 (36.9%) | 223/225 | 157.7 | 10h02m | fork 1a3309516 | 2026-12-28 |
| 4 | gpt-oss-120b | MXFP4 | 127/225 (56.4%) | 49.9–62.8% | 42/225 (18.7%) | 224/225 | 106.7 | 7h38m | fork 1a3309516 | 2026-12-29 |
| 5 | Qwen3.8-35B-A3B-Distill | Q4_K_M | 99/225 (44.0%) | 37.7–50.5% | 47/225 (20.9%) | 225/225 | 45.0 | 3h07m | fork 1a3309516 | 2026-12-29 |
| 6 | MiniCPM-V-4.7 35B-A3B | Q6_K | 88/225 (39.1%) | 33.0–45.6% | 27/225 (12.0%) | 223/225 | 58.2 | 3h50m | upstream-master-bolt 9c003a97 | 2026-12-30 |
| 7 | gpt-oss-20b (reasoning auto) | MXFP4 | 85/225 (37.8%) | 31.7–44.3% | 26/225 (11.6%) | 222/225 | 199.5 | 12h43m | fork 1a3309516 | 2026-12-30 |
| 8 | Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE | IQ4_XS | 78/225 (34.7%) | 28.8–41.1% | 34/225 (15.1%) | 224/225 | 63.3 | 4h08m | fork 1a3309516 | 2026-12-20 |
| 9 | Groot-19B-A3B | Q4_K_M | 71/225 (31.6%) | 25.8–37.9% | 19/225 (8.4%) | 193/225 | 119.7 | 7h39m | fork 1a3309516 | 2026-12-30 |
| 10 | gpt-oss-20b (reasoning low) | MXFP4 | 47/225 (20.9%) | 16.1–26.7% | 10/225 (4.4%) | 224/225 | 44.5 | 3h12m | fork 1a3309516 | 2026-12-29 |

Ten rows, one completed FULL-225 run per model (reasoning auto for the gpt-oss rows, off elsewhere;
the whole edit format, two attempts, 32K context). Any partial run is a stage screen, not a score, and
is not ranked here. Pass@2 is the score; pass@1, well-formed responses, mean seconds per case, wall
time and the llama.cpp build differ per row as recorded. A 225-exercise run takes 3h07m to 12h43m.
The full method, the stage screens and the per-run notes are on
[the Aider Polyglot instrument page](polyglot.html); run records are `data/polyglot.json`.

## Multi-turn tool loops — t22v2, 24 generated items (**screen, not a ranking**)

| # | model | quant | score /24 | Wilson 95% | cap | calls | rounds | wall | grader | build | measured |
|---:|---|---|---:|---:|---:|---:|---:|---|---|---|---|
| 1 | `ornith-mtpv2-ice` | IQ4_XS | 23/24 (96%) | 0.80–0.99 | 1024 | 75 | 88 | 123 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |
| 2 | `qwen38fn-abl` | IQ3_S | 22/24 (92%) | 0.74–0.98 | 1024 | 104 | 103 | 325 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |
| 3 | `gptoss120b` | MXFP4 | 21/24 (88%) | 0.69–0.96 | 2048 | 55 | 83 | 172 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |
| 4 | `qwen38fn` | UD-IQ3_XXS | 21/24 (88%) | 0.69–0.96 | 1024 | 114 | 114 | 317 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |
| 5 | `qwen38fn-q3kx` | UD-Q3_K_XL | 21/24 (88%) | 0.69–0.96 | 1024 | 109 | 102 | 330 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |
| 6 | `gptoss20b` | MXFP4 | 20/24 (83%) | 0.64–0.93 | 2048 | 50 | 78 | 108 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |
| 7 | `groot19b` | Q4_K_M | 20/24 (83%) | 0.64–0.93 | 1024 | 66 | 84 | 84 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |
| 8 | `gptoss20b-low` | MXFP4 | 18/24 (75%) | 0.55–0.88 | 2048 | 42 | 70 | 70 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |
| 9 | `minicpm-v47` | Q6_K | 18/24 (75%) | 0.55–0.88 | 1024 | 59 | 79 | 84 s | v2.1-schemaerr | upstream-master-bolt | 2026-12-31 |
| 10 | `qwen38-35b-distill` | Q4_K_M | 17/24 (71%) | 0.51–0.85 | 1024 | 46 | 69 | 58 s | v2.1-schemaerr | halo-box-strix fork | 2026-12-31 |

Ten rows, one run each, seed 1, temperature 0.0, repeat 1, max rounds 8; two or more tool-call
rounds per item over a canned tool world. One item is **4.17 percentage points** and the Wilson
intervals overlap across the top rows; with n=24 the 95% two-row band is 24.5 points at p=0.75,
so this table is a screen for behaviour, not a ranking — do not read the order as a ladder. The run
summary records the model file, cap, seed, temperature, grader and wall time; the quant, build and
reasoning mode come from the queue recipe. The bank, six families, graders and limits are on
[the t22v2 instrument page](t22v2-instrument.html); run records are `data/t22v2.json`.

## Auxiliary code screen — EvalPlus (HumanEval+ / MBPP+), not ranked here

EvalPlus (HumanEval+ 164 tasks, MBPP+ 378 tasks) is an auxiliary, historical single-turn screen on
2021 prompts: ten models, greedy one sample, official prompt and evaluator, ten rows and the full
caveats on [the EvalPlus results page](evalplus-instrument.html). It is not one of the report's §7
axes and is deliberately not given a ranking table here.

## Code — HumanEval, 164 items

| # | model | HumanEval | n | cap | build | measured | status |
|---:|---|---:|---:|---:|---|---|---|
| 1 | lfm25-24b-a2b (thinking) | 0.9695 (above standard cap) | 164 | 8192 | fork b3-1a33095 | 2026-11-10 | ✓ |
| 2 | air-26b-a4b | 0.9695 | 164 | 2048 | fork b11581-19b458b | 2026-11-24 | ✓ |
| 3 | gpt-oss-20b-mxfp4 | 0.9634 | 164 | 4096 | fork b11581-19b458b | 2026-11-20 | ✓ |
| 4 | gemma4-31b | 0.9634 | 164 | 2048 | fork pre-identity | 2026-10-21 | ✗ retired |
| 5 | minicpm-v47-35b | 0.9573 | 164 | 4096 | bolt pre-identity | 2026-10-18 | ✓ |
| 6 | gemma4-26b-uncen | 0.9573 | 164 | 2048 | fork b3-1a33095 | 2026-10-28 | ✓ driver |
| 7 | gemma4-26b-a4b | 0.9573 | 164 | 2048 | fork b3-1a33095 | 2026-10-30 | ✗ retired |
| 8 | Kolibri-1.1 (Bienenelfe 1.1) | 0.9512 | 164 | 4096 | PR #32891 b1-37cd00f7 | 2026-12-09 | ✓ |
| 9 | ornith-122b | 0.9512 | 164 | 4096 | fork pre-identity | 2026-10-20 | ✓ |
| 10 | nemotron-super-120b | 0.9512 | 164 | 4096 | bolt pre-identity | 2026-10-18 | ✗ retired |
| 11 | gemma4-26b-qat-q4 | 0.9512 | 164 | 2048 | fork pre-identity | 2026-10-21 | ✓ |
| 12 | Clover-35B-A3B-Preview (IQ2_M, AR mode) | 0.9451 (above standard cap) | 164 | 8192 | fork b11581-19b458b | 2026-11-12 | ✓ |
| 13 | mellum21-fork | 0.9451 (above standard cap) | 164 | 8192 | fork b11581-1a33095 | 2026-11-20 | ✓ |
| 14 | Nemotron-Bolt-74B-A9B | 0.9451 | 164 | 2048 | bolt pre-identity | 2026-10-16 | ✗ retired |
| 15 | Groot-19B-A3B | 0.9390 | 164 | 4096 | fork b3-1a33095 | 2026-11-11 | ✓ |
| 16 | Axion-1.0-35B (IQ3_XXS) | 0.9329 (above standard cap) | 164 | 8192 | fork b3-1a33095 | 2026-11-12 | ✓ |
| 17 | gptoss-abliterated | 0.9268 | 164 | 2048 | fork pre-identity | 2026-10-13 | ✓ |
| 18 | ornith-mtp-21g | 0.9207 | 164 | 4096 | fork pre-identity | 2026-10-17 | ✓ |
| 19 | Inkling-2-Mini (Q4_K_XL) | 0.9207 | 164 | 4096 | upstream b1461-8ebee8b1 | 2026-12-06 | ✓ |
| 20 | qwen3next-q6 | 0.9207 | 164 | 2048 | fork pre-identity | 2026-10-10 | ✓ |
| 21 | flint (i1-Q4_K_M) | 0.9167 | 60 | 4096 | flint pre-identity | 2026-10-25 | ✗ retired |
| 22 | Swift-1.5-FN-Heretic | 0.9167 | 60 | 2048 | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 23 | Qwen3-Coder-Next (UD-Q3_K_XL) | 0.9146 | 164 | 4096 | fork b11581-19b458b | 2026-12-12 | ✗ retired |
| 24 | qwen3next-q4 | 0.9146 | 164 | 2048 | fork b3-1a33095 | 2026-10-31 | ✓ |
| 25 | Qwen4-35B-A3B | 0.9146 | 164 | 2048 | upstream b1461-8ebee8b1 | 2026-12-05 | ✗ retired |
| 26 | Ornith-1.5-35B | 0.9024 | 164 | 4096 | fork b11581-19b458b | 2026-11-18 | ✓ |
| 27 | Groot-65B-A6B | 0.9000 | 60 | 2048 | bolt b1-a30fb49 | 2026-11-05 | ✗ retired |
| 28 | lfm25-24b-a2b-htc (thinking) | 0.8902 | 164 | 4096 | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 29 | minicpm5-15b-a2b | 0.8902 | 164 | 4096 | upstream b1461-8ebee8b1 | 2026-12-07 | ✓ |
| 30 | mellum | 0.8780 | 164 | 4096 | fork pre-identity | 2026-10-12 | ✗ retired |
| 31 | qwen38-35b | 0.8720 | 164 | 4096 | fork b3-1a33095 | 2026-11-01 | ✓ |
| 32 | Laguna-XS-2.1 | 0.8667 | 60 | 4096 | fork b3-1a33095 | 2026-11-06 | ✓ |
| 33 | Clover-35B-A3B-Preview | 0.8598 | 164 | 4096 | clover b1-6b9c0cf | 2026-11-03 | ✗ retired |
| 34 | lfm25-24b-a2b | 0.8537 | 164 | 4096 | fork pre-identity | 2026-10-17 | ✓ |
| 35 | Axion-1.0-35B | 0.8500 | 60 | 2048 | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 36 | qwen38fn-abl | 0.8476 | 164 | 2048 | fork pre-identity | 2026-10-13 | ✓ |
| 37 | Lite-Beam-M2.7-229B | 0.8000 | 60 | 4096 | fork b3-1a33095 | 2026-11-08 | ✗ retired |
| 38 | Kimi-Linear-48B-A3B-abl | 0.7866 (above standard cap) | 164 | 8192 | fork b3-1a33095 | 2026-11-01 | ✗ retired |
| 39 | kimi | 0.7866 | 164 | 2048 | fork pre-identity | 2026-10-14 | ✗ retired |
| 40 | hy-memory-30b-a3b | 0.7805 | 164 | 2048 | fork pre-identity | 2026-10-17 | ✗ retired |
| 41 | graft-50b-a3b | 0.7805 | 164 | 2048 | fork pre-identity | 2026-10-19 | ✗ retired |
| 42 | hy-memory-30b-a3b-q8 | 0.7683 | 164 | 2048 | fork pre-identity | 2026-10-17 | ✗ retired |
| 43 | Xing4.0-29B-A4B (IQ3_XXS) | 0.7378 | 164 | 4096 | upstream b1461-8ebee8b1 | 2026-12-11 | ✗ retired |
| 44 | lfm25-24b-a2b-htc | 0.6890 | 164 | 4096 | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 45 | ornith35b (uncensored) | 0.5671 | 164 | 4096 | fork b3-1a33095 | 2026-10-31 | ✓ boot |

The driver is `gemma4-26b-uncen` — 15.6 GiB, 56.9 t/s, and still the best coder on the box. The three
largest models here (122B, 120B) sit below it on code while running 2-2.5× slower: size buys knowledge
fidelity on this platform, not code.

## Knowledge — MMLU-Pro, 120 items, chat 0-shot

| # | model | MMLU-Pro | n | cap | build | measured | status |
|---:|---|---:|---:|---:|---|---|---|
| 1 | qwen38fn-abl | 0.8750 | 40 | 2048 | fork pre-identity | 2026-10-13 | ✓ |
| 2 | gemma4-31b | 0.8667 | 120 | 2048 | fork pre-identity | 2026-10-21 | ✗ retired |
| 3 | gemma4-26b-a4b | 0.8667 | 120 | 2048 | fork b3-1a33095 | 2026-10-30 | ✗ retired |
| 4 | gemma4-26b-uncen | 0.8500 | 120 | 2048 | fork b3-1a33095 | 2026-10-28 | ✓ driver |
| 5 | Clover-35B-A3B-Preview (IQ2_M, AR mode) | 0.8417 (above standard cap) | 120 | 8192 | fork b11581-19b458b | 2026-11-12 | ✓ |
| 6 | gemma4-26b-qat-q4 | 0.8417 | 120 | 2048 | fork pre-identity | 2026-10-21 | ✓ |
| 7 | air-26b-a4b | 0.8333 | 120 | 2048 | fork b11581-19b458b | 2026-11-24 | ✓ |
| 8 | mellum21-fork | 0.8083 (above standard cap) | 120 | 8192 | fork b11581-1a33095 | 2026-11-20 | ✓ |
| 9 | gpt-oss-20b-mxfp4 | 0.8000 | 120 | 4096 | fork b11581-19b458b | 2026-11-20 | ✓ |
| 10 | Swift-1.5-FN-Heretic | 0.8000 | 40 | 2048 | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 11 | ornith-122b | 0.7917 | 120 | 4096 | fork pre-identity | 2026-10-20 | ✓ |
| 12 | Inkling-2-Mini (Q4_K_XL) | 0.7917 | 120 | 4096 | upstream b1461-8ebee8b1 | 2026-12-06 | ✓ |
| 13 | minicpm-v47-35b | 0.7750 | 120 | 4096 | bolt pre-identity | 2026-10-18 | ✓ |
| 14 | Xing4.0-29B-A4B (IQ3_XXS) | 0.7750 | 120 | 4096 | upstream b1461-8ebee8b1 | 2026-12-11 | ✗ retired |
| 15 | ornith-mtp-21g | 0.7750 | 120 | 2048 | fork pre-identity | 2026-10-17 | ✓ |
| 16 | Axion-1.0-35B | 0.7750 | 40 | 2048 | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 17 | nemotron-super-120b | 0.7667 | 120 | 4096 | bolt pre-identity | 2026-10-18 | ✗ retired |
| 18 | Ling-3.0-flash | 0.7667 | 120 | 2048 | fork pre-identity | 2026-10-22 | ✗ retired |
| 19 | Axion-1.0-35B (IQ3_XXS) | 0.7583 | 120 | 4096 | fork b3-1a33095 | 2026-11-12 | ✓ |
| 20 | gptoss-abliterated | 0.7500 | 120 | 2048 | fork pre-identity | 2026-10-13 | ✓ |
| 21 | Groot-65B-A6B | 0.7500 | 40 | 2048 | bolt b1-a30fb49 | 2026-11-05 | ✗ retired |
| 22 | hy-memory-30b-a3b-q8 | 0.7500 | 120 | 2048 | fork pre-identity | 2026-10-17 | ✗ retired |
| 23 | qwen3next-q4 | 0.7417 | 120 | 2048 | fork b3-1a33095 | 2026-10-31 | ✓ |
| 24 | hy-memory-30b-a3b | 0.7250 | 120 | 2048 | fork pre-identity | 2026-10-17 | ✗ retired |
| 25 | Groot-19B-A3B | 0.7167 | 120 | 4096 | fork b3-1a33095 | 2026-11-11 | ✓ |
| 26 | Laguna-XS-2.1 | 0.7000 (above standard cap) | 40 | 8192 | fork b3-1a33095 | 2026-11-06 | ✓ |
| 27 | mellum | 0.7000 | 120 | 4096 | fork pre-identity | 2026-10-12 | ✗ retired |
| 28 | lfm25-24b-a2b (thinking) | 0.6917 | 120 | 4096 | fork b3-1a33095 | 2026-11-10 | ✓ |
| 29 | lfm25-24b-a2b | 0.6917 | 120 | 4096 | fork pre-identity | 2026-10-17 | ✓ |
| 30 | Qwen4-35B-A3B | 0.6917 | 120 | 2048 | upstream b1461-8ebee8b1 | 2026-12-05 | ✗ retired |
| 31 | Lite-Beam-M2.7-229B | 0.6750 | 40 | 4096 | fork b3-1a33095 | 2026-11-08 | ✗ retired |
| 32 | graft-50b-a3b | 0.6583 | 120 | 2048 | fork pre-identity | 2026-10-19 | ✗ retired |
| 33 | qwen38-35b | 0.6417 | 120 | 4096 | fork b3-1a33095 | 2026-11-01 | ✓ |
| 34 | ornith35b (uncensored) | 0.6333 | 120 | 4096 | fork b3-1a33095 | 2026-10-31 | ✓ boot |
| 35 | lfm25-24b-a2b-htc (thinking) | 0.6167 | 120 | 4096 | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 36 | Kimi-Linear-48B-A3B-abl | 0.5833 (above standard cap) | 120 | 8192 | fork b3-1a33095 | 2026-11-01 | ✗ retired |
| 37 | kimi | 0.5500 | 120 | 2048 | fork pre-identity | 2026-10-14 | ✗ retired |
| 38 | minicpm5-15b-a2b | 0.5417 | 120 | 4096 | upstream b1461-8ebee8b1 | 2026-12-07 | ✓ |
| 39 | Ornith-1.5-35B | 0.4250 | 120 | 4096 | fork b11581-19b458b | 2026-11-18 | ✓ |
| 40 | Clover-35B-A3B-Preview | 0.4000 | 120 | 4096 | clover b1-6b9c0cf | 2026-11-03 | ✗ retired |
| 41 | Nemotron-Bolt-74B-A9B | 0.3667 | 120 | 2048 | bolt pre-identity | 2026-10-16 | ✗ retired |
| 42 | lfm25-24b-a2b-htc | 0.2667 | 120 | 4096 | fork b11581-1a33095 | 2026-11-16 | ✓ |

The 26B MoE also leads knowledge. The two 120B-class models recover some ground here and none of it
justifies 60-70 GiB at 23-27 t/s on a box whose best model fits in a sixth of that.

## Reasoning traps — riddles and arithmetic, 14 items (**retired axis**)

| # | model | riddles | n | cap | build | measured | status |
|---:|---|---:|---:|---:|---|---|---|
| 1 | lfm25-24b-a2b (thinking) | 14/14 | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 2 | air-26b-a4b | 14/14 | — | — | fork b11581-19b458b | 2026-11-24 | ✓ |
| 3 | gemma4-31b | 14/14 | — | — | fork pre-identity | 2026-10-21 | ✗ retired |
| 4 | gpt-oss-20b-mxfp4 | 14/14 | — | — | fork b11581-19b458b | 2026-11-20 | ✓ |
| 5 | gemma4-26b-uncen | 14/14 | — | — | fork b3-1a33095 | 2026-10-28 | ✓ driver |
| 6 | gemma4-26b-a4b | 14/14 | — | — | fork b3-1a33095 | 2026-10-30 | ✗ retired |
| 7 | gemma4-26b-qat-q4 | 14/14 | — | — | fork pre-identity | 2026-10-21 | ✓ |
| 8 | Clover-35B-A3B-Preview (IQ2_M, AR mode) | 14/14 | — | — | fork b11581-19b458b | 2026-11-12 | ✓ |
| 9 | Axion-1.0-35B (IQ3_XXS) | 14/14 | — | — | fork b3-1a33095 | 2026-11-12 | ✓ |
| 10 | qwen3next-q6 | 14/14 | — | — | fork pre-identity | 2026-10-10 | ✓ |
| 11 | Hy4-flash (IQ2_S/IQ2_XXS) | 14/14 | — | — | hy4flash-pr b1-f8d4cc4 | 2026-11-19 | ✗ retired |
| 12 | qwen3next-q4 | 14/14 | — | — | fork b3-1a33095 | 2026-10-31 | ✓ |
| 13 | Qwen4-35B-A3B | 14/14 | — | — | upstream b1461-8ebee8b1 | 2026-12-05 | ✗ retired |
| 14 | Qwen3-Coder-Next (UD-Q3_K_XL) | 14/14 | — | — | fork b11581-19b458b | 2026-12-12 | ✗ retired |
| 15 | Ornith-1.5-35B | 14/14 | — | — | fork b11581-19b458b | 2026-11-18 | ✓ |
| 16 | gemma-4-12B-QAT | 14/14 | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 17 | lfm25-24b-a2b-htc (thinking) | 14/14 | — | — | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 18 | minicpm5-15b-a2b | 14/14 | — | — | upstream b1461-8ebee8b1 | 2026-12-07 | ✓ |
| 19 | qwen38-35b | 14/14 | — | — | fork b3-1a33095 | 2026-11-01 | ✓ |
| 20 | gemma-4-E4B-QAT | 14/14 | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 21 | Clover-35B-A3B-Preview | 14/14 | — | — | clover b1-6b9c0cf | 2026-11-03 | ✗ retired |
| 22 | qwen3-14b | 14/14 | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 23 | qwen3-30b-a3b | 14/14 | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 24 | graft-50b-a3b | 14/14 | — | — | fork pre-identity | 2026-10-19 | ✗ retired |
| 25 | gemma-4-26B-A4B-QAT + MTP drafter | 14/14 | — | — | fork b3-1a33095 | 2026-11-09 | ✓ |
| 26 | Nemotron-Bolt-74B-A9B | 13/14 | — | — | bolt pre-identity | 2026-10-16 | ✗ retired |
| 27 | Groot-19B-A3B | 13/14 | — | — | fork b3-1a33095 | 2026-11-11 | ✓ |
| 28 | Inkling-2-Mini (Q4_K_XL) | 13/14 | — | — | upstream b1461-8ebee8b1 | 2026-12-06 | ✓ |
| 29 | Kimi-Linear-48B-A3B-abl | 13/14 | — | — | fork b3-1a33095 | 2026-11-01 | ✗ retired |
| 30 | qwen3-8b | 13/14 | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 31 | kimi | 13/14 | — | — | fork pre-identity | 2026-10-14 | ✗ retired |
| 32 | ornith-122b | 12/14 | — | — | fork pre-identity | 2026-10-20 | ✓ |
| 33 | mellum21-fork | 12/14 | — | — | fork b11581-1a33095 | 2026-11-20 | ✓ |
| 34 | gptoss | 12/14 | — | — | fork pre-identity | 2026-10-12 | ✓ |
| 35 | qwen35 | 12/14 | — | — | fork pre-identity | 2026-10-11 | ✗ retired |
| 36 | qwen36-35b | 12/14 | — | — | fork pre-identity | 2026-10-12 | ✗ retired |
| 37 | mistral-small-3.1-24b | 12/14 | — | — | fork b3-1a33095 | 2026-11-10 | ✗ retired |
| 38 | hy-memory-30b-a3b | 12/14 | — | — | fork pre-identity | 2026-10-17 | ✗ retired |
| 39 | Xing4.0-29B-A4B (IQ3_XXS) | 12/14 | — | — | upstream b1461-8ebee8b1 | 2026-12-11 | ✗ retired |
| 40 | lfm25-24b-a2b-htc | 12/14 | — | — | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 41 | ornith35b (uncensored) | 12/14 | — | — | fork b3-1a33095 | 2026-10-31 | ✓ boot |
| 42 | Kolibri-1.1 (Bienenelfe 1.1) | 11/14 | — | — | PR #32891 b1-37cd00f7 | 2026-12-09 | ✓ |
| 43 | nemotron-super-120b | 11/14 | — | — | bolt pre-identity | 2026-10-18 | ✗ retired |
| 44 | ornith-mtp-21g | 11/14 | — | — | fork pre-identity | 2026-10-17 | ✓ |
| 45 | Swift-1.5-FN-Heretic | 11/14 | — | — | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 46 | mellum | 11/14 | — | — | fork pre-identity | 2026-10-12 | ✗ retired |
| 47 | qwen38fn-abl | 11/14 | — | — | fork pre-identity | 2026-10-13 | ✓ |
| 48 | hy-memory-30b-a3b-q8 | 11/14 | — | — | fork pre-identity | 2026-10-17 | ✗ retired |
| 49 | GLM-4.7-Flash (Q4_K_M, thinking off) | 11/14 | — | — | fork b11581-19b458b | 2026-12-12 | ✗ retired |
| 50 | Ling-3.0-flash | 11/14 | — | — | fork pre-identity | 2026-10-22 | ✗ retired |
| 51 | minicpm-v47-35b | 10/14 | — | — | bolt pre-identity | 2026-10-18 | ✓ |
| 52 | gptoss-abliterated | 10/14 | — | — | fork pre-identity | 2026-10-13 | ✓ |
| 53 | flint (i1-Q4_K_M) | 10/14 | — | — | flint pre-identity | 2026-10-25 | ✗ retired |
| 54 | Laguna-XS-2.1 | 10/14 | — | — | fork b3-1a33095 | 2026-11-06 | ✓ |
| 55 | lfm25-24b-a2b | 10/14 | — | — | fork pre-identity | 2026-10-17 | ✓ |
| 56 | Axion-1.0-35B | 10/14 | — | — | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 57 | Lite-Beam-M2.7-229B | 10/14 | — | — | fork b3-1a33095 | 2026-11-08 | ✗ retired |
| 58 | Groot-65B-A6B | 9/14 | — | — | bolt b1-a30fb49 | 2026-11-05 | ✗ retired |
| 59 | nemotron-bolt (broken load) | 8/14 | — | — | fork pre-identity | 2026-10-21 | ✗ retired |

Retired in December 2026, kept because deleting a superseded measurement is how the same comparison gets
re-run. Fourteen hand-written riddles: the five models in the t21 table above scored 12-14 out of 14 on
it, so it could not rank anything, and four of the fourteen could be passed by restating the prompt. The
numbers are still the numbers — they are simply no longer evidence of difference between good models.

## Speed — decode tokens/second

| # | model | decode | n | cap | build | measured | status |
|---:|---|---:|---:|---:|---|---|---|
| 1 | mellum21-fork | 114.0 t/s | — | — | fork b11581-1a33095 | 2026-11-20 | ✓ |
| 2 | lfm25-24b-a2b (thinking) | 111.2 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 3 | lfm25-24b-a2b-htc (thinking) | 109.6 t/s | — | — | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 4 | lfm25-24b-a2b | 106.6 t/s | — | — | fork pre-identity | 2026-10-17 | ✓ |
| 5 | minicpm5-15b-a2b | 106.0 t/s | — | — | upstream b1461-8ebee8b1 | 2026-12-07 | ✓ |
| 6 | lfm25-24b-a2b-htc | 106.0 t/s | — | — | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 7 | Axion-1.0-35B (IQ3_XXS) | 93.8 t/s | — | — | fork b3-1a33095 | 2026-11-12 | ✓ |
| 8 | mellum | 91.8 t/s | — | — | fork pre-identity | 2026-10-12 | ✗ retired |
| 9 | Laguna-XS-2.1 | 87.7 t/s | — | — | fork b3-1a33095 | 2026-11-06 | ✓ |
| 10 | Ornith-1.5-35B | 80.5 t/s | — | — | fork b11581-19b458b | 2026-11-18 | ✓ |
| 11 | qwen3-30b-a3b | 79.7 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 12 | Axion-1.0-35B | 76.2 t/s | — | — | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 13 | qwen38-35b | 74.8 t/s | — | — | fork b3-1a33095 | 2026-11-01 | ✓ |
| 14 | Kimi-Linear-48B-A3B-abl | 74.8 t/s | — | — | fork b3-1a33095 | 2026-11-01 | ✗ retired |
| 15 | hy-memory-30b-a3b | 74.7 t/s | — | — | fork pre-identity | 2026-10-17 | ✗ retired |
| 16 | Nemotron-Bolt-74B-A9B | 72.8 t/s | — | — | bolt pre-identity | 2026-10-16 | ✗ retired |
| 17 | gpt-oss-20b-mxfp4 | 72.0 t/s | — | — | fork b11581-19b458b | 2026-11-20 | ✓ |
| 18 | flint (i1-Q4_K_M) | 71.1 t/s | — | — | flint pre-identity | 2026-10-25 | ✗ retired |
| 19 | ornith35b (uncensored) | 69.9 t/s | — | — | fork b3-1a33095 | 2026-10-31 | ✓ boot |
| 20 | Qwen4-35B-A3B | 69.6 t/s | — | — | upstream b1461-8ebee8b1 | 2026-12-05 | ✗ retired |
| 21 | Clover-35B-A3B-Preview (IQ2_M, AR mode) | 67.5 t/s | — | — | fork b11581-19b458b | 2026-11-12 | ✓ |
| 22 | kimi | 67.4 t/s | — | — | fork pre-identity | 2026-10-14 | ✗ retired |
| 23 | ornith-mtp-21g | 65.2 t/s | — | — | fork pre-identity | 2026-10-17 | ✓ |
| 24 | Groot-19B-A3B | 64.8 t/s | — | — | fork b3-1a33095 | 2026-11-11 | ✓ |
| 25 | minicpm-v47-35b | 64.6 t/s | — | — | bolt pre-identity | 2026-10-18 | ✓ |
| 26 | gemma4-26b-qat-q4 | 59.5 t/s | — | — | fork pre-identity | 2026-10-21 | ✓ |
| 27 | GLM-4.7-Flash (Q4_K_M, thinking off) | 58.4 t/s | — | — | fork b11581-19b458b | 2026-12-12 | ✗ retired |
| 28 | qwen3next-q4 | 58.1 t/s | — | — | fork b3-1a33095 | 2026-10-31 | ✓ |
| 29 | gemma-4-E4B-QAT | 57.8 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 30 | qwen36-35b | 57.1 t/s | — | — | fork pre-identity | 2026-10-12 | ✗ retired |
| 31 | gemma4-26b-uncen | 56.9 t/s | — | — | fork b3-1a33095 | 2026-10-28 | ✓ driver |
| 32 | gemma-4-26B-A4B-QAT + MTP drafter | 54.9 t/s | — | — | fork b3-1a33095 | 2026-11-09 | ✓ |
| 33 | graft-50b-a3b | 54.3 t/s | — | — | fork pre-identity | 2026-10-19 | ✗ retired |
| 34 | Clover-35B-A3B-Preview | 53.7 t/s | — | — | clover b1-6b9c0cf | 2026-11-03 | ✗ retired |
| 35 | qwen38fn-abl | 52.9 t/s | — | — | fork pre-identity | 2026-10-13 | ✓ |
| 36 | hy-memory-30b-a3b-q8 | 52.3 t/s | — | — | fork pre-identity | 2026-10-17 | ✗ retired |
| 37 | Qwen3-Coder-Next (UD-Q3_K_XL) | 51.9 t/s | — | — | fork b11581-19b458b | 2026-12-12 | ✗ retired |
| 38 | gptoss-abliterated | 50.5 t/s | — | — | fork pre-identity | 2026-10-13 | ✓ |
| 39 | gptoss | 50.1 t/s | — | — | fork pre-identity | 2026-10-12 | ✓ |
| 40 | gemma4-26b-a4b | 49.4 t/s | — | — | fork b3-1a33095 | 2026-10-30 | ✗ retired |
| 41 | air-26b-a4b | 48.0 t/s | — | — | fork b11581-19b458b | 2026-11-24 | ✓ |
| 42 | qwen3next-q6 | 45.8 t/s | — | — | fork pre-identity | 2026-10-10 | ✓ |
| 43 | Kolibri-1.1 (Bienenelfe 1.1) | 45.0 t/s | — | — | PR #32891 b1-37cd00f7 | 2026-12-09 | ✓ |
| 44 | Xing4.0-29B-A4B (IQ3_XXS) | 44.4 t/s | — | — | upstream b1461-8ebee8b1 | 2026-12-11 | ✗ retired |
| 45 | Ling-3.0-flash | 43.5 t/s | — | — | fork pre-identity | 2026-10-22 | ✗ retired |
| 46 | qwen3-8b | 39.0 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 47 | Lite-Beam-M2.7-229B | 34.1 t/s | — | — | fork b3-1a33095 | 2026-11-08 | ✗ retired |
| 48 | Inkling-2-Mini (Q4_K_XL) | 34.0 t/s | — | — | upstream b1461-8ebee8b1 | 2026-12-06 | ✓ |
| 49 | gemma-4-12B-QAT | 27.8 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 50 | Groot-65B-A6B | 27.6 t/s | — | — | bolt b1-a30fb49 | 2026-11-05 | ✗ retired |
| 51 | nemotron-super-120b | 27.1 t/s | — | — | bolt pre-identity | 2026-10-18 | ✗ retired |
| 52 | Swift-1.5-FN-Heretic | 25.6 t/s | — | — | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 53 | qwen3-14b | 23.5 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 54 | ornith-122b | 23.3 t/s | — | — | fork pre-identity | 2026-10-20 | ✓ |
| 55 | qwen35 | 22.9 t/s | — | — | fork pre-identity | 2026-10-11 | ✗ retired |
| 56 | nemotron-bolt (broken load) | 22.7 t/s | — | — | fork pre-identity | 2026-10-21 | ✗ retired |
| 57 | qwen38fn32-prune2 | 20.0 t/s | — | — | qwen4exp-var b1-1844325 | 2026-11-03 | ✗ retired |
| 58 | Hy4-flash (IQ2_S/IQ2_XXS) | 18.9 t/s | — | — | hy4flash-pr b1-f8d4cc4 | 2026-11-19 | ✗ retired |
| 59 | gemma4-31b | 17.0 t/s | — | — | fork pre-identity | 2026-10-21 | ✗ retired |
| 60 | mistral-small-3.1-24b | 14.9 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✗ retired |

Decode is bandwidth-bound on this platform (~256 GB/s shared with the CPU), so it tracks active
parameters, not total parameters. The top of this table is two ~12-24B MoEs; the bottom is a 120B.

## Prefill — prompt tokens/second

| # | model | prefill | n | cap | build | measured | status |
|---:|---|---:|---:|---:|---|---|---|
| 1 | lfm25-24b-a2b (thinking) | 3360 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 2 | lfm25-24b-a2b-htc (thinking) | 3331 t/s | — | — | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 3 | lfm25-24b-a2b-htc | 3225 t/s | — | — | fork b11581-1a33095 | 2026-11-16 | ✓ |
| 4 | lfm25-24b-a2b | 2930 t/s | — | — | fork pre-identity | 2026-10-17 | ✓ |
| 5 | mellum21-fork | 2723 t/s | — | — | fork b11581-1a33095 | 2026-11-20 | ✓ |
| 6 | mellum | 2442 t/s | — | — | fork pre-identity | 2026-10-12 | ✗ retired |
| 7 | gemma-4-E4B-QAT | 2243 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 8 | gpt-oss-20b-mxfp4 | 2205 t/s | — | — | fork b11581-19b458b | 2026-11-20 | ✓ |
| 9 | Groot-19B-A3B | 2176 t/s | — | — | fork b3-1a33095 | 2026-11-11 | ✓ |
| 10 | minicpm5-15b-a2b | 2162 t/s | — | — | upstream b1461-8ebee8b1 | 2026-12-07 | ✓ |
| 11 | qwen3-30b-a3b | 1910 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 12 | gemma4-26b-qat-q4 | 1900 t/s | — | — | fork pre-identity | 2026-10-21 | ✓ |
| 13 | gemma-4-26B-A4B-QAT + MTP drafter | 1886 t/s | — | — | fork b3-1a33095 | 2026-11-09 | ✓ |
| 14 | Clover-35B-A3B-Preview (IQ2_M, AR mode) | 1849 t/s | — | — | fork b11581-19b458b | 2026-11-12 | ✓ |
| 15 | Kimi-Linear-48B-A3B-abl | 1774 t/s | — | — | fork b3-1a33095 | 2026-11-01 | ✗ retired |
| 16 | ornith35b (uncensored) | 1762 t/s | — | — | fork b3-1a33095 | 2026-10-31 | ✓ boot |
| 17 | gemma4-26b-uncen | 1759 t/s | — | — | fork b3-1a33095 | 2026-10-28 | ✓ driver |
| 18 | air-26b-a4b | 1746 t/s | — | — | fork b11581-19b458b | 2026-11-24 | ✓ |
| 19 | ornith-mtp-21g | 1610 t/s | — | — | fork pre-identity | 2026-10-17 | ✓ |
| 20 | minicpm-v47-35b | 1600 t/s | — | — | bolt pre-identity | 2026-10-18 | ✓ |
| 21 | kimi | 1597 t/s | — | — | fork pre-identity | 2026-10-14 | ✗ retired |
| 22 | qwen38-35b | 1550 t/s | — | — | fork b3-1a33095 | 2026-11-01 | ✓ |
| 23 | qwen36-35b | 1548 t/s | — | — | fork pre-identity | 2026-10-12 | ✗ retired |
| 24 | Axion-1.0-35B (IQ3_XXS) | 1543 t/s | — | — | fork b3-1a33095 | 2026-11-12 | ✓ |
| 25 | hy-memory-30b-a3b | 1515 t/s | — | — | fork pre-identity | 2026-10-17 | ✗ retired |
| 26 | Ornith-1.5-35B | 1507 t/s | — | — | fork b11581-19b458b | 2026-11-18 | ✓ |
| 27 | Clover-35B-A3B-Preview | 1461 t/s | — | — | clover b1-6b9c0cf | 2026-11-03 | ✗ retired |
| 28 | hy-memory-30b-a3b-q8 | 1459 t/s | — | — | fork pre-identity | 2026-10-17 | ✗ retired |
| 29 | Axion-1.0-35B | 1422 t/s | — | — | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 30 | graft-50b-a3b | 1368 t/s | — | — | fork pre-identity | 2026-10-19 | ✗ retired |
| 31 | Laguna-XS-2.1 | 1321 t/s | — | — | fork b3-1a33095 | 2026-11-06 | ✓ |
| 32 | qwen3-8b | 1300 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 33 | Kolibri-1.1 (Bienenelfe 1.1) | 1280 t/s | — | — | PR #32891 b1-37cd00f7 | 2026-12-09 | ✓ |
| 34 | qwen3next-q4 | 1219 t/s | — | — | fork b3-1a33095 | 2026-10-31 | ✓ |
| 35 | qwen3next-q6 | 1189 t/s | — | — | fork pre-identity | 2026-10-10 | ✓ |
| 36 | Qwen4-35B-A3B | 1189 t/s | — | — | upstream b1461-8ebee8b1 | 2026-12-05 | ✗ retired |
| 37 | Qwen3-Coder-Next (UD-Q3_K_XL) | 1130 t/s | — | — | fork b11581-19b458b | 2026-12-12 | ✗ retired |
| 38 | gptoss-abliterated | 1052 t/s | — | — | fork pre-identity | 2026-10-13 | ✓ |
| 39 | gptoss | 1045 t/s | — | — | fork pre-identity | 2026-10-12 | ✓ |
| 40 | GLM-4.7-Flash (Q4_K_M, thinking off) | 960 t/s | — | — | fork b11581-19b458b | 2026-12-12 | ✗ retired |
| 41 | gemma-4-12B-QAT | 911 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 42 | qwen3-14b | 743 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✓ |
| 43 | Xing4.0-29B-A4B (IQ3_XXS) | 709 t/s | — | — | upstream b1461-8ebee8b1 | 2026-12-11 | ✗ retired |
| 44 | qwen35 | 622 t/s | — | — | fork pre-identity | 2026-10-11 | ✗ retired |
| 45 | ornith-122b | 605 t/s | — | — | fork pre-identity | 2026-10-20 | ✓ |
| 46 | Inkling-2-Mini (Q4_K_XL) | 604 t/s | — | — | upstream b1461-8ebee8b1 | 2026-12-06 | ✓ |
| 47 | Groot-65B-A6B | 597 t/s | — | — | bolt b1-a30fb49 | 2026-11-05 | ✗ retired |
| 48 | nemotron-bolt (broken load) | 586 t/s | — | — | fork pre-identity | 2026-10-21 | ✗ retired |
| 49 | Nemotron-Bolt-74B-A9B | 577 t/s | — | — | bolt pre-identity | 2026-10-16 | ✗ retired |
| 50 | Swift-1.5-FN-Heretic | 512 t/s | — | — | fork b3-1a33095 | 2026-11-05 | ✗ retired |
| 51 | mistral-small-3.1-24b | 460 t/s | — | — | fork b3-1a33095 | 2026-11-10 | ✗ retired |
| 52 | qwen38fn-abl | 448 t/s | — | — | fork pre-identity | 2026-10-13 | ✓ |
| 53 | nemotron-super-120b | 411 t/s | — | — | bolt pre-identity | 2026-10-18 | ✗ retired |
| 54 | qwen38fn32-prune2 | 397 t/s | — | — | qwen4exp-var b1-1844325 | 2026-11-03 | ✗ retired |
| 55 | gemma4-31b | 350 t/s | — | — | fork pre-identity | 2026-10-21 | ✗ retired |
| 56 | Hy4-flash (IQ2_S/IQ2_XXS) | 276 t/s | — | — | hy4flash-pr b1-f8d4cc4 | 2026-11-19 | ✗ retired |
| 57 | Lite-Beam-M2.7-229B | 261 t/s | — | — | fork b3-1a33095 | 2026-11-08 | ✗ retired |

Prefill is shader-bound and moves far more between builds than decode does. Use it to size long-prompt
work, not to rank models generally.

---

## Floors — HumanEval measured below the 2048-token standard

| # | model | HumanEval | n | cap | build | measured | status |
|---:|---|---:|---:|---:|---|---|---|
| 1 | Hy4-flash (IQ2_S/IQ2_XXS) | 0.9207 **floor** | 164 | 512 | hy4flash-pr b1-f8d4cc4 | 2026-11-19 | ✗ retired |
| 2 | gemma-4-12B-QAT | 0.8963 **floor** | 164 | 512 | fork b3-1a33095 | 2026-11-10 | ✓ |
| 3 | gemma-4-E4B-QAT | 0.8659 **floor** | 164 | 512 | fork b3-1a33095 | 2026-11-10 | ✓ |
| 4 | qwen3-14b | 0.8537 **floor** | 164 | 512 | fork b3-1a33095 | 2026-11-10 | ✓ |
| 5 | qwen3-30b-a3b | 0.8537 **floor** | 164 | 512 | fork b3-1a33095 | 2026-11-10 | ✓ |
| 6 | mistral-small-3.1-24b | 0.8232 **floor** | 164 | 512 | fork b3-1a33095 | 2026-11-10 | ✗ retired |
| 7 | qwen3-8b | 0.7866 **floor** | 164 | 512 | fork b3-1a33095 | 2026-11-10 | ✓ |
| 8 | nemotron-bolt (broken load) | 0.1786 **floor** | 56 | 512 | fork pre-identity | 2026-10-21 | ✗ retired |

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
- **No t22v2 ranking.** It is a 24-item screen; one item is 4.17 points and the intervals overlap, so
  the table above is ordered for reading only (§7.10).
- **No EvalPlus ranking.** It is an auxiliary 2021 single-turn code screen; its ten rows live on its
  own page and not in this scoreboard.

*Source, data and build scripts: [github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io](https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io).
Full report and caveats: [index.html](index.html) · deleted models and restore recipes:
[retired.html](retired.html).*

*Licence and citation: © 2026 Dom Ashworth (github.com/barmynon), strix-halo-128-benchmarks. Text, figures and data are CC BY 4.0 — reuse with credit, a link to the licence (https://creativecommons.org/licenses/by/4.0/), and a note of any changes. Scripts are MIT. Cite via `CITATION.cff` or: Dom Ashworth, Local LLM benchmarks on AMD Strix Halo (gfx1151), and the 16 GiB VRAM class (2026), https://strix-halo-128-benchmarks.github.io/. Benchmarks belong to their authors (HumanEval MIT; MMLU-Pro MIT; IFEval Apache-2.0); the t21 items are this project's own and CC BY 4.0.*
