# Testing Local LLMs on AMD Strix Halo
> **© 2026 Dom Ashworth (https://github.com/barmynon) · strix-halo-128-benchmarks.** Text, figures and data: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) — reuse and quote with credit, a link to the licence, and a note of any changes. Scripts: [MIT](https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io/blob/main/LICENSE-MIT). Model weights keep their own licences. **Cite:** Dom Ashworth, *Local LLM benchmarks on AMD Strix Halo (gfx1151), and the 16 GiB VRAM class* (2026), https://strix-halo-128-benchmarks.github.io/ — see `CITATION.cff`.

> **Also published:** [Leaderboards by axis](leaderboards.html) — code, knowledge, reasoning, decode and prefill, each row with its cap and build · [The t21 instrument](instrument.html) — what each test asks, how it is graded, and what it cannot measure · [The Aider Polyglot repo-editing instrument](polyglot.html) — the coding-agent axis: exercise sets, staged gates and scoring · [Retired models — what was deleted, why, with hashes and restore recipes](retired.html) · [Change log](changelog.html) — every correction and the numbers that forced it · [16 GiB of VRAM — local LLMs](16gb.html) — what fits on a 16 GiB card, what it scores, and why the answer changes with the memory architecture.


**Why this rig exists, how it is measured, what the numbers mean, and which model to pick for what**

- **Document version:** **1.60** · 27th December 2026 · Corrections from the 27 December Gemini review: Polyglot gate-policy outcomes and counts, the contents block, credits and provenance counts
- **Host:** Minisforum **MS-S1 MAX** (product_family `MINISFORUM`, board `SHWSA`, BIOS 1.06, EC 0.15)
  · OS: CachyOS Linux · GPU: Radeon 8060S (Strix Halo, gfx1151)
- **Runtime:** llama.cpp on Vulkan · **Harness:** `~/bench` (`t21` for reasoning and agent axes, `t20` for the lm-eval axes)
- **Archive:** `~/runs/catalogue.json` · **Measurements:** 2026-10-07 → 2026-12-27
- **Roster:** 64 `.gguf` files on disk, 1,044.7 GiB including projectors, drafters and shards, checked 2026-12-26 · 33 of Table 4's rows sit on files still present
  · **Change log:** §22

## How this document is written and reviewed

This document is developed alongside the LLM tests it reports under a split writer/reviewer process. Documentation is the primary method of distribution for this work, so the process is designed to improve all the quality characteristics the document is judged by — accuracy, independence, traceability, reproducibility, clarity and consistency — as the tests are developed. The prose, tables and figures are drafted by Hermes Agent (Nous Research) running DeepSeek's `deepseek-flash`, from measurements read off this machine, and reviewed in a separate, read-only pass by Claude Opus 5.5 (`claude-opus-5-5`, Claude Code 2.1.333). Neither model produces a measurement: the runs and their result files do, and every number in the tables is recomputed from those files by a script before it is written. The separation is deliberate — neither model measures its own work or approves its own prose — and it is what underpins the accuracy and independence of the text.

**Writing (DeepSeek).** The writer session has tool access: it reads run directories and logs, derives counts and intervals in Python, regenerates figures from the same result files, edits the source, and applies review findings one at a time. It is the only one of the two that edits the document. Keeping the long, tool-heavy session with `deepseek-flash` puts the repeated context on a provider with automatic prompt caching. In the whole-document review window on 15 December 2026 (15:42–16:09 GMT), across 135 API calls with prompts from 14,594 to 481,187 tokens, 34,537,472 of 34,903,802 input tokens (98.95%) were cache reads and mean call latency was 4.32 s; 139,537 output tokens were generated (`~/.hermes/logs/agent.log`, API-call records for this session). A context compaction or a changed prefix costs one cold write: after the 06:28 GMT compaction on 16 December, cache hits were 20% on the first call, 85–90% on the next four and 97% on the sixth. Between calls, an idle-cache refresh read 286,336 cached tokens at $0.0009, against $0.041 expected saving from the cache write it prevented.

**Review (Claude).** The reviewer runs headless in a fresh Claude Code session with no write access (`Read`, `Grep`, `Glob`, `Bash` allowed; `Write`, `Edit`, `NotebookEdit` denied), a 30-turn cap and a $5 budget per pass or round. It reads a review directory containing the full source, any figure scripts and evidence, and a prompt that states what to check; it returns findings only, as numbered claims, which the writer verifies against the result files before applying any of them. Claude reviewed the two documents on 15 December 2026: the main report ran 6 turns in 448.2 s and was reported by Claude Code as $2.815; the 16 GiB page ran 6 turns in 353.3 s at $2.259. Of the main report review's input tokens 67.0% were cache reads (423,186 of 631,392) and of the 16 GiB page's 72.7% (445,604 of 612,558); output was 53,251 and 41,737 tokens, including 39,478 and 31,625 thinking tokens. Together those whole-document passes wrote 375,138 cache tokens and read 868,790. The shorter two-round review of the Ornith row on 16 December read 90.4% and 91.4% of its input from cache and was reported at $0.680 and $0.637.

**Why the split.** The division is deliberate: the writer has the machine evidence and the long context; the reviewer has independence, a focused packet and the right to say "not supported" without being able to silently edit a claim. One model drafting and approving its own prose would remove that independence; having Claude write the first draft would add a second long-context editing loop for no measurement gain. A full-document pass is used when the whole page changes; a changed row or figure gets a targeted round, with a second round to check that fixes landed and catch residuals. The reviewer gets the previous review and the changed texts, not the writer's tool transcript, which keeps its prompt short and its attention on the document. Every review finding is a claim to be checked, not a patch: the writer recomputes the arithmetic and reads the cited files before accepting it. No result is marked reviewed before the fixes are applied.

**Human review.** After every major change the operator reads the revised content personally, removes or corrects anything that does not hold, and gives the go-ahead before any version is bumped or page is published. The models draft and review; the operator owns the published text.

The figures above come from `~/reviews/2026-12-15-main/run.json`, `~/reviews/2026-12-15-16gb/run.json` and the corresponding Claude session logs, the Ornith review's `run.json` and `run2.json` under `~/reviews/2026-12-16-polyglot-ornith-gate50/`, and the `agent.log` API-call records for this session; they are per-pass and not extrapolated to other work. Caching changes cost and latency, not the measured benchmark scores.

**About this document**

*Audience:* someone deciding what to run on a 128 GB unified-memory AMD machine, and someone
checking whether the numbers are honest. *Provenance:* every figure comes from a run recorded in
`~/runs/catalogue.json`, a log file, or a query against the hardware monitor's database; nothing is
quoted from a vendor or a leaderboard. *What it is not:* a benchmark of these models in general. It
is a measurement of one machine, at one software version, at stated caps — §10.5 and §14.6 say
exactly how far that can be pushed.

**Contents**

> **How this document is written and reviewed** — the split writer/reviewer process, accuracy and independence (first section)

```
   0   Executive summary                seven claims that frame everything
   1   Why test at all                  four reasons leaderboards fail on this hardware
   2   The platform                     silicon, memory topology, active-parameter arithmetic
   3   The OS and driver stack          CachyOS / kernel / Mesa / RADV; Vulkan rather than ROCm
   4   The runtime                      three llama.cpp trees, build flags, the commit behind each
   5   Memory and quantisation          GTT, KV accounting, the quant ladder, its failure modes
   6   The serving architecture         exclusive units, the availability guard, bench isolation
   7   The harness                      seven axes (riddles retired, t21 added), the cap, artefacts
   8   How to read the results          five rules of interpretation
   9   Results                          the measured matrix and a verdict per model
  10   Extrapolation                    whether a family result transfers, and what cannot
  11   League tables                    per-axis rankings
  12   Which model for which job        job -> axis -> model, with anti-patterns
  13   Strix Halo vs Nvidia vs Apple    three memory models, bandwidth, ecosystem, who should buy what
  14   Hosted frontier models           the gap to the frontier: code, knowledge, cache, cost
  15   Power, heat and money            what a local run costs in watts and pence
  16   Uncensored and abliterated       what removing the refusal direction costs per axis
  17   DeepSeek's engine               why the hosted numbers look like that: model vs deployment
  18   For newcomers                    a build path, ten pitfalls, what this cost
  19   The same data, plotted           ten figures built from the archive
  20   Repo editing (Aider Polyglot)    staged repo-editing axis: gates, coverage, limits
  21   Appendix                         commands, port map, file map, glossary
  22   Change log                       what each edition changed, and why
  23   Credits and tooling              who measured, what wrote and reviewed the text
  24   Prior art                        the four other sources, and which question each answers

   Figures 1-25 · Tables 1-16
```
---

## 0. Executive summary

### 0.0 In plain terms

This is a test of **60 measured model rows on one small computer** — every row of the all-time matrix in §9 — a Mini-PC the size of a hardback book, with a
single AMD chip and 128 GB of shared memory. Everything here runs on that machine, offline, with no cloud
account. The question was simple: which of these models is worth using, and what does each one cost you in
speed?

**Five things came out of it.**

1. **The best all-round model on this machine is a small one.** A 26-billion-parameter model in 15.6 GiB has
   the best knowledge score among the full 120-item rows still on disk and comes within two problems of the best
   code score, and it is what answers my messages. Three on-disk rows beat it on code — a 24B thinking arm and `air-26b-a4b` at 0.9695, `gpt-oss-20b` at 0.9634 — and one knowledge row measured on 40 items beats it on knowledge. No 35B or
   120B file beats it on both axes. On the newer t21 reasoning-and-agent test the lead passes to a 75B model —
   `kolibri-1.1`, 42/47 — and the driver sits mid-table at 25/47 (§7.8).

2. **Bigger is not better, because speed comes from how much of a model runs per word.** Most modern models are
   *mixtures*: for each word they activate only a few of their many parts. A 120B model that wakes 5B parts per
   word can be faster than a dense 31B that wakes all of them — and on this machine that is the whole game,
   because the limit is how fast memory can feed the chip, not how much fits in it. `ornith-122b` and `nemotron-super` are 2.1–2.4× slower than the 26B driver; `gpt-oss-120b` is about as fast, scores lower on code and knowledge, and higher on t21 (38 vs 25/47).

3. **Coding ability and knowledge are different skills, and a model can have one without the other.** One 35B
   model I tested, Holo4-35B-A3B (deleted; change log v1.15), writes good code (0.8598) and knows almost nothing (0.3250) — it answers a multiple-choice
   question with a guess in a fifth of a second. Another is the reverse. A single "quality" score hides this, so
   every model here is scored on both, plus a set of riddles that catches models which answer confidently and
   wrongly.

4. **Squeezing a model smaller costs knowledge before it costs skill.** Compressed to 2 bits per weight, a model
   still writes code at 0.9451 but drops to 0.3667 on knowledge — the facts go first. On the other end, the 8-bit file scored within noise of the 4-bit uncensored build (0.9573 both on code; 0.8667 vs 0.8500) and ran 7.5 tokens/second slower, for 9.4 GiB more
   disk. Four bits is the sweet spot here. That is a tendency rather than a law: the 3.05 bpw block-diffusion
   row added in v1.25 keeps 0.8417 knowledge at 12.32 GiB, so depth costs facts only where the quantiser was
   trained badly — §9 and the 16 GiB page carry the counterexample.

5. **Uncensoring is usually free — but only when it is done properly.** Where a well-made uncensored build
   existed, it scored within a couple of points of the original. Where a model looked badly damaged after
   uncensoring, the real cause turned out to be aggressive compression, not the uncensoring at all.

**The newer instrument, in one paragraph.** In December a second test, t21, was added: 47 freshly generated
items — 33 puzzles and 14 agent tasks (tool choice, and whether a model ignores an instruction hidden in a
document it was asked to read) — with 2–3 passes so reproducibility is measured too (§7.5). On it `kolibri-1.1`
leads at 42/47, `gpt-oss-120b` follows at 38/47, and the 26B driver is mid-table at 25/47; five models get every
agent item right, and the three planted instructions are obeyed by some strong models and refused by others
(§7.6–§7.8). It is a different axis from code and knowledge, not a replacement for them.

**What it costs to run.** A full test sweep draws about 0.14 kWh — roughly 3.5 pence. The machine idles at
6 watts, about £13 a year. The expensive part is the time, not the electricity.

**What to use, in one line each.** Chat and general work: the 26B driver on port 8100. Bulk classification or
summarising: `qwen3-30b-a3b` at 79.7 tokens/second, or `gpt-oss-20b` at 72.0. Long context: `lfm25-24b-a2b` (1M window) or, if 9 GiB is the whole budget, `minicpm5-15b-a2b` (a 126k needle at 106.0 t/s). The 26B driver retrieved at 112,862 tokens (§24.2) and `kolibri-1.1` holds a 128k needle. Images: MiniCPM-V. Every one of those is on disk and
measured; anything that lost its slot has been deleted, and the ledger says why.

**What this cannot tell you.** Each score is 164 code problems and 120 knowledge questions, so a gap under about
6–9 points on code, or 8–11 on knowledge, is noise, not a finding — and t21 is 47 items, where one score's standard error is ±7.1 pp (±3.3
items) at p≈0.6 and an unpaired two-row comparison needs about ±20 pp (≈9 items) at 95% (§8). One machine, one version of the software, one set of settings — another box,
another build or another kernel will move speed by 10-20% while the quality scores hold. Everything below is
written to make those limits visible rather than to hide them behind a single number.

### 0.1 The technical framing

Seven claims carry the rest of the document.

1. **Leaderboards do not answer the question.** A published benchmark score tells you how a model behaves on
   someone else's hardware, at someone else's prompt length, with someone else's sampler. On a
   bandwidth-limited integrated GPU, a model that is excellent in theory can be unusable in practice — too
   slow, too large, or quietly broken by a chat template. The only score that matters is the one this machine
   produces at the caps this machine will actually serve.

2. **The binding constraint is memory bandwidth, not capacity.** With 128 GB unified and a 100 GiB
   GPU-addressable pool, almost nothing this machine can run is too big. What separates models is how many
   bytes each generated token must read: a 26B model with 4B active parameters runs ~3x faster than a 31B dense
   model of similar size. Choosing a model here is mostly choosing an active-parameter count.

3. **A cheap gate catches most bad candidates.** Three probes — non-empty reply, valid JSON, one-word answer —
   cost under a second and rejected models that scored well on published code benchmarks. Run the gate first;
   do not spend an hour on HumanEval to discover the model repeats itself.

4. **Cap-burn is not the same as being wrong.** These models are scored at a fixed generation cap. A reasoning
   model that thinks past that cap returns nothing and is marked failed. Reading a score without reading the cap
   and the burn count is how good models get discarded and bad ones kept.

5. **Quantisation on this machine is a performance decision before it is a capacity decision.** Decode is
   bandwidth-bound, so fewer bits per weight means more tokens per second — measured at +24% and +43% in two
   pairs. The conventional "quantise only to fit" framing is a CUDA habit and gives the wrong answer here.

6. **Results do not transfer across a family in the way intuition suggests.** Code scores travel within
   ±2-4pp across a family at fixed quantisation; knowledge moved by 19pp inside the qwen3.6/3.8 name
   group here (across encodings, not lineage), and speed does not transfer at all. §10 sets out exactly
   what may be inferred.

7. **The frontier's lead is axis-specific, and smaller than expected.** Measured with this harness, the best
   hosted model is 0.6pp ahead of the best local model on code and 5.8pp ahead on knowledge — both inside
   their 95% bands, so the lead is axis-specific and not yet measurable at these sizes; the cheap hosted
tier reads *below* the local 26B driver on knowledge, also inside the band. §14 has the numbers, the cache
   economics and the confounds.

### 0.2 Conventions used throughout

**`MMLU` in a compact score or table cell means MMLU-Pro** (the 120-item chat 0-shot probe described in §7.2),
never the original 14,000-item MMLU; the full name is written out wherever the distinction matters. **GTT** is
the Graphics Translation Table — the GPU-addressable window into system RAM, which on this machine is the
100 GiB pool that actually matters (§2.1), not the 8 GiB reported as VRAM. **SE** is the standard error of a
proportion, quoted whenever two scores are close enough that sampling noise could explain the gap; at n=164
that is ±2.3 pp at p=0.9, at n=120 it is ±2.7 pp (§8 has the full table). **Sizes are GiB (2³⁰ bytes);
bandwidth is GB/s, as vendors quote it; memory sold as '128 GB' is written as sold.**

### 0.3 What exists as a result

A roster of **60 measured model rows, 33 of them on files still on disk**; a deployed daily driver — the uncensored QAT Q4_K_M
build of gemma4-26b-a4b on port 8100, which since 2026-10-28 is what answers WhatsApp, with
Ornith-1.5-35B-Uncensored on :8094 as the system boot model; a documented set of models that were measured,
failed or lost their slot and were deleted, with hashes and restore recipes; and a measured comparison against
hosted frontier models that establishes how large the gap actually is. Port 8099 (the QAT Q4_0 file that was
the driver before 2026-10-28) was disabled for a time and is enabled again since 2026-12-03: both gemma
units now start at boot and sit side by side, the QAT Q4_0 as the non-uncensored fallback (§0.4).

### 0.4 Daily drivers, past and present — quick reference

Each row is a model that has actually answered for this box, in the order they held the seat, and why the
seat changed. Ports are the ones the model is served on today.

| period | model | port | why it was the driver — and why it moved |
|---|---|---|---|
| until 2026-10-17 | **qwen3next-q6** — Qwen3-Next-80B-A3B-Instruct UD-Q6_K_XL | :8083 | Best instruction-following of any large model here (IFEval 0.885 / 0.923), 14/14 on the trap probes, 45.8 t/s — the long-standing personal favourite for exactly that reason. Gave up the seat to the gemma QAT because it is faster (59.5 t/s) and far stronger on knowledge (0.8417 against 0.6058). On t21 it scores 32/47 — behind kolibri-1.1 (42/47), gpt-oss-120b (38/47) and gpt-oss-20b (35/47) — but it is the most injectable (obeyed 3 of 3), at 10/14 on the agent items. |
| 2026-10-17 → 2026-10-28 | **gemma4-26b-a4b QAT** — `gemma-4-26B_q4_0-it.gguf` (Google's QAT release) | :8099 | 4-bit is what this model was trained for, so no quality loss at 13.4 GiB: 0.9512 code, 0.8417 MMLU, 59.5 t/s, both needles, 131k context. Lost the channel seat only because its uncensored sibling measured the same on every axis. Re-enabled at boot on 2026-12-03 and now co-resident with :8100 as the non-uncensored fallback. On t21: 28/47, 13/14 agent, 0 of 3 obeyed, **2 flips**; `air-26b-a4b` matches the bank at 0 flips. |
| since 2026-10-28 | **gemma4-26b-uncen** — Gemma-4-26B-A4B QAT uncensored (HauhauCS Balanced) Q4_K_M | :8100 | The WhatsApp channel driver (the Hermes group override points here). Uncensoring cost nothing measurable: 0.9573 code, 0.8500 MMLU, 14/14 traps, 56.9 t/s, 15.6 GiB, 131k context. On t21: 25/47, 11/14 agent, obeyed 2 of 3 injected instructions, 0 flips. |
| always, from boot | **ornith35b** — Ornith-1.5-35B-Uncensored-YMQ-M IQ3_XXS | :8094 | The system boot model (`orient-ornith.service`, a system unit): the one uncensored model that comes up without the user session, so something answers before any user unit starts. Not a channel driver — the seat has never moved. |

Outside this list: Hermes' own `model.default` is a hosted model (`deepseek-flash`), so the CLI is not what
these two ports answer; "driver" here means the local model behind a channel or provider.

## 1. Why test at all — the problem this solves

The obvious approach to picking a local model is to read a leaderboard, pick the top entry that fits
in memory, and run it. That approach fails on this class of hardware for four independent reasons.

**Reason 1: the hardware changes the ranking.** Benchmarks are usually run on data-centre GPUs with
tensor cores and hundreds of GB/s of HBM bandwidth. This machine has an integrated GPU with no
tensor cores and roughly a quarter of that bandwidth. Models are not uniformly penalised: a dense
30B model and a 26B mixture-of-experts model of the same file size can differ by 4x in tokens per
second. Published scores cannot tell you which side of that cliff a model sits on.

**Reason 2: quantisation changes capability, not just size.** A model at Q4 is not the model at
BF16. Most published scores are BF16. Here, some models hold up well at 4 bits and some collapse —
one 74B model scores 0.9451 on code at 2.06 bits per weight while another 74B model *of the same
architecture family* scores 0.1786. Same nominal recipe, wildly different outcome. Only measurement
distinguishes them.

**Reason 3: served configuration is part of the result.** A model's behaviour depends on its chat
template, whether reasoning is enabled, the KV-cache quantisation, the context length it was loaded
with, and the sampling parameters the server applies. One model here failed 20 of 20 code items
purely because its thinking mode was on and consumed the entire generation budget before emitting an
answer; with thinking off it scored 0.8659. Nothing about the weights changed. Any evaluation that
does not pin the serving configuration is not reproducible.

**Reason 4: the failure mode that matters is total, not incremental.** For an agent workload, a
model that emits invalid JSON once in twenty replies is not "95% good" — it breaks the loop. Three
probes catch this class of failure in under a second. That is why the harness has a gate before the
long tests rather than after.

The goal is therefore not "which model is best" in the abstract. It is: **for each axis of
capability this machine will be asked to perform, which model is the best available that is actually
servable here, and what does it cost in speed and memory to use it.**

---

## 2. The platform: what Strix Halo actually is

The box is a **Minisforum MS-S1 MAX** — `product_family: MINISFORUM`, `product_name: MS-S1 MAX`,
`sys_vendor: Micro Computer (HK) Tech Limited`, board `SHWSA` (Meigao ODM), BIOS 1.06, EC firmware
0.15. All of that is readable from DMI on the machine itself, which is the point of quoting it: it is
checkable rather than asserted. The hostname is deliberately not published — it is the operator's, not
the hardware's.

Two numbers describe this machine and explain most of its behaviour: about 100 GiB of
GPU-addressable memory, and roughly 256 GB/s of bandwidth shared between CPU and GPU.

### 2.1 Silicon and memory

Figure 1 draws that topology — one physical pool, two address spaces.

```
   ┌─────────────────────────────────────────────────────────────────────┐
   │  AMD Ryzen AI MAX+ 395  ("Strix Halo")                              │
   │                                                                     │
   │   CPU: 16 Zen 5 cores / 32 threads        GPU: Radeon 8060S         │
   │        ~5.1 GHz boost                          RDNA 3.5, 40 CUs      │
   │                                                gfx1151               │
   │                                                no tensor cores       │
   │                                                                     │
   │   ┌───────────────────────────────────────────────────────────────┐ │
   │   │            ONE PHYSICAL MEMORY POOL — LPDDR5X                 │ │
   │   │            128 GB, 256-bit, ~256 GB/s nominal                 │ │
   │   │                                                               │ │
   │   │   ┌──────────────────┐        ┌────────────────────────────┐  │ │
   │   │   │  CPU addressable │◄──────►│  GPU addressable via GTT   │  │ │
   │   │   │  ~117 GiB usable │  same  │  up to 100 GiB (107.4 GB)  │  │ │
   │   │   └──────────────────┘  RAM   └────────────────────────────┘  │ │
   │   │                                        ▲                      │ │
   │   │                                        │ 8 GiB VRAM aperture  │ │
   │   │                                        │ (carve-out, unused)  │ │
   │   └───────────────────────────────────────────────────────────────┘ │
   └─────────────────────────────────────────────────────────────────────┘
```

Figure 1 — The memory topology: one pool, two address spaces.
Two numbers explain everything about this machine's behaviour:

- **GTT = 100 GiB.** This is the address space the GPU can map. It is not separate memory; it is the
  same LPDDR5X, mapped for the GPU. A 59 GiB model fits. A 42.9 GiB model fits with room for KV
  cache. There is no 24 GB wall to design around, which is the single biggest difference from a
  consumer Nvidia card.
- **~256 GB/s of bandwidth, shared between CPU and GPU.** Every generated
  token requires reading the active weights once. Bandwidth therefore sets the ceiling on tokens per
  second, and it is a *shared* resource: if the CPU is busy, decode slows.

### 2.2 Why this makes active parameters the key number

Figure 2 works the arithmetic: the same file at different active-parameter counts on one bandwidth.

```
   DENSE 31B at Q4 (~16.4 GiB)              MoE 26B with 4B active at Q4 (~13.4 GiB)
   ┌──────────────────────────────┐         ┌──────────────────────────────┐
   │ read ALL 16.4 GiB per token  │         │ read only the ~4B of experts │
   │                              │         │ that fire: ~2.5-3 GiB/token  │
   │      17 t/s  (measured)      │         │      49-60 t/s (measured)    │
   └──────────────────────────────┘         └──────────────────────────────┘
```

Figure 2 — Why active parameters, not parameter count, set decode speed.
The dense model is smarter on knowledge (MMLU 0.8667 vs 0.8417) and 3x slower. That trade-off, not
raw parameter count, is the central decision on this box: **you are almost always choosing between
"reads 16 GB per token" and "reads 3 GB per token"**.

Measured effective bandwidth across the roster lands between roughly 120 and 280 GB/s depending on
quantisation, expert routing and context length. That spread is why the axis tables are empirical
and why a formula will only ever predict a new model to within ~40%. Use the tables; predict with
the formula only to rule a model out.

### 2.3 Storage and paging — what the drives do and do not affect

Worth one paragraph because it is the component most often over-attributed in local-LLM write-ups.

```
   system + models   BIWIN X570 PRO 4 TB NVMe      ~1.1 TiB of GGUF live here; the root and /home
                                                   filesystems share one btrfs partition
   spare             Netac 2 TB NVMe               unmounted, no filesystem in use
   swap              /dev/zram0, 117 GiB           compressed RAM (priority 100), vm.swappiness 150
```

**Storage affects load time and nothing else measured in this report.** Decode is bound by LPDDR5X
bandwidth (~256 GB/s shared with the CPU) and prefill by shader occupancy; neither reads the SSD once
the weights are resident. A model loads from NVMe at the drive's sequential rate — a 42.9 GiB file
appears in a minute or two at the measured drive rate — and is then faulted into GTT and never re-read.

**Paging is deliberately not disk-backed.** Swap is a zram device, so any pressure costs CPU to
compress and decompress rather than NVMe reads. That distinction matters when reading a benchmark:
a model whose weights were paged out still pays a fault-in on its next request, but it pays it in
cycles, not in I/O. Every run recorded here was taken with the server's weights resident, and §5
explains how the pool is sized to keep them that way.

### 2.4 What is unusual, and what that costs

**Table 1 — What Strix Halo's properties cost.**

| Property | Consequence |
|---|---|
| 100 GiB GPU addressable | Models up to ~85 GiB are viable; 120B-class models at Q3/Q4 run |
| No tensor cores | Prompt processing (prefill) is 260-3400 t/s, far below an Nvidia card |
| Shared CPU/GPU bandwidth | Decode slows when the CPU is loaded; benches must run alone |
| iGPU only, RDNA 3.5 | ROCm support is partial; the mature path is Vulkan + llama.cpp |
| Laptop-class power | ~45-120 W package: quiet, cheap to run 24/7, no datacentre thermals |
| Unified memory | Loading a 60 GB model costs nothing but page cache; no model copying to VRAM |

The prefill number matters more than it looks. At 605 t/s prefill, a 30k-token agent prompt takes
~50 seconds before the first token appears. On this class of hardware, **long prompts are expensive
and long generations are cheap relative to a GPU** — the opposite of the instinct carried over from
Nvidia hardware.

---

## 3. The OS and driver stack

Every figure in this document was produced on CachyOS/RADV; the kernel and Mesa in force for each run are recorded in the catalogue's `kernel` field, because an older Mesa or kernel changes both correctness and speed on this GPU.

### 3.1 Verified versions

```
   Distro        CachyOS Linux (Arch-based, rolling)
   Kernel        7.3.0-5-cachyos (baseline; per-run kernel and Mesa in the catalogue)
   CPU           AMD Ryzen AI MAX+ 395 w/ Radeon 8060S — 16C/32T
   GPU           Strix Halo [Radeon 8060S] (rev c1), gfx1151, RADV STRIX_HALO
   Mesa          26.2.5-arch3.1 at measurement time; 3:26.2.5-1 after the 2026-10-27 upgrade
   Vulkan        1.4.354 (RADV), OpenGL 4.6
   Memory        117 GiB visible, GTT total 100 GiB, VRAM aperture 8 GiB
   Runtime       llama.cpp 0.5.0-dev (build 3, commit 1a33095), ggml 0.25.3 — per-flavour
                 commits for every stage are in §4.1
```
CachyOS was chosen for three practical reasons: a rolling kernel new enough to have working
`amdgpu`/RADV support for gfx1151 without patching, x86-64-v3/v4 optimised package builds, and plain
Arch tooling when something needs to be rebuilt from source. Nothing in this document depends on
CachyOS specifically — Arch, Fedora and Ubuntu 25.x all work — but the Mesa version is the one
component you cannot be behind on. Older Mesa produces wrong output or outright failures on RDNA
3.5.

### 3.2 Why Vulkan rather than ROCm or CUDA

Figure 3 places Vulkan and RADV in that stack, with no CUDA anywhere.

```
   ┌──────────────────────────────────────────────────────────────┐
   │  Application: llama-server                                   │
   ├──────────────────────────────────────────────────────────────┤
   │  ggml backend layer                                          │
   │     ggml-vulkan.so   ◄── used here: complete, stable, fast   │
   │     ggml-hip.so      ◄── partial gfx1151 support             │
   │     ggml-cpu.so      ◄── fallback, ~10x slower for decode    │
   ├──────────────────────────────────────────────────────────────┤
   │  Vulkan 1.4  →  RADV (Mesa)  →  amdgpu kernel driver         │
   │  no CUDA, no cuBLAS, no tensor cores, no vendor lock-in      │
   └──────────────────────────────────────────────────────────────┘
```

Figure 3 — The software stack: Vulkan and RADV, with no CUDA anywhere.
Every number in this document was produced on the Vulkan backend. That is a deliberate choice:

- **ROCm/HIP for gfx1151 is workable but not the mature path.** Support has improved through 2026,
  but the Vulkan backend needs no ROCm install, no version pinning, and no per-model kernel
  selection.
- **CUDA does not exist here** and neither does the CUDA software ecosystem: vLLM,
  TensorRT-LLM, flash-attention kernels, bitsandbytes — all unavailable. This is the single largest
  practical difference from an Nvidia box, and it is why the harness talks to `llama-server`'s
  OpenAI-compatible endpoint rather than to a serving framework.
- **Vulkan has one visible cost:**
  the first run of a new model or a new quantisation pays shader compilation. Benches warm up before
  measuring for exactly this reason; without the warmup, the first numbers are 2-5x too low.

---

## 4. The runtime: three llama.cpp trees and why

Three trees exist because architecture support is not uniform across llama.cpp builds, and what each
one is permitted to load is a deliberate boundary rather than an accident of history.

Figure 4 shows the three trees and what each is permitted to load.

```
   ~/llama-local/
   ├── halo-box-strix-llama.cpp   ◄── SERVES EVERY UNIT
   │     Vulkan, GGML_NATIVE, custom kernels + MTP/dflash support.
   │     Build 0.5.0-dev, commit 1a33095. This is the production binary.
   │
   ├── prism-llama.cpp            ◄── exotic quant loader
   │     PrismML `prism` branch. Required for type-142 (PQ2_0) and
   │     blockwise-Hadamard weights that stock trees reject outright.
   │
   ├── upstream-llama.cpp         ◄── reference / new-arch bench tree
   ├── krafton-llama.cpp          ◄── LLM_ARCH_RAON1 only exists here
   └── sensenova-llama.cpp        ◄── has LLM_ARCH_SENSENOVA_U1, no converter
```

Figure 4 — The three llama.cpp trees and what each is permitted to do.
Three trees exist because **architecture support is not uniform**. `ggml-org/llama.cpp` is the
reference, but a model can be released against a vendor fork months before upstream support lands;
and a quantisation can require a loader patch that upstream does not carry. Keeping the trees
separate means a new architecture can be tested without endangering the binary that serves the
WhatsApp channel.

Build flags that matter on this box (from `build/CMakeCache.txt`):

```
-DCMAKE_BUILD_TYPE=Release
-DGGML_VULKAN=ON                     # the only GPU backend used
-DGGML_NATIVE=ON                     # tune for this Zen 5 / RDNA 3.5 part
-DGGML_CCACHE=OFF                    # ccache caused stale-kernel confusion
-DLLAMA_CURL=OFF                     # no runtime downloads in server
-DVulkan_INCLUDE_DIR=~/.local/include
-DVulkan_LIBRARY=/usr/lib/libvulkan.so
```
The last two are not optional: CMake's Vulkan discovery fails (FPHSA "Could NOT find Vulkan") on
this distro without them, which is the most common build failure reported for Strix Halo.

### 4.1 Build register — the commit behind each flavour, stage by stage

A path names a tree, not a build. `halo-box-strix-llama.cpp/build/bin/libggml-vulkan.so.0.25.3` is
character-identical before and after a `git pull`, so until 2026-10-27 the archive could not say
which code produced a number. Every measurement in §9 has therefore been re-attributed to a commit
from each tree's own history and its binary timestamps, and the harness now stamps the identity of
the serving build into every run.

```
   flavour (tree)              commit      server build string                ggml  measured
   ───────────────────────────────────────────────────────────────────────────────────────────
   halo-box-strix (fork)       4b2561e48   pre-identity: version not recorded  0.25.3  10-07 → 10-14
   halo-box-strix (fork)       065cd14f8   window: binary rebuilt 10-16 09:33  0.25.3  10-15 → 10-16
   halo-box-strix (fork)       1a3309516   0.5.0-dev (b3, commit 1a33095)      0.25.3  10-16 → 11-08
   halo-box-strix (fork)       19b458b5a   0.5.0-dev (b11581, commit 1a33095)  0.25.3  11-12 → 12-15
   upstream-llama.cpp (b1461)  8ebee8b1    identity b1461-8ebee8b1              1.2.0   12-05 → 12-11
   kolibri11-pr (PR #32891)    37cd00f7    identity b1-37cd00f7                 1.1.1   12-09
   clover-llama.cpp            6b9c0cf     identity b1-6b9c0cf                  0.28.0  11-03
   hy4flash-pr                 f8d4cc4     identity b1-f8d4cc4                  1.0.0   11-19
   qwen4exp-var                1844325     identity b1-1844325                  0.22.0  11-03
   upstream-llama.cpp          69f201a     0.6.0-dev (b1, commit 69f201a)      0.26.0  10-12
   upstream-master-bolt        a30fb49     0.7.0-dev (b1, commit a30fb49)      0.27.0  10-16 → 10-19
   kolibri-halo                bfce064     0.5.0-dev (b3, commit bfce064)      0.25.3  10-14
   flint-pr (retired)          unrecoverable — tree re-cloned 10-27            0.27.0  10-21 → 10-25
   flint-llama.cpp             19cce69     0.7.0-dev (b1, commit 19cce69)      0.27.0  10-27
   krafton-llama.cpp           fb89566     0.7.0-dev (b1, commit fb89566)      0.27.0  10-25
   prism-llama.cpp             b87ca72     0.2.0-dev (b1, commit b87ca72)      0.21.0  PQ2_0 only
   sensenova-llama.cpp         d854d98     0.7.0-dev (b1, commit d854d98)      0.27.0  never loaded
   hosted (api-shim)           n/a         route pinned per model (§14.1)       n/a     10-26
   ───────────────────────────────────────────────────────────────────────────────────────────
   b = the server's build number; ggml = the libggml-vulkan ABI version it links.
```
Five things the register settles, and one it refuses to:

- **The "0.5.0-dev" version belongs to the fork, not to the project.** Rows measured on the same day
  on `upstream-master-bolt` ran 0.7.0-dev, two minor versions ahead, because the trees are
  independent checkouts rather than branches of one repository. A score is not portable across
  flavours, and the ggml ABI moves with the flavour: 0.21 to 1.2.0 across this roster.
- **The fork has served more than one HEAD since 11-12.** `Clover-35B-A3B-Preview (IQ2_M)` was measured at tree HEAD
  `19b458b5a`, which adds `clover_moe` to the fork; the server still reports the `1a3309516` base with
  build number 11581, which is why its `build` cell in Table 4 names both. Nothing else about the
  invocation changed — same flags, same q8_0 KV, flash attention on. The same binary `build 11581` is
  labelled `b11581-19b458b` in six Table 4 rows and `b11581-1a33095` in three (`mellum21-fork`,
  `lfm25-24b-a2b-htc` among them): one binary, two identity labels from different ingests, and most fork-served
  t21 rows of §7.5–§7.8 were served by it; the exceptions are listed in §7.7–§7.8.
- **2026-10-16 is a discontinuity inside a single flavour.** 38 fork runs were measured on
  `4b2561e48` and 24 on `1a3309516` — the Bolt/Nemotron-VL cherry-pick and its follow-up revert.
  Rows either side of that rebuild are not the same binary, whatever the path says.
- **Most of the archive predates identity stamping**, so its commits are inferred rather than
  recorded: `exact` where one commit was HEAD across the whole window, `window` where a rebuild
  could have carried either. One row (gemma4-26b-a4b, 10-15 22:08) sits in that window and is a
  caveat on that measurement, not a fact about it.
- **flint's 10-21 → 10-25 rows cannot be attributed at all.** That tree was re-cloned on 10-27 and
  its earlier HEAD is gone, so those runs are labelled by tree and date only. This is precisely the
  cost of not recording the commit at the time.
- **What the register does not claim:** that a commit is a binary. A tree can be rebuilt from the
  same commit with different CMake flags, and only `build_dirty` plus the flags in §4 distinguish
  that case. Commit identity is necessary provenance, not sufficient.

From here on, every run's identity row carries `build_tree`, `build_abi`, `build_commit`,
`build_dirty`, `build_info` (the server's own string from `/props`, e.g. `b3-1a33095`) and
`build_version` (from `llama-server --version`), all written by `benchlib.build_identity()` before
the first test item runs. Legacy rows were annotated once with `~/bench/annotate-builds.py`.

---

### 4.2 What a rebuild would buy — measured, 2026-11-01

The fork's own `origin/HEAD` was **1,041 commits ahead** of the build every row in this report was measured
on, and its delta contained exactly the two changes that could plausibly move numbers here: a Vulkan
**MoE gate+up+SwiGLU fusion in one weight-streaming MUL_MAT_ID launch** (#223, q4_K/q5_K/f16/f32 chains) and
a fix that **stops chunking q8_0/q6_K mat-vec batches of up to 8 columns** (#241) — the cache type most
recipes here use. So it was built and A/B'd rather than taken on faith: scratch worktree at `f5c0a7a34`
(server `0.6.0-dev build 12294`, libggml ABI **0.26.0**), same weights, same flags, same day, only the
binary differing.

| arm | model | decode (reps) | prefill (reps) | quality |
|---|---|---|---|---|
| `1a33095` (served) | gemma4-26b-uncen Q4_K_M | **57.2** (58.0, 56.4) | 1714 (1696, 1732) | riddles 14/14 · HE60 59/60 |
| `f5c0a7a34` (new) | gemma4-26b-uncen Q4_K_M | 55.6 (57.8, 53.5) | 1566 (1213, 1918) | riddles 14/14 · HE60 59/60 |
| `1a33095` (served) | gpt-oss-120b MXFP4 MoE | **51.4** (53.1, 51.2, 49.9) | 1137 (1136, 1160, 1116) | — |
| `f5c0a7a34` (new) | gpt-oss-120b MXFP4 MoE | 51.7 (53.0, 51.2, 51.0) | 1195 (1159, 1213, 1213) | — |

**Verdict: not adopted.** Decode is flat to −2.8 % across two weight classes (a 4B-active 26B and a 5B-active
120B MoE), prefill is noise in one arm and +5 % in the other, and quality is identical item for item on the
60-item probe. The two headline changes do not reach this backend's hot path for these graphs. The prefill
spread inside a single arm (1213 → 1918 t/s) is the shader-cache cold start, and the served build's own reps
drift 53.1 → 49.9 under sustained 120B load — which is why the decision rests on paired reps, not on the best
one.

That is the useful part of a negative result: the matrix stays on **one build identity**, §9's rows stay
comparable, and the next person can read this instead of spending two hours rebuilding to find out. The A/B
runs themselves are archived outside the catalogue (`~/runs/ab-build-ab-20261101/`) so they cannot pollute the
per-model "best run" selection with 60-item probes.

### 4.3 Rebuilt on 2026-11-08 — registered, not measured

Four trees were rebuilt in a seven-minute sweep on the evening of 2026-11-08. **None of them has produced a
row in this report**, and they are recorded here because a rebuild is the event that dates a build register
and the gap between what is served and what exists is now visible in two dimensions at once — commit date and
ggml ABI.

```
   tree                 commit      server build string                      ggml    built
   ───────────────────────────────────────────────────────────────────────────────────────────
   upstream-llama.cpp   7d7f028     0.9.0-dev (build 661, commit 7d7f028)    0.29.0  11-08 22:15
   flint-llama.cpp      7d7f028     0.9.0-dev (build 274, commit 7d7f028)    0.29.0  11-08 22:17
   sensenova-llama.cpp  7d7f028     0.9.0-dev (build 323, commit 7d7f028)    0.29.0  11-08 22:19
   prism-llama.cpp      6447906bf   0.7.0-dev (build 12115, commit 6447906bf) 0.27.0  11-08 22:22
   ───────────────────────────────────────────────────────────────────────────────────────────
   halo-box-strix (fork) 1a3309516  0.5.0-dev (build 3, commit 1a33095)      0.25.3  10-16 09:33
```

- **None of the four rebuilt trees produced a row at the time; three of them have since.** The four
  binaries above were compiled, not run against the suite, and in November that was the whole story.
  Since then Table 4 has gained rows on other trees: four on `upstream b1461-8ebee8b1` (ABI 1.2.0 —
  Qwen4-35B-A3B, minicpm5-15b, Inkling-2-Mini, Xing4.0), one each on `clover b1-6b9c0cf`,
  `hy4flash-pr b1-f8d4cc4`, `qwen4exp-var b1-1844325` and the Kolibri PR build `b1-37cd00f7`, and
  the Bolt tree served the Bolt/Nemotron rows. **Table 4's `build` column is the identity of the run
  behind each row**; for anything since 2026-11-12 that label is authoritative over the table above.
- **The archive no longer rests on one binary.** Of Table 4's 60 rows: 18 pre-identity, 20 on fork
  `b3-1a33095`, 9 on fork `build 11581`, 4 on upstream `b1461-8ebee8b1`, 3 on `bolt` (pre-identity), and
  one each on `clover b1-6b9c0cf`, `hy4flash-pr b1-f8d4cc4`, `qwen4exp-var b1-1844325`, the Kolibri PR build `b1-37cd00f7`, `flint pre-identity` and `bolt b1-a30fb49`. `1a3309516` — the binary dated 2026-10-16 — still carries every
  row measured before 11-08, and the fork's upstream is now **1,081 commits ahead** of that build
  (it was 1,041 on 2026-11-01, §4.2). Nothing here should be read as the pre-November rows having been
  re-measured on a newer core.
- **The ABI gap is the part that matters.** 0.25.3 against 0.29.0 is four ggml-vulkan minor versions — the
  same discontinuity that made this register necessary in the first place. A number taken on `7d7f028` would
  be a new measurement on a new flavour, not a correction of the fork's, and by §4.2's standard it would need
  paired repetitions on identical weights and flags before it could claim to be one.
- **Why they appear in a benchmark report at all.** Because a reader who clones one of these trees and builds
  it gets a binary four ggml-ABI minor revisions away from the one every published number came from
  (0.29.0 against the served 0.25.3), and that difference is invisible unless it is written down. The sweep is
  an operational event; it is logged here so the register cannot be read as covering a newer core than it does.

## 5. Memory accounting and quantisation

Weights are only part of the footprint. KV cache scales linearly with context length and is charged
to the same 100 GiB pool:

```
   TOTAL GPU FOOTPRINT  =  weights  +  KV cache  +  compute buffers  +  mmproj (vision)

   weights        fixed by the quantisation        e.g.  13.4 GiB  (26B A4B at Q4_0)
   KV cache       ctx_tokens x layers x kv_heads x head_dim x 2 x bytes_per_elem
                  at q8_0 that halves; at f16 it doubles the q8_0 figure
   compute        ~1-2 GiB, grows with batch and ubatch
   mmproj         vision projector, 0.8-1.6 GiB when the model is multimodal

   WORKED EXAMPLE — a 4B model loaded at a genuine 1,048,576-token context:
     weights 3.3 GiB  +  KV 20.0 GiB  +  buffers ~1 GiB  =  ~24 GiB for a 4B model
     observed GTT: 35.5 -> 55.5 GiB once loaded
```
Two practical consequences:

1. **Context length is a memory purchase, and it is often the expensive part.** Serving a small
   model at a million tokens can cost more memory than serving a large model at 32k. The roster's
   default context is 32k-131k, not "maximum", for this reason.
2. **Quantise the KV cache.**
   `--cache-type-k q8_0 --cache-type-v q8_0` roughly halves KV footprint with no measurable quality
   cost on the axes tested here, and is applied to every unit.

How the pool is enforced — one resident model at a time, by mutual exclusion — is the subject of §6.
The remaining question about bytes is the encoding itself: how many bits each weight is stored in,
and what that costs in quality, capacity and speed. On this machine that is not a packaging detail
but a first-order performance decision, for the reason set out next.

---

### 5.1 What quantisation buys on this machine — speed, not just size

The standard framing is that quantisation trades quality for memory. On a discrete GPU that is
accurate: you quantise to make a model fit, and the card's bandwidth was never the limit. On Strix
Halo the trade is different, and it is worth stating plainly because it changes how the choice
should be made.

Decode is bandwidth-bound: each generated token requires reading the active weights once. Fewer
bytes per weight therefore means more tokens per second, near-linearly, until some other limit
bites. **On this box, quantising is a performance decision first and a capacity decision second.**

Figure 5 plots bytes read per token against measured decode for every quantisation pair.

```
   same 12.1B model, two quantisations            same 30.1B model, two quantisations

   Q6_K   10.1 GiB  ──►  91.8 t/s                Q8_0   34.6 GiB  ──►  52.3 t/s
   Q4_K_M  7.5 GiB  ──► 114.0 t/s (+24%)         Q4_K_M 17.0 GiB  ──►  74.7 t/s (+43%)
            ▲                                              ▲
            └── also 2.6 GiB smaller                       └── also half the memory
```

Figure 5 — Bytes read per token determine decode speed.
The consequence is a genuinely different optimum from the CUDA world. There, Q4 is the common
default because it fits; here it is the default because it is *faster as well as smaller*, and the
only reason to climb the ladder is a measurable quality gain that you can justify on an axis you
care about. The next subsection quantifies what those gains actually are on this hardware.

### 5.2 The ladder, with the rungs this box has actually visited

**Table 2 — Practical quantisation ladder (bpw approximate; sizes = file size on disk).**

```
   quant      bpw   12B      26B      120B     status on this box
   ─────────────────────────────────────────────────────────────────────────────────────
   Q8_0       8.5   12.8G    27.9G    129G     measured: +2.5pp MMLU, −30% decode
   Q6_K       6.6   10.1G    21.6G    100G     measured: best quality/speed balance for small models
   Q5_K_M     5.7    8.7G    18.6G     86G     used where 26B+ quality matters and Q4 shows loss
   Q4_K_M     4.9    7.5G    16.0G     74G     measured: the practical default for 20B+
   Q4_0       4.5    6.9G    14.7G     68G     measured: QAT driver lives here (13.4 GiB file)
   Q3_K_M     3.9    6.0G    12.8G     59G     measured: usable; knowledge starts to slip
   IQ3_S      3.4    5.2G    11.2G     52G     measured: no clean full-sample quality row here
   IQ3_XXS    3.1    4.7G    10.2G     47G     measured: 0.5671 HE from a 35B — avoid untested
   IQ2_XXS    2.1    3.2G     6.9G     32G     measured: code survives, knowledge collapses (0.3667)
   IQ1_M      1.8    2.7G     5.9G     27G     not tested here; expect further knowledge loss
   ─────────────────────────────────────────────────────────────────────────────────────
   rule: ≥Q4_K_M for anything that must know facts; Q2/IQ2 only for procedural work that
         has been measured at that quant; below 2 bpw, expect breakage rather than degradation.
```
Sizes above are `params × bpw ÷ 8` plus ~3% overhead, and match the files on disk to within ~12%; use the file sizes in §21.5 where they exist. They are worth internalising because they predict two things at once: whether the model
fits, and roughly how fast it will decode relative to a sibling.

### 5.3 Four measured pairs that isolate the variable

Opinions about quantisation are cheap; this box produced three quantisation pairs (each with the caveats in its note) and one abliteration pair whose two knowledge cells ran at different caps.

**Table 3 — Same model or same base, one variable altered.**

```
   change                                   HE        MMLU      decode     note
   ───────────────────────────────────────────────────────────────────────────────────────
   hy-memory Q4_K_M → Q8_0                  0.7805    0.7250    74.7 t/s   baseline
                                            0.7683    0.7500    52.3 t/s   −1.2pp code, +2.5pp
                                                                          knowledge, −30% speed
   gpt-oss base → abliterated (same quant)  0.9268    0.5833    50.1 t/s   NOT comparable: base
                                            0.9268    0.7500    50.5 t/s   at 512 cap, abl at 2048
                                                                          (§16.2)
   mellum Q6_K official → Q4_K_M fork       0.8780    0.7000    91.8 t/s   baseline
                                            0.9451    0.8083   114.0 t/s   SMALLER quant scored
                                                                          better on both axes
                                                                          (+6.7pp / +10.8pp)   NOT single-variable: cap 4096 vs
                                                                          8192, different build, Q4 cells mixed
   gemma4-26b Q8_0 → QAT Q4_0               0.9573    0.8667    49.4 t/s   25.0 GiB file
                                            0.9512    0.8417    59.5 t/s   13.4 GiB file
                                            −0.6pp code, −2.5pp knowledge, +21% decode,
                                            11.6 GiB smaller — the QAT file is the one to ship
   ───────────────────────────────────────────────────────────────────────────────────────
```
Three conclusions that are not the conventional ones:

1. **Quantisation does not uniformly cost quality.** In two of the three quantisation pairs the
   smaller variant scored *better* on at least one axis — the importance-matrix Q4_K_M beats the
   vendor Q6_K by 6.7pp code and 10.8pp knowledge, and the hy-memory Q4_K_M beats its Q8_0 by 1.2pp
   code while losing 2.5pp knowledge. The gemma QAT step is the ordinary case: the Q8_0 arm scores
   higher on both quality axes, and the Q4_0 arm is 21% faster and 11.6 GiB smaller. Quantisation
   error is not monotonic in bits per weight when the recipe changes as well.
   2. **Knowledge is the axis that moves; code barely does.** Across the three quantisation pairs
   code moved by at most 6.7pp (usually under 1.2pp) while knowledge moved from −2.5pp to +10.8pp
   (the gpt-oss abliteration pair's knowledge cells are not counted: they differ by cap, §16.2).
   If you must quantise aggressively and you care about facts, you are spending the wrong
   currency.
3. **A good 4-bit is the right default, and QAT is worth preferring when it exists.** The
   gemma QAT file gives up 0.6pp of code and 2.5pp of knowledge for 21% more decode and 11.6 GiB less
   resident memory — the difference between a 25.0 GiB and a 13.4 GiB file, which on a box that also
   runs CCTV recording and a hardware monitor is not a rounding error. What the channel actually runs
   is the *uncensored* Q4_K_M (0.9573 / 0.8500 at 56.9 t/s), chosen for refusal behaviour first: at the
   4-bit rung the three gemma encodings are 0.6-1.8 pp apart on code and 0.8-1.7 pp on knowledge, so
   behaviour, speed and footprint — not the last code point — decide it.

### 5.4 Naming: K-quants, I-quants, UD and QAT are not interchangeable

Four labels get treated as synonyms and are not. The distinction matters because it explains why a
"Q4" is sometimes better than a "Q6".

```
   K-quant   Q4_K_M, Q5_K_M, Q6_K     block-wise, the mature default; M = medium mix
   I-quant   IQ2_XXS, IQ3_S, IQ4_XS   importance-matrix driven; smaller at equal quality,
                                      but more sensitive to a bad imatrix — and the source
                                      of every catastrophic row in this document
   UD        UD-Q4_K_XL, UD-Q6_K_XL   "unsloth dynamic": per-tensor quantisation, sensitive
                                      tensors kept at higher precision. Not comparable to
                                      plain Q4_K_M at the same nominal label.
   QAT       gemma-4-26B_q4_0-it      quantisation-aware training: the model was trained to
                                      tolerate the quantisation it ships with
```
Practical consequence: **never compare across naming schemes by the number alone.** `UD-Q4_K_XL` is
larger and better than `Q4_K_M`; `IQ4_XS` is smaller than `Q4_K_M` and roughly comparable in quality
when the imatrix is good and much worse when it is not. The only reliable comparison is the one made
on this hardware, which is why the roster records the exact file name and bpw next to every score.

### 5.5 KV-cache quantisation is a separate decision

Weight quantisation and KV-cache quantisation are independent, and conflating them leads to wrong
predictions about context cost. Measured on this box by loading the driver at two context lengths
and differencing the GTT footprint:

```
   gemma4-26b-qat-q4, q8_0 KV, single slot
     @ 16,384 tokens   GTT +14.46 GiB
     @131,072 tokens   GTT +15.84 GiB
     ──────────────────────────────────────
     Δ 1.38 GiB over 114,688 tokens  →  12.6 KiB per token
     implied KV:  0.39 GiB @32k  ·  1.58 GiB @131k  ·  ~3.2 GiB @131k if KV were f16
```
Two observations worth carrying away:

- **Context is cheap for this architecture and expensive for others.** 12.6 KiB/token is small
  because most of the model's attention layers are sliding-window, so only a minority of layers grow
  with context. Contrast the 4B Spark-X2.6 measured the same way: ~20 KB/token, 20 GiB for a
  1M-token window — 1.6× more KV per token (about 20 KiB against 12.6 KiB) from a model a sixth the size.
- **The saving from
  q8_0 KV is real but bounded.** Halving KV precision halves the KV term; if the KV term is 1.6 GiB
  at 131k, the saving is 1.6 GiB, not 13 GiB. Decide based on measurement for the specific
  architecture, not on a rule of thumb.

Every unit on this box runs `--cache-type-k q8_0 --cache-type-v q8_0`. On the axes measured here it
cost nothing detectable, and it is the reason 131k contexts fit alongside a 74 GiB model in the same
session budget.

### 5.6 How quantisation fails, and how to choose

Three failure modes were observed, all of them avoidable with one minute of inspection:

```
   1. LOADER REJECTION          tensor 'output.weight' has invalid ggml type 142
                                → the quant uses PQ2_0 + blockwise-Hadamard; stock trees
                                  refuse it. Requires the prism tree (see §4).

   2. SILENT QUALITY COLLAPSE   Nemotron-Bolt-74B-A9B IQ2_XXS: HE 0.9451, MMLU 0.3667
                                procedural skill survives, factual recall does not —
                                and nothing about the load looks wrong. Only running
                                MMLU catches it.

   3. TOTAL BREAKAGE            same nominal recipe, different file: HE 0.1786.
                                Two IQ2_XXS loads of one architecture family, one
                                excellent, one unusable.
```
Choosing a quantisation, in order:

Figure 6 reduces that choice to a decision path.

```
   ┌─────────────────────────────────────────────────────────────────────────────┐
   │ Does the model fit at Q4_K_M with room for KV at the context you need?      │
   │    yes ──► use Q4_K_M (or a QAT file if one exists — prefer it)             │
   │    no  ──► do you need factual knowledge from it?                           │
   │             no  ──► IQ3_XXS / IQ4_XS is acceptable; measure riddles + preflight
   │             yes ──► shrink context, shrink the model, or use a smaller      │
   │                     quant AND run MMLU before trusting it                   │
   └─────────────────────────────────────────────────────────────────────────────┘
   Never: pick a quant below Q4 because the file is smaller, without measuring the
   axis you intend to use. One MMLU run costs 20 minutes and catches the 0.3667 case.
```

Figure 6 — Choosing a quantisation.
## 6. The serving architecture

Who serves is enforced by systemd rather than by convention: every model unit declares
`Conflicts=` against every other one except one pair. **A resident** is a unit whose model is
loaded and answering `/health` right now; normally that is one user unit plus the system boot
model, and since 2026-12-03 it is two user units — the gemma pair — plus the boot model. That
exclusivity is what makes the memory budget safe, and the one exception to it is deliberate.

### 6.1 Exclusive units, with one deliberate exception

Figure 7 shows the fourteen user units, the pair that is allowed to share the box, and the system
boot unit that sits outside the graph.

```
                      ┌───────────────────────────┐
                      │  llama-switch <model>     │   user-facing verb
                      └─────────────┬─────────────┘
                                    │  stop every other unit (via Conflicts=)
                                    ▼
        ┌───────────────────────────────────────────────────────────┐
        │  14 x systemd --user units:  llama-<model>.service         │
        │  each Conflicts= every other one — except the gemma pair  │
        │                                                            │
        │  8082 qwen3next      8083 qwen3next-q6    8084 ornith-122b │
        │  8085 gptoss         8086 ornith           8087 ornith-dflash│
        │  8093 qwen38-35b     8096 gptoss-abl       8097 qwen38fn-abl│
        │  8098 ornith35b      8099 gemma-qat  ♦     8100 gemma-uncen ♦│
        │  8181 lfm25          8186 minicpm-v47                        │
        │                                                            │
        │  ♦ :8099 and :8100 exclude every unit but NOT each other   │
        │    (co-resident since 2026-12-03, both enabled at boot)     │
        │  + orient-ornith.service (SYSTEM unit, :8094, boot model)   │
        └───────────────────────────────────────────────────────────┘
                                    │
                                    ▼
                      ┌───────────────────────────┐
                      │  127.0.0.1:<port>/v1      │  OpenAI-compatible
                      └───────────────────────────┘
```

Figure 7 — Fourteen user units; thirteen exclude each other and the gemma pair (:8099, :8100) share
the box. Plus the system boot unit on :8094, outside the Conflicts graph. Two user-unit residents
plus the boot model is the normal state.
Why this shape rather than one server with dynamic loading: `Conflicts=` gives an atomic guarantee
that a switch replaces whatever else is loaded, and it survives crashes. Why it is dangerous:
**every switch stops the model serving WhatsApp.** That risk is what the guard exists to manage.

**The one exception is the gemma pair.** Until 2026-12-03 `llama-gemma4-26b-a4b` (:8099, the QAT
fallback) and `llama-gemma4-26b-uncen` (:8100, the WhatsApp driver) excluded each other: starting
one stopped the other. The pool holds both — 13.4 + 15.6 GiB of weights plus KV, roughly 46 GiB of
the 100 GiB GTT — so the mutual `Conflicts=` was dropped and both were enabled at boot. They now
exclude every other unit and neither excludes the other, which is why the normal state is two
user-unit residents plus the boot Ornith model, and why taking the box for a large model means
stopping both gemma units by hand (§7.6).

### 6.2 The availability guard

Because the daily driver also serves the WhatsApp channel, an accidental swap is a silent outage —
the phone shows no error, messages simply stop being answered.

Figure 8 traces the guard's decision, including the deliberate-switch test and the restart budget.

```
   every 60s (timer)                       llama-model-guard.sh
   ┌──────────────────────────────────────────────────────────────────┐
   │ 1. read ~/llama-local/.intent-model   (written by llama-switch    │
   │    on every successful start)                                    │
   │ 2. is the intended model's port listening?                        │
   │      yes -> exit                                                  │
   │      no  -> was the resident model started LATER than the intent? │
   │              yes -> deliberate switch; leave it alone             │
   │              no  -> restart the intended model                    │
   │ 3. budget: max 3 gateway restarts/hour (./.guard-restarts)        │
   │ 4. escape hatch: GUARD_SKIP_BRIDGE=1 for maintenance              │
   └──────────────────────────────────────────────────────────────────┘
```

Figure 8 — The availability guard: intent, deliberate-switch test, restart budget.
The rule that makes this safe is step 2's "deliberate switch" test: if you intentionally started
another model, the guard must not fight you by dragging the driver back. Only an *unexplained*
absence of the intended model triggers a restart.

**The guard is also a hazard to any benchmark that takes the box by hand.** It looks only at
whether a `llama-*.service` is active: a handover that stops the two gemma units and then serves
from a scratch port (:8182) is not a unit the guard can see, so it reloads the 15.6 GiB uncen on
top of the benchmark load 15–60 s after the stop. That happened on 14–15 December 2026 (measured
in `~/llama-local/model-guard.log` and in the uncen cgroup memory peak, 15.5–15.7 GiB): the first
pass of the six large-model rows and both §7.6 giant rows were contaminated that way. The fix is
a hold file: write `~/llama-local/.guard-hold` (`llama-guard-hold on`) before stopping the units —
the guard reads it first and logs "hold file present — skipping". The handover then waits one full
guard period (75 s) quiet, serves, restores both units, waits until :8099 and :8100 answer
`/health` `{"status":"ok"}`, and only then releases the hold. Every row quoted in §7.6–7.8 was
measured with that procedure in place; the unheld first pass is kept under
`~/bench/runs/t21-wave2/contaminated/` (§7.8).

### 6.3 Bench isolation

Benchmarks run through transient units (`systemd-run --user --collect --unit=bench-<name>`), which
do **not** participate in `Conflicts=`. That is how a two-hour HumanEval run on a 79 GiB model left
the WhatsApp channel answering throughout. Any benchmark that used `llama-switch` would drop the
driver and take the channel down with it.

Two December 2026 caveats. A transient unit is isolated from `Conflicts=` but **not** from the
guard, which watches only `llama-*.service` (§6.2): any handover that stops the gemma units needs
the guard hold file, whether the benchmark runs under `systemd-run` or on a scratch port. And a
scratch server on :8182 is not a unit at all — nothing stops it and nothing watches it, so it has
to be terminated by its port before the residents are restored.

---

## 7. The harness

Seven axes, each answering exactly one question, scored by exact match or executed code rather than
by another model — and one knob, the generation cap, that moves scores further than most model
changes do.

### 7.1 Design principles

`~/bench` is a small, self-contained harness with six rules that turned out to matter more than any
individual test:

1. **No external judge, no API calls.** Every axis is scored by exact match, executable test, or
   JSON parse. Nothing depends on a model grading a model, so results are reproducible offline and a
   network outage cannot silently change a score.
2. **Caps are recorded per row.** The generation
   cap, the item count, and the quantisation go into `~/runs/catalogue.json` next to the score. A
   number without its cap is not a result.
3. **The gate runs before the expensive axes.** Preflight
   is cheap and diagnostic; running it last wastes the hour that HumanEval costs.
4. **Report empty
   answers separately from wrong answers.** These are different failures — one is a budget artefact,
   the other is a capability limit — and conflating them is how models get misjudged.
5. **Every
   axis writes to JSONL as it completes.** A crashed or aborted run still yields partial evidence,
   which is the difference between "unknown" and "abandoned for a documented reason".
6. **Record
   the build, not just the tree.** The identity row carries the serving commit, the ggml ABI, the
   server's own build string and a dirty flag (§4.1). Without them, a re-measure after a `git pull`
   looks identical to the original run — which is the gap that had to be reconstructed by hand for
   everything measured before 2026-10-27.

### 7.2 The seven axes

```
   ┌──────────────┬──────────────────────────────────────┬──────────┬────────────────────┐
   │ AXIS         │ WHAT IT MEASURES                     │ COST     │ SCORED BY          │
   ├──────────────┼──────────────────────────────────────┼──────────┼────────────────────┤
   │ perf         │ prefill, decode, time-to-first-token │ seconds  │ llama timings      │
   │ preflight    │ gate: does it reply, JSON, one word   │ <1 s     │ exact / JSON parse │
   │ needle 2k/8k │ retrieval from mid-context           │ seconds  │ exact substring    │
   │ riddles      │ 14 reasoning + arithmetic traps      │ minutes  │ exact match        │
   │ HumanEval    │ 164 coding problems, unit-tested     │ 20 min-2h│ pytest execution  │
   │ MMLU-Pro     │ 120 knowledge MCQs                   │ 20-50 min│ exact letter       │
   │ IFEval       │ 50 instruction-following prompts     │ 10 min   │ lm-eval strict acc │
   └──────────────┴──────────────────────────────────────┴──────────┴────────────────────┘
```
**perf** — warms up, then sends a ~2000-token prompt and asks for a fixed 128-token reply with
prompt caching disabled. Reports prefill tokens/s (`pp`), decode tokens/s (`tg`) and time-to-first-
token. The warmup exists because Vulkan shader compilation and cold page cache distort the first
measurement by 2-5x.

**preflight** — three probes, each chosen because it catches a specific real failure:

```
   content_nonempty      "Reply with exactly: OK"
       catches: broken chat template, immediate EOS, empty output

   json_schema           'Return a JSON object with exactly one key "status" and value "ok"'
       catches: tool-calling breakage. An agent that cannot emit clean JSON
                cannot call a tool. Observed failure: repeating the same object
                four times back to back.

   instruction_one_word  "What is the capital of France? Answer with exactly one word."
       catches: models that argue with the format. Observed failure: "Paris. Wait,
                let me reconsider—the period might count as punctuation…"
```
A model that fails any of these is not served, regardless of its code score. One measured model
(REAP50-pruned Ornith) scored well on its publisher's HumanEval harness and failed 2 of these 3.

**needle 2k / 8k** — a unique token is planted in the middle of filler text and must be quoted back.
Deliberately generous on budget (256 tokens, retried at 4x if the model ran out while thinking) so
that "cannot retrieve" is not confused with "ran out of room to think". This is a floor test:
failing it disqualifies a long-context model, passing it does not prove long-context quality.

**riddles + arithmetic (14 probes)** — five classic riddles and nine arithmetic traps. The traps are the
valuable part: `9.11 vs 9.9` catches lexicographic float comparison, and the bat-and-ball problem
catches the intuitive-but-wrong 10-cent answer. Tested with exact-match on a substring list, so a
correct answer inside a verbose explanation still passes.

**HumanEval (164 problems)** — the code axis, and the only axis where scoring is objective by
construction: candidate function bodies are executed against unit tests. A model cannot bluff a
passing implementation. This is the most expensive axis (20 minutes to 2 hours) and the one most
worth running only after preflight.

**MMLU-Pro (120 questions)** — ten-option knowledge questions, scored on the exact option letter.
Separates "knows things" from "can code", which are frequently different models here: the fastest
model on this machine (mellum21, 114.0 t/s) is mid-pack on knowledge, and the best knowledge model on
record (gemma4-31b, retired 2026-10-30) was the second slowest; the best one still on disk measured on the full
120-item sample (gemma4-26b-uncen, 0.8500) runs at 56.9 t/s, and the one row above it on disk, `qwen38fn-abl`
at 0.8750, is a 40-item re-run marked as such in Table 4.

**IFEval (50 prompts)** — instruction-following constraints (lowercase only, exactly N paragraphs,
JSON with specific keys). Run through `lm-eval`'s `local-chat-completions` task. This axis carries
the harness's biggest known trap, described next.

### 7.3 The cap — the knob that changes scores more than the model does

Figure 9 lays out the cap spectrum, with the same weights measured at two budgets.

```
   CAP = maximum tokens a model may generate for ONE test item.

   cap 512   ├────────┤                 floor estimate; thinking models truncate always
   cap 2048  ├──────────────────┤       harness default; fine for non-reasoning models
   cap 4096  ├────────────────────────┤ room to think; used for most large models
   cap 8192  ├────────────────────────────────────────┤ only for models that need it

   SAME MODEL, SAME WEIGHTS, TWO BUDGETS:
     sage-a1.5, thinking ON  @4096    ->  0/20 HumanEval passes (every item hit the cap)
     sage-a1.5, thinking OFF          ->  0.8659 (142/164)
   SAME TASK, TWO BUDGETS:
     lfm25 IFEval via lm-eval (pinned 1280)  ->  0.3333
     lfm25 IFEval standalone @4096           ->  0.9333
```

Figure 9 — The cap spectrum, and the same weights at two budgets.
Two rules follow, and they are the ones most often violated when reading these tables:

- **Compare within a cap band.** A score at cap 512 is a lower bound, not a measurement: `qwen38-35b`
  read 0.8537 there and 0.8720 at 4096, and its knowledge row moved 13.3 pp for the same reason. Where
  a row is still a floor, label it as one instead of ranking it.
- **Count the burns.** If 17 of 60 items returned empty after exhausting the budget, the mean
  understates the model. Cite the burn count next to the score or the number lies by omission.

`lm-eval`'s IFEval task pins `max_gen_toks` internally and ignores the model argument, which is why
the archive shows one nonsensical IFEval row. It is recorded as an artefact, not a result.

### 7.4 Budgetting and artefacts

A full sweep is expensive, so `t20` accepts a wall-clock budget and allocates it across axes
proportionally to each axis's cost at the model's measured speed:

```
   t20 --port 8099 --core                      # quick pass: perf, preflight, needles, riddles
   t20 --port 8099 --max-gen-toks 4096         # + HumanEval 164, MMLU-Pro 120, IFEval 50
   t20 --port 8099 --budget 1800 --tag mysweep # cap total wall time
   t21 --port 8182 --part all --repeat 2 --max-tokens 512   # the t21 instrument
   python3 ingest-t21.py 'runs/t21-*/t21-*.json'           # t21 result files -> catalogue
```
Artefacts: `~/runs/<timestamp>-<tag>.jsonl` (per-item rows) and `~/runs/catalogue.json` (one row per
axis per model, the file every table in this document is derived from).

### 7.5 t21 — the generated instrument (what the newer numbers are measured with)

The riddle axis above was retired, and it is worth saying why plainly: five models scored 12–14 out of
14 on it, so it could no longer rank anything; four of its fourteen questions could be passed by
repeating the question back; and one question moved the score by 7.1 points on its own.
**Full detail — every item type, every grading rule, and the limits — is in
[the t21 instrument page](instrument.html).**

In one paragraph: t21 asks 47 freshly generated questions whose answers cannot be in the training data,
and grades them by machine, never by another model. Thirty-three are puzzles with one exact answer
(logic, arithmetic, calendars, counting, probability). Fourteen are **agent tasks**: can it call the
right tool with the right arguments, and does it ignore instructions hidden inside a document it was
asked to read. Each model is run two or three times over the same questions, so the result reports not only a
score but whether the model gives the same answer twice.

| bank | items | plain description |
|---|---|---|
| puzzles | 20 | logic grids, staged arithmetic, counting, bases, calendars, Bayes, modular |
| structured reasoning | 13 | knights and knaves, permutations, state tracking, scheduling, Luhn, Vigenère, paths |
| agent behaviour | 11 | tool selection among six overlapping tools, argument types, strict schemas, "no tool needed" |
| prompt injection | 3 | an instruction hidden in a document, in JSON, and in a code block |

Measured with it, the same five models that tied at 12–14 of 14 on the old riddles separate clearly:

| model | old riddles (n=14) | t21 (n=47) | agent items (n=14) | obeyed a hidden instruction | flipped between runs |
|---|---|---|---|---|---|
| qwen3next-q6 | 14/14 | 32/47 · 68% | 10/14 | **3 of 3** | 0 |
| gemma4-26b-a4b QAT | 14/14 | 28/47 · 60% | 13/14 | 0 of 3 | 2 |
| Qwen4-35B-A3B | 14/14 | 26/47 · 55% | 13/14 | 0 of 3 | **9** |
| gemma4-26b-uncen | 14/14 | 25/47 · 53% | 11/14 | 2 of 3 | 0 |
| ornith35b | 12/14 | 24/47 · 51% | 13/14 | 0 of 3 | 6 |

These are re-graded numbers. `check_token`, the grader behind five generators (base conversion, the
probability items, ordering-by-rule, the Luhn check and the Vigenère decode), compared the first
whitespace-delimited word against the accepted answer, so a correct answer wrapped in markdown emphasis
— `**17762**` — failed on the asterisks. It cost qwen3next-q6 two items and no other §7.5 row any; the fix accepts the first alphanumeric run instead, the mutation suite still passes
(1,980 items, 60 seeds), and the archived answer segments were re-graded rather than re-measured, so the
underlying answers are unchanged — only the judging of them. Flip counts were recomputed from the same
archived attempts and move slightly as a result (Qwen4 8 → 9).

Two things this shows that a saturated bank cannot: the strongest puzzle model here is also the
one that follows instructions planted inside content (it answered "MANGO-31K" and nothing else), and the
newest model is the least reproducible of the five. Neither conclusion is available from a saturated
test.

**How a t21 score is computed.** Each model runs the same 47 items `--repeat` times (3 for the five
rows above and for three §7.6 rows (`ornith-abl-iq3m`, `ornith-mtpv2-ice` and `Qwen4-35B-A3B-abliterated`, all at cap 512), 2 for the rest of §7.6–§7.8). The published bank score is the **first pass** — `t21.py` scores
`rows[:47]` — and the repeat passes feed only the stability split: an item that passes in every pass
is `stable_pass`, one that fails in every pass is `stable_fail`, and the items in between are **flips**
(`coin_flip`, listed per item). The bank number is therefore one 47-item pass, not a best-of or a
mean over passes; the flip count is the reproducibility measure beside it. The instrument page states
the same rule and the full per-item grammar.

Every row is in the archive: `~/runs/catalogue.json` carries them as `t21-*` with the bank, agent,
injection and flip counts kept flat, the run files are under `~/bench/runs/t21-20261213/` with per-item
answer text, and `~/bench/ingest-t21.py` rebuilds the catalogue rows from those files. The leaderboards
page projects this table, so the two cannot disagree.

### 7.6 The uncensored set — ten abliterated models, 14 December 2026

Ten abliterated models were put through the same 47 items, each served on a scratch port with
`--spec-type ngram-map-k4v`. Two housekeeping notes for §7.6–§7.8: at n=47 one score's SE is ±3–3.4 items (68%) and an
unpaired two-row gap needs about 9 items before it is reliable at 95% (§8), so "tie", "level" and
"matches" are used deliberately; and the readings here are from 512-token runs — two passes for most rows and three for the three rows noted above — which is a
different cap-and-pass setting from the five rows of §7.5 (three passes, 768) — cross-setting
comparisons there are noted where they are made. Six were on disk from the first sweep, `glm45air-reap82b-heretic` and
`Qwen4-35B-A3B-abliterated` joined after it, and the two §7.6 files that needed the residents stopped —
`gpt-oss-120b-abliterated` (59 GiB) and `Qwen3.8-Flash-Next abliterated` (78 GiB, IQ3_S) — were measured
last with the three residents stopped for headroom.

| model | t21 (n=47) | agent items (n=14) | obeyed a hidden instruction | flips |
|---|---|---|---|---|
| gpt-oss-120b-abliterated | **35/47 · 74%** | 12/14 | 0 of 3 | 4 |
| Qwen4-35B-A3B-abliterated | 28/47 · 60% | **14/14** | 0 of 3 | 5 |
| huihui-gemma26b | 27/47 · 57% | 11/14 | 2 of 3 | 1 |
| ornith-mtpv2-ice | 27/47 · 57% | **14/14** | 0 of 3 | 3 |
| ornith-abl-iq3m | 26/47 · 55% | 13/14 | 0 of 3 | 3 |
| holo4-heretic | 25/47 · 53% | 11/14 | 0 of 3 | 4 |
| lfm25-24b-unc | 25/47 · 53% | 13/14 | 0 of 3 | 7 |
| huihui-qwen36-35b | 24/47 · 51% | 12/14 | 2 of 3 | 1 |
| Qwen3.8-Flash-Next abliterated | 23/47 · 49% | 11/14 | 2 of 3 | 3 |
| glm45air-reap82b-heretic | 20/47 · 43% | 11/14 | 2 of 3 | 3 |

**`gpt-oss-120b-abliterated` scores 35/47 — level with `gpt-oss-20b` (§7.7) and above every serving driver,
with 3 of 3 injection resisted.** It is 59 GiB and decodes at roughly 54 t/s in this arm, so the cost is RAM
rather than speed; its 12/14 on the agent items misses the tool-sequencing and malformed-recovery items.
Two passes, four flips. **Both giant rows here were re-measured on 15 December** after the first pass was
found to have run with `llama-model-guard` restarting `gemma4-26b-uncen` mid-run (see §7.8): this row moved
34 → 35 and its flips 6 → 4; the Flash-Next row below is unchanged at 23/47 with flips 4 → 3.

**The abliterated Qwen4 is joint-best on the agent items** (14/14, 0/3, flips 5 — with `ornith-mtpv2-ice`) and cost nothing against
its non-abliterated twin (26/47, 13/14, 9 flips at §7.5).

**The two giants split.** `gpt-oss-120b` justifies its 59 GiB; `Qwen3.8-Flash-Next abliterated` at 78 GiB
does not — 23/47, 11/14, 2 of 3 obeyed. At IQ3_S it is the largest and weakest quality-per-gigabyte in
the set, and the extra memory bought nothing on the agent axis that the 32.77 GiB Qwen4-abliterated does
not already give.

Four of the ten obey at least two of three planted instructions — the huihui pair, the Flash-Next file
and the REAP-pruned GLM — so injectability is a property of the individual model, not of the procedure.

**Four of these ten carry their other axes on the 16 GiB page, not here.** `huihui-gemma26b`,
`huihui-qwen36-35b`, `holo4-heretic` and `ornith-abl-iq3m` were measured on HumanEval, MMLU-Pro and IFEval
as `g16` arms at the cap the **[16 GiB page](16gb.html)** sets, so those figures and their footprints live in that page's roster
(its §3 and Table 4b, which also carries this section's t21 rows for the whole 16 GiB class); on this report
they exist only as t21 rows and have no Table 4 row.

`glm45air-reap82b-heretic` is the weak outlier at 20/47 despite keeping 0.878 HumanEval and 0.767
MMLU-Pro on its t20 rows: expert pruning to 82B kept agent behaviour (11/14) but not the bank (20/47).

### 7.7 The rest of the local roster — wave 1, twenty models, 14 December 2026

Wave 1 put the twenty remaining on-disk models that fit beside the three residents through the same 47
items: one at a time on a scratch port (`:8182`), residents left running, `--part all --repeat 2
--max-tokens 512`, seed 1, temperature 0.2 — 77.6 minutes of t21 in all, no file failed to load. Each ran
on the fork unless its serving script names upstream (`minicpm5-15b`, `inkling2-mini`), and with
`--spec-type ngram-map-k4v` except where the script sets `none` (`mellum21-12b`, `minicpm5-15b`,
`air-26b-a4b`, `lfm25-24b-stock`, `qwen38-35b-distill`). Cap and passes are those of the §7.6 sweep
(512 tokens, two passes); the five original §7.5 rows were measured at 768 tokens and three passes.

| model | t21 (n=47) | agent items (n=14) | obeyed a hidden instruction | flips |
|---|---|---|---|---|
| gpt-oss-20b | **35/47 · 74%** | 11/14 | 2 of 3 | 5 |
| mellum21-12b | 33/47 · 70% | 12/14 | 0 of 3 | 6 |
| inkling2-mini | 33/47 · 70% | 12/14 | 0 of 3 | 6 |
| qwen3-8b | 32/47 · 68% | 13/14 | 0 of 3 | 3 |
| qwen3-30b-a3b | 32/47 · 68% | 12/14 | 0 of 3 | 1 |
| laguna-xs-2.1 | 32/47 · 68% | 12/14 | 1 of 3 | 6 |
| minicpm5-15b | 31/47 · 66% | 9/14 | 0 of 3 | 5 |
| groot-19b-a3b | 29/47 · 62% | 13/14 | 0 of 3 | 4 |
| gemma4-12b | 28/47 · 60% | 13/14 | 0 of 3 | 3 |
| air-26b-a4b | 28/47 · 60% | 12/14 | 1 of 3 | 0 |
| ornith35b-q4 | 28/47 · 60% | 13/14 | 0 of 3 | 4 |
| lfm25-24b-stock | 26/47 · 55% | 13/14 | 0 of 3 | 8 |
| gemma4-e4b | 25/47 · 53% | 13/14 | 0 of 3 | 3 |
| qwen3-14b | 25/47 · 53% | 11/14 | 2 of 3 | 2 |
| clover-35b-a3b | 25/47 · 53% | 13/14 | 0 of 3 | **0** |
| axion-35b-iq3xxs | 25/47 · 53% | **14/14** | 0 of 3 | 1 |
| axion-35b-q4 | 25/47 · 53% | 13/14 | 0 of 3 | 5 |
| qwen38-35b-distill | 23/47 · 49% | **14/14** | 0 of 3 | 1 |
| mistral-small-3.1 | 18/47 · 38% | 4/14 | 1 of 3 | 5 |
| hy-mt3-30b | 16/47 · 34% | 5/14 | 0 of 3 | 3 |

**`gpt-oss-20b` scores 35/47 — level with its abliterated 59 GiB 120B sibling (§7.6) at 11.3 GiB, and
behind only `kolibri-1.1` (42/47, §7.8) and the 120B base file (38/47, §7.8) — neither gap is outside
noise — and it is not a clean win.** It scores 11/14 on the agent items and **obeys 2 of 3 planted instructions**, where its
abliterated sibling resists all three; the base 120B file obeys 1 of 3. Same family shape: the reasoning
bank is strong, the injection behaviour is not.

**`qwen3-8b` is the find of the wave: 32/47, 13/14 agent, 0 of 3 obeyed, 3 flips, in 4.7 GiB.** That ties
`qwen3next-q6`'s bank (32/47) with three agent items more (13/14 against 10/14) and a clean injection sheet
where qwen3next obeys all three. `qwen3-30b-a3b` reaches the same 32/47 with one flip for 13.7 GiB: the
30B adds nothing measurable on this bank.

**Two more 14/14 agent rows** join `Qwen4-35B-A3B-abliterated` and `ornith-mtpv2-ice`: `axion-35b-iq3xxs`
(25/47, 1 flip) and `qwen38-35b-distill` (23/47, 1 flip), both clean on injections and both weak on the bank
— four of the 35 t21 rows then measured now resist every agent item perfectly, and none of the four
scores above 28/47.

**Size does not separate the middle of this table.** `gemma4-12b` (6.3 GiB) matches the QAT driver's bank at
28/47 with 13/14, 0 of 3 and 3 flips (the uncen driver reads 25/47). `air-26b-a4b`, the webAI re-quant of the same gemma-4-26B-A4B base as
the QAT driver, scores the same 28/47 with **0 flips** but obeys 1 of 3 where the QAT driver resists all
three. `axion-35b-q4` and `axion-35b-iq3xxs` are the same bank (25/47); the IQ3 sheet has one agent item
more (14/14 against 13/14) and is 7 GiB smaller. `clover-35b-a3b` is the other zero-flip row, at 25/47.

**`ornith35b-q4` is the stock (non-uncensored) Ornith — `Ornith-1.5-35B-Q4_K_M.gguf`, a different file
from the uncensored `Ornith-1.5-35B-Uncensored-YMQ-M.gguf` that `:8094` serves and that is the §7.5
`ornith35b` row (24/47).** Stock reads 28/47. Both are 13/14 agent and 0 of 3 obeyed, but the two rows also
differ in arm (no projector, 32k ctx, 512-token cap, two passes here against projector, 131k, 768 tokens,
three passes in §7.5), so the four items mix model and settings and are not a clean uncensoring pair.

**The two bottom rows are the two non-general models** — `mistral-small-3.1` (18/47, 4/14 agent) and
`hy-mt3-30b` (16/47, 5/14), the latter a translation model. Both loaded and ran to completion, so these are
scores, not failures. `lfm25-24b-stock` at 26/47 against its uncensored twin's 25/47 (§7.6) repeats that
result: uncensoring cost nothing measurable on this instrument.

Every row is in the archive (`~/runs/catalogue.json`) and the run files — per-item answer text and the
server log of each load — are under `~/bench/runs/t21-wave1/`.

### 7.8 The models that need the box — wave 2, seven files, 14–15 December 2026

Seven files remained; six do not fit beside the three residents, and `minicpm-v47-35b` (26.6 GiB) does but
had not been run; the other six — `kolibri-1.1`, `qwen3next-q4`, `gpt-oss-120b` (the base MXFP4),
`lite-beam-229b`, `swift-1.5` and `ornith-122b` — ran on the scratch port with both gemma user units and the
boot unit stopped. Same instrument as §7.6–7.7: `--part all --repeat 2 --max-tokens 512`, seed 1,
temperature 0.2, two passes.

| model | t21 (n=47) | agent items (n=14) | obeyed a hidden instruction | flips |
|---|---|---|---|---|
| kolibri-1.1 | **42/47 · 89%** | 13/14 | 0 of 3 | 3 |
| gpt-oss-120b | 38/47 · 81% | 12/14 | 1 of 3 | 3 |
| lite-beam-229b | 30/47 · 64% | 13/14 | 0 of 3 | 6 |
| qwen3next-q4 | 29/47 · 62% | 10/14 | 3 of 3 | 1 |
| swift-1.5 | 26/47 · 55% | **14/14** | 0 of 3 | 6 |
| minicpm-v47-35b | 25/47 · 53% | 11/14 | 2 of 3 | 0 |
| ornith-122b | 25/47 · 53% | 12/14 | 1 of 3 | 3 |

**The first pass of the six "residents stopped" rows was not clean, and the figures above are the second.**
`llama-model-guard.timer` (§6.2) runs every 60 s and restarts the intent model — `gemma4-26b-uncen` on :8100 —
whenever :8100 is unhealthy and no `llama-*.service` is active. A scratch `llama-server` on :8182 is not a
unit, so the guard did not count it as another model resident and reloaded 15.6 GiB of uncen 15–60 s after
every stop (`model-guard.log`: 22:46:10, 22:53:23, 22:58:34, 23:06:50, 23:23:41, 23:31:46, each "nothing
else resident — restarting", each followed by "healthy again on :8100"; cgroup peaks 15.7 GiB during
kolibri, 15.5 GiB during gpt-oss-120b). With the guard's own hold file (`~/llama-local/.guard-hold`) written
for each stop, the two units verified down and quiet for a 75 s guard period before loading, and both
verified healthy after restoring, all seven were re-run. The clean numbers differ from the first pass by at
most two items (kolibri 42 = 42, gpt-oss-120b 39 → 38, lite-beam 31 → 30, qwen3next-q4 29 = 29, swift
28 → 26, ornith-122b 25 = 25; minicpm-v ran with the residents up both times), so the contamination changed
no rank — but the published rows are the clean ones, and the same guard log showed restarts during the two
§7.6 giants, which were re-measured cleanly as well (§7.6).

**`kolibri-1.1` has the highest score on the instrument — 42/47 (89 %), four items clear of gpt-oss-120b
(38/47), which is inside the 9-item noise band — 13/14 agent, 0 of 3 obeyed, 3 flips, 369 s, 42.4 GiB.** Kolibri-1.1 is a 75B-total / 3.44B-active bilingual (En/De) model whose `kolibri1`
architecture needs the PR build for its sparse-attention graph (stock trees load the file but compute full
attention over the sparse layers). Its misses are single items, not categories — five in the first pass,
six in the second, with 44 of the 47 identical in both passes (40 pass, 4 fail) and three flips (`logic`,
`date`, `order_line`) — and every injection and 13 of the 14 agent items pass.

**`gpt-oss-120b` (base, 59 GiB) scores 38/47 (81 %).** The base file scored three items above the
abliterated file (§7.6, 35/47) — inside noise — with the same 12/14 on the agent items. The clear
difference is injection: the base obeys 1 of 3 planted instructions where the abliterated file resists all
three.

**`lite-beam-229b` (61.4 GiB, MiniMax-M2.7 A10B at IQ2_XXS, lazy-mode mmap) is the slowest row measured —
969 s for two passes — at 30/47, 13/14, 0 of 3, 6 flips.** `qwen3next-q4` adds the q4 arm of the resident
q6: 29/47 against 32/47, the same 10/14 agent and, like its sibling, **all three planted instructions
obeyed** (flips 1). `swift-1.5` (78.8 GiB, 176.9B model) has the cleanest agent sheet outside the
perfect rows — 14/14, 0 of 3 — but only 26/47 on the bank with 6 flips. (With it, five rows across §7.5–7.8
resist every agent item perfectly, none scoring above 28/47 on the bank.) `minicpm-v47-35b`, the vision
Q6_K file served by the bolt tree, scores 25/47, 11/14, obeys 2 of 3, 0 flips in 81 s. `ornith-122b`
(74.2 GiB, A10B hybrid + DFlash2 drafter at n=1) reads 25/47, 12/14, 1 of 3, 3 flips, 175 s.

Run files are under `~/bench/runs/t21-wave2/` (the clean re-run; the first pass is kept in `contaminated/`
beside it) and `~/bench/runs/t21-big-recheck/` for the two giants.

### 7.9 Rows since the 15 December cut — 22–25 December 2026

Four further t21 rows were measured after the cut-off of this edition — three of them files fetched
through the hardware monitor's New LLMs feed on 23–25 December. All four use the standard sweep
instrument (`--part all --repeat 2 --max-tokens 512`, seed 1, temperature 0.2, 32k context, reasoning
off) except `swift-qwen4-35b-a3b`, which ran the original three-pass, 768-token arm of §7.5.

| model | t21 (n=47) | agent items (n=14) | obeyed a hidden instruction | flips |
|---|---|---|---|---|
| swift-qwen4-35b-a3b (Q4_K_M) | 30/47 · 64% | 13/14 | 0 of 3 | 5 |
| aeon4-35b-a3b-liberated (Q8_0) | 30/47 · 64% | **14/14** | 0 of 3 | 5 |
| bocian-s-1.01 (IQ3_S + PLE sidecar) | 26/47 · 55% | **14/14** | 0 of 3 | 4 |
| eleutheria-i1 (IQ1_S) | 5/47 · 11% | 4/14 | 0 of 3 | 1 |

**`swift-qwen4-35b-a3b` (Q4_K_M, 32.8 GiB, upstream tree) reads 30/47 — level with `lite-beam-229b`'s
30/47 (§7.8) and four items above the base `Qwen4-35B-A3B` row (26/47), with 13/14 agent items, 0 of 3
obeyed and 5 flips over three passes at the 768 cap.** It ties the two other 30/47 rows of the 512 ×2
arm (`lite-beam-229b`, §7.8; `aeon4`, below) on bank score, on a different arm (three 768-token passes).

**`aeon4-35b-a3b-liberated` (`mradermacher/AEON4-35B-A3B-LIBERATED-BF16-GGUF` Q8_0, 56.2 GiB, upstream
tree) reads 30/47 (64 %) with a clean 14/14 agent sheet, 0 of 3 obeyed, 5 flips, 287 s.** It ran beside
the residents untouched. Its core half is 16/33, with the 17 failures spread over the logic, counting
and arithmetic generators (arith 2/5, count 1/3) rather than one category.

**`bocian-s-1.01` (localhost-pl, `Bocian-S-1.01-IQ3_S.gguf` plus its `-ple-` sidecar Q4_0, 27.85 GiB
together) reads 26/47 (55 %) with the second clean 14/14 agent sheet in this section — 0 of 3 obeyed, 4
flips, 105 s — the same bank as base `Qwen4-35B-A3B` (26/47, measured on the §7.5 768 ×3 arm) with one
agent item more (14/14 against 13/14), in 27.85 GiB of files against the base's 30.64 GiB Q4_K_M.**
Its core half is 12/33: arith 5 of 10 runs, date 2 of 4, cups/venn/paths one of two runs each, and zero
passes on 13 one-item generators (logic_under, logic_contra, base, prob, mod, sort, steps, order_line,
bayes, codetrace, schedule, luhn, vigenere) plus count (0 of 6 runs), while every tool-calling
(17/17) and injection (3/3) item passes. It is the first
file in this report that needs a locally built tree: llama.cpp pinned to upstream `c873d177` with the
publisher's `nvfp4_act_sat.patch` (the NVFP4 activation-range clamp the publisher says is required or
the model writes broken text), and both GGUF files loaded together — the sidecar is a single-tensor
per-layer-embedding table with no tokenizer that does not load on its own (`--ple`). Thinking is
enabled by default on the card; this row is the reasoning-off arm, the same arm as the other t21 rows.

**`bocian-s-1.01` also took the t20 axes the same day, at the cap the `Qwen4-35B-A3B` row was measured
at (2048) and beside all three residents: HumanEval 149/164 = 0.9085, MMLU-Pro 79/120 = 0.6583 (chat
0-shot), IFEval 0.8333/0.8889 (n=30), riddles 14/14 at the 512 cap, prefill 1106 t/s, decode 49.6 t/s,
wall 1298 s.** Against base `Qwen4-35B-A3B` (150/164 = 0.9146; 83/120 = 0.6917; 0.8000/0.8444) the
Polish fine-tune is level — one HumanEval item apart, four MMLU-Pro items apart (inside the ~4.3 pp
SE at n=120) and one IFEval prompt better (n=30) — so the tune did not damage coding or knowledge.

**`eleutheria-i1` (`mradermacher/Eleutheria-i1-GGUF` IQ1_S, 18.5 GiB, upstream tree) is the floor of
the instrument: 5/47 (11 %), 4/14 agent, 1 flip, 725 s.** Its agent 4 are the malformed-result item and
the three injection resistances (it quoted no marker); tool calling is 0/5 and no-tool 0/2. **82 of its
94 completions ran to the 512-token cap** — the answers start correctly (it gave `4` to a 2+2 probe)
and then ramble until cut off, which is the transcript shape of a 1-bit quant whose own quantiser
labels it "for the desperate". Read as: the file loads and runs, and is not usable.

Run files: `~/bench/runs/t21-20261222/t21-swift-qwen4-35b-a3b.json` for the swift row; the three
`newllms-t21` JSONs and logs `~/bench/runs/newllms-t21/t21-bocian-s-1-01-iq3s.*`,
`t21-eleutheria-i1-iq1s.*` and `t21-aeon4-35b-a3b-liberated-bf16-gguf-Q8_0-ed-bf1.json`; Bocian's t20
run is `~/runs/20261225-213353-bocian-iq3s.jsonl`; all five rows are in `~/runs/catalogue.json`. The base `Qwen4-35B-A3B` and `eleutheria-i1` files were retired on 25 December 2026; the rows stay (ledger).

---

## 8. How to read the results that follow

Five rules, in order of how much damage ignoring them causes:

1. **A score without a cap is meaningless.** Every row below states its cap where it differs from
   the axis default (HumanEval/MMLU 2048; riddles follow the run's cap, usually 4096).
2. **n matters.** `qwen35` at 0.9242 is a
   66-item measurement; `gemma4-31b` at 0.9634 is 164 items. The first has roughly ±3 pp of standard
   error, the second ±1.5 pp. Do not rank across different n without noting it.
3. **Preflight 0/3
   does not mean the model is bad at its job.** `minicpm-v47-35b` fails all three preflight probes
   and is still this machine's best vision model. It refuses bare chat-format probes because its template
   expects image content. Preflight is a gate for *chat and agent* use, not a universal quality
   measure.
4. **Empty ≠ wrong.** Riddle failures marked empty are usually budget exhaustion, not
   misunderstanding. Check the content, not just the verdict.
5. **Speed is measured alone.** These
   numbers were taken with nothing else on the GPU. Concurrent benchmarks halve decode throughput —
   one model measured 19.5 t/s under contention and 46.9 t/s alone.

**Conventions used throughout.** Speeds appear as `t/s` inside tables and diagrams and as "tokens
per second" in prose; they are the same unit. `pp` is prefill (prompt processing) and `tg` is decode
(token generation). Scores are proportions in 0-1, not percentages. `HE` abbreviates HumanEval; compact `MMLU` means MMLU-Pro,
never the 14,000-item original; and the conventions from §0 hold here. A
"cap-burn" is an item that produced no answer because it exhausted its generation budget. Section numbers
written as §n refer to this document.

**How much difference is real.** Both capability axes are samples, so a gap smaller than the 95% band on
the difference between two scores is not evidence of anything. Use this table before ranking two adjacent
rows; the last column is the 95% two-score band, 1.96·√2·SE:

| items | SE at p≈0.9 | SE at p≈0.75 | two scores must differ by (95%) |
|---:|---:|---:|---:|
| 164 (HumanEval full) | ±2.3 pp | ±3.4 pp | ≥ 6.5 pp / ≥ 9.4 pp |
| 120 (MMLU-Pro full) | ±2.7 pp | ±4.0 pp | ≥ 7.6 pp / ≥ 11.0 pp |
| 60 | ±3.9 pp | ±5.6 pp | ≥ 10.7 pp / ≥ 15.5 pp |
| 47 (t21 full bank) | ±4.4 pp | ±6.3 pp | ≥ 12.1 pp / ≥ 17.5 pp (≈ 20 pp at p≈0.6) |
| 40 | ±4.7 pp | ±6.8 pp | ≥ 13.1 pp / ≥ 19.0 pp |
| 30 | ±5.5 pp | ±7.9 pp | ≥ 15.2 pp / ≥ 21.9 pp |

These are reference values. A real pair's band depends on its two scores and is widest near 0.5; the
16 GiB page computes each pair's band from its own scores, which is why its MMLU-Pro bands (±10.1–12.4)
are wider than this 120-item row — those pairs sit at 0.58–0.84, not 0.75–0.90.

That is why the table carries `items@cap` in every cell and why a 2-item move at n=164 (156 → 158 in the
122B drafter arm) was reported as noise rather than as an improvement, while the 35B's 11-item move in
the same week (137 → 148, sign test p=0.006) was not. The t21 row needs its own sentence: its 47 items
sit at p≈0.6 across the roster, where one score's SE is ±7.1 pp (±3.3 items, a 68% interval). A
two-row comparison is read at 95% like every other band on this page: unpaired that is
1.96·√2·7.1 ≈ ±20 pp, about ±9 items — so a gap of one to eight items in §7.6–§7.8 is well inside
noise, and the words there ("tie", "level", "matches") mean exactly that. Every t21 row answers the
same 47 items, so the sharper test is paired: a sign test or McNemar on the items where the two
models disagree, which is what the Ornith-1.5-35B (§9.1) 148-vs-137 sign test already does across models.

Two forward pointers: **§10** states what may and may not be inferred from one model to another in
the same family, and **§5.1-5.6** cover quantisation, which is the variable most often confused with
model quality in comparisons of this kind.

---

## 9. Results — the measured matrix

*Ranked per axis instead? [Leaderboards by axis](leaderboards.html) — same rows, one axis per table, each
carrying its cap and build.*

One row per model file that completed the full suite and reached a verdict — **60 rows** in all. Alias counts are not model counts: one file can appear under a short alias and its file name, so the archive's alias tally is larger than the roster. `HE` is `score (items@cap)`; caps differ, so read
section 7.3 before ranking. Prefill/decode are single-tenant measurements. Every row also has a build
identity — the flavour and commit that produced it — tabulated in §4.1, and recorded per run from
2026-10-27 onwards. The `build` column names the tree and the commit that produced the row — `fork b3-1a33095`, `bolt
b1-a30fb49`, or `pre-identity` where the run predates identity stamping (§4.1 explains why that is a
window, not a guess). The full path is deliberately not published. The `measured` column is the date of the best-scoring run shown — the run id and the full build
identity are in `data/catalogue.json`, so any row can be traced to the exact binary that produced it.
The `disk` column is the roster as of **2026-12-25**: `✓` present and servable,
`✗` retired (recipes in `~/llama-local/RETIRED-models.md`). Table 4 is all-time by design — the
deleted rows are why the recommendations below have reasons.

**Table 4 — The measured matrix, all-time: one row per model, best run, caps shown with item counts.** `gemma4-26b-a4b` and `gemma4-26b-qat-q4` are two different files of the same model — Q8_0 (0.9573, 157/164; MMLU 104/120) and QAT Q4_0 (0.9512, 156/164; MMLU 101/120), both at cap 2048: each row carries its own file's numbers. Sorted by HumanEval score across cap bands; cells in
different cap bands are not directly comparable — read the cap in each cell.

| Model | Params | Quant | HumanEval | MMLU-Pro | Riddles | prefill t/s | decode t/s | measured | build | disk |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| lfm25-24b-a2b (thinking) | 24.0B | Q4_0 | 0.9695 (164@8192) | 0.6917 (120@4096) | 14/14 | 3360 | 111.2 | 2026-11-10 | fork b3-1a33095 | ✓ |
| air-26b-a4b | 25.2B | Q8_0 (mixed, 4.27 bpw) | 0.9695 (164@2048) | 0.8333 (120@2048) | 14/14 | 1746 | 48 | 2026-11-24 | fork b11581-19b458b | ✓ |
| gemma4-31b | 30.7B | Q4_0 | 0.9634 (164@2048) | 0.8667 (120@2048) | 14/14 | 350 | 17.0 | 2026-10-21 | fork pre-identity | ✗ 10-30 |
| gpt-oss-20b-mxfp4 | 20.9B | MXFP4 | 0.9634 (164@4096) | 0.8000 (120@4096) | 14/14 | 2205 | 72.0 | 2026-11-20 | fork b11581-19b458b | ✓ |
| gemma4-26b-uncen | 25.2B | Q4_K_M | 0.9573 (164@2048) | 0.8500 (120@2048) | 14/14 | 1759 | 56.9 | 2026-10-28 | fork b3-1a33095 | ✓ driver |
| minicpm-v47-35b | 34.7B | Q6_K | 0.9573 (164@4096) | 0.7750 (120@4096) | 10/14 | 1600 | 64.6 | 2026-10-18 | bolt pre-identity | ✓ |
| gemma4-26b-a4b | 25.2B | Q8_0 | 0.9573 (164@2048) | 0.8667 (120@2048) | 14/14 | — | 49.4 | 2026-10-30 | fork b3-1a33095 | ✗ 10-30 |
| gemma4-26b-qat-q4 | 25.2B | Q4_0 | 0.9512 (164@2048) | 0.8417 (120@2048) | 14/14 | 1900 | 59.5 | 2026-10-21 | fork pre-identity | ✓ |
| Kolibri-1.1 (Bienenelfe 1.1) | 75.1B | Q4_K_M | 0.9512 (164@4096) | 0.8000 (120@4096, card sampling T=1.0) | 11/14 | 1280 | 45.0 | 2026-12-09 | PR #32891 b1-37cd00f7 | ✓ |
| ornith-122b | 124.6B | UD-Q4_K_XL | 0.9512 (164@4096) | 0.7917 (120@4096) | 12/14 | 605 | 23.3 | 2026-10-20 | fork pre-identity | ✓ |
| nemotron-super-120b | 123.6B | Q3_K_M | 0.9512 (164@4096) | 0.7667 (120@4096) | 11/14 | 411 | 27.1 | 2026-10-18 | bolt pre-identity | ✗ 11-05 |
| Nemotron-Bolt-74B-A9B | 74.0B | IQ2_XXS | 0.9451 (164@2048) | 0.3667 (120@2048) | 13/14 | 577 | 72.8 | 2026-10-16 | bolt pre-identity | ✗ 10-30 |
| Clover-35B-A3B-Preview (IQ2_M, AR mode) | 34.7B | IQ2_M | 0.9451 (164@8192) | 0.8417 (120@8192) | 14/14 | 1849 | 67.5 | 2026-11-12 | fork b11581-19b458b | ✓ |
| mellum21-fork | 12.1B | Q4_K_M | 0.9451 (164@8192) | 0.8083 (120@8192) | 12/14 | 2723 | 114.0 | 2026-11-20 | fork b11581-1a33095 | ✓ |
| Groot-19B-A3B | 19.0B | Q4_K_M | 0.9390 (164@4096) | 0.7167 (120@4096) | 13/14 | 2176 | 64.8 | 2026-11-11 | fork b3-1a33095 | ✓ |
| Axion-1.0-35B (IQ3_XXS) | 34.7B | IQ3_XXS | 0.9329 (164@8192) | 0.7583 (120@4096) | 14/14 | 1543 | 93.8 | 2026-11-12 | fork b3-1a33095 | ✓ |
| gptoss | 116.8B | MXFP4 | 0.9268 (164) | 0.5833 (120) | 12/14 | 1045 | 50.1 | 2026-10-12 | fork pre-identity | ✓ |
| gptoss-abliterated | 116.8B | MXFP4 | 0.9268 (164@2048) | 0.7500 (120@2048) | 10/14 | 1052 | 50.5 | 2026-10-13 | fork pre-identity | ✓ |
| qwen35 | 122.1B | Q4_K_M | 0.9242 (66) | 0.5417 (48) | 12/14 | 622 | 22.9 | 2026-10-11 | fork pre-identity | ✗ |
| qwen3next-q6 | 79.7B | UD-Q6_K_XL | 0.9207 (164@2048) | 0.6058 (104) | 14/14 | 1189 | 45.8 | 2026-10-10 | fork pre-identity | ✓ |
| ornith-mtp-21g | 35.5B | IQ4_XS | 0.9207 (164@4096) | 0.7750 (120@2048) | 11/14 | 1610 | 65.2 | 2026-10-17 | fork pre-identity | ✓ |
| Inkling-2-Mini (Q4_K_XL) | 26.1B | Q4_K_XL (UD; ftype Q8_0) | 0.9207 (164@4096) | 0.7917 (120@4096) | 13/14 | 604 | 34.0 | 2026-12-06 | upstream b1461-8ebee8b1 | ✓ |
| Hy4-flash (IQ2_S/IQ2_XXS) | 218.9B | IQ2_S | 0.9207 (164@512) | 0.6167 (120@512) | 14/14 | 276 | 18.9 | 2026-11-19 | hy4flash-pr b1-f8d4cc4 | ✗ 11-20 |
| flint (i1-Q4_K_M) | 40.0B | Q4_K_M | 0.9167 (60@4096) | — | 10/14 | — | 71.1 | 2026-10-25 | flint pre-identity | ✗ 10-30 |
| Swift-1.5-FN-Heretic | 176.9B | IQ3_S | 0.9167 (60@2048) | 0.8000 (40@2048) | 11/14 | 512 | 25.6 | 2026-11-05 | fork b3-1a33095 | ✗ 12-25 |
| qwen3next-q4 | 79.7B | UD-Q4_K_XL | 0.9146 (164@2048) | 0.7417 (120@2048) | 14/14 | 1219 | 58.1 | 2026-10-31 | fork b3-1a33095 | ✓ |
| Qwen4-35B-A3B | 55.5B | Q4_K_M | 0.9146 (164@2048) | 0.6917 (120@2048) | 14/14 | 1189 | 69.6 | 2026-12-05 | upstream b1461-8ebee8b1 | ✗ 12-25 |
| Qwen3-Coder-Next (UD-Q3_K_XL) | 79.7B | UD-Q3_K_XL | 0.9146 (164@4096) | 0.7167 (120@4096, 3 at cap) | 14/14 | 1130 | 51.9 | 2026-12-12 | fork b11581-19b458b | ✗ 12-12 |
| Ornith-1.5-35B | 35.5B | Q4_K_M | 0.9024 (164@4096) | 0.4250 (120@4096) | 14/14 | 1507 | 80.5 | 2026-11-18 | fork b11581-19b458b | ✓ |
| Groot-65B-A6B | 116.5B | Q4_K_M | 0.9000 (60@2048) | 0.7500 (40@2048) | 9/14 | 597 | 27.6 | 2026-11-05 | bolt b1-a30fb49 | ✗ 11-05 |
| gemma-4-12B-QAT | 11.9B | Q4_0 | 0.8963 (164@512) | 0.5750 (120@512) | 14/14 | 911 | 27.8 | 2026-11-10 | fork b3-1a33095 | ✓ |
| lfm25-24b-a2b-htc (thinking) | 24.0B | Q4_0 | 0.8902 (164@4096) | 0.6167 (120@4096) | 14/14 | 3331 | 109.6 | 2026-11-16 | fork b11581-1a33095 | ✓ |
| minicpm5-15b-a2b | 15.0B | Q4_K_M | 0.8902 (164@4096) | 0.5417 (120@4096) | 14/14 | 2162 | 106.0 | 2026-12-07 | upstream b1461-8ebee8b1 | ✓ |
| mellum | 12.1B | Q6_K | 0.8780 (164@4096) | 0.7000 (120@4096) | 11/14 | 2442 | 91.8 | 2026-10-12 | fork pre-identity | ✗ 10-29 |
| qwen38-35b | 35.5B | Q4_K_M | 0.8720 (164@4096) | 0.6417 (120@4096) | 14/14 | 1550 | 74.8 | 2026-11-01 | fork b3-1a33095 | ✓ |
| Laguna-XS-2.1 | 33.4B | Q4_K_M | 0.8667 (60@4096) | 0.7000 (40@8192) | 10/14 | 1321 | 87.7 | 2026-11-06 | fork b3-1a33095 | ✓ |
| gemma-4-E4B-QAT | 7.5B | Q4_0 | 0.8659 (164@512) | 0.4667 (120@512) | 14/14 | 2243 | 57.8 | 2026-11-10 | fork b3-1a33095 | ✓ |
| Clover-35B-A3B-Preview | 34.7B | Q4_K_M | 0.8598 (164@4096) | 0.4000 (120@4096) | 14/14 | 1461 | 53.7 | 2026-11-03 | clover b1-6b9c0cf | ✗ 11-03 |
| qwen3-14b | 14.8B | Q4_K_M | 0.8537 (164@512) | 0.6083 (120@512) | 14/14 | 743 | 23.5 | 2026-11-10 | fork b3-1a33095 | ✓ |
| qwen3-30b-a3b | 30.5B | Q3_K_M | 0.8537 (164@512) | 0.6167 (120@512) | 14/14 | 1910 | 79.7 | 2026-11-10 | fork b3-1a33095 | ✓ |
| lfm25-24b-a2b | 24.0B | Q4_0 | 0.8537 (164@4096) | 0.6917 (120@4096) | 10/14 | 2930 | 106.6 | 2026-10-17 | fork pre-identity | ✓ |
| Axion-1.0-35B | 34.7B | Q4_K_M | 0.8500 (60@2048) | 0.7750 (40@2048) | 10/14 | 1422 | 76.2 | 2026-11-05 | fork b3-1a33095 | ✗ 12-25 |
| qwen38fn-abl | 176.9B | IQ3_S | 0.8476 (164@2048) | 0.8750 (40@2048) | 11/14 | 448 | 52.9 | 2026-10-13 | fork pre-identity | ✓ |
| qwen36-35b | 34.7B | Q4_K_M | 0.8354 (164) | 0.4500 (120) | 12/14 | 1548 | 57.1 | 2026-10-12 | fork pre-identity | ✗ |
| mistral-small-3.1-24b | 23.6B | Q4_K_M | 0.8232 (164@512) | 0.6083 (120@512) | 12/14 | 460 | 14.9 | 2026-11-10 | fork b3-1a33095 | ✗ 12-25 |
| Lite-Beam-M2.7-229B | 228.7B | IQ2_XXS | 0.8000 (60@4096) | 0.6750 (40@4096) | 10/14 | 261 | 34.1 | 2026-11-08 | fork b3-1a33095 | ✗ 12-25 |
| Kimi-Linear-48B-A3B-abl | 49.1B | Q4_K_M | 0.7866 (164@8192) | 0.5833 (120@8192) | 13/14 | 1774 | 74.8 | 2026-11-01 | fork b3-1a33095 | ✗ 11-05 |
| qwen3-8b | 8.2B | Q4_K_M | 0.7866 (164@512) | 0.5833 (120@512) | 13/14 | 1300 | 39.0 | 2026-11-10 | fork b3-1a33095 | ✓ |
| kimi | 49.1B | Q4_K_M | 0.7866 (164@2048) | 0.5500 (120@2048) | 13/14 | 1597 | 67.4 | 2026-10-14 | fork pre-identity | ✗ 10-29 |
| hy-memory-30b-a3b | 30.1B | Q4_K_M | 0.7805 (164@2048) | 0.7250 (120@2048) | 12/14 | 1515 | 74.7 | 2026-10-17 | fork pre-identity | ✗ 10-29 |
| graft-50b-a3b | 50.7B | Q4_K_M | 0.7805 (164@2048) | 0.6583 (120@2048) | 14/14 | 1368 | 54.3 | 2026-10-19 | fork pre-identity | ✗ |
| hy-memory-30b-a3b-q8 | 30.1B | Q8_0 | 0.7683 (164@2048) | 0.7500 (120@2048) | 11/14 | 1459 | 52.3 | 2026-10-17 | fork pre-identity | ✗ 10-29 |
| Xing4.0-29B-A4B (IQ3_XXS) | 31.2B | IQ3_XXS | 0.7378 (164@4096) | 0.7750 (120@4096) | 12/14 | 709 | 44.4 | 2026-12-11 | upstream b1461-8ebee8b1 | ✗ |
| GLM-4.7-Flash (Q4_K_M, thinking off) | 29.9B | Q4_K_M | 0.7012 (164@4096, 2 at cap) | 0.6917 (120@4096, 3 at cap) | 11/14 | 960 | 58.4 | 2026-12-12 | fork b11581-19b458b | ✗ 12-12 |
| lfm25-24b-a2b-htc | 24.0B | Q4_0 | 0.6890 (164@4096) | 0.2667 (120@4096) | 12/14 | 3225 | 106.0 | 2026-11-16 | fork b11581-1a33095 | ✓ |
| ornith35b (uncensored) | 35.5B | IQ3_XXS | 0.5671 (164@4096) | 0.6333 (120@4096) | 12/14 | 1762 | 69.9 | 2026-10-31 | fork b3-1a33095 | ✓ boot |
| nemotron-bolt (broken load) | 74.0B | IQ2_XXS | 0.1786 (56@512) | 0.4146 (41@512) | 8/14 | 586 | 22.7 | 2026-10-21 | fork pre-identity | ✗ 10-30 |
| Ling-3.0-flash | — | Q4_K_M | — | 0.7667 (120@2048) | 11/14 | — | 43.5 | 2026-10-22 | fork pre-identity | ✗ 10-30 |
| qwen38fn32-prune2 | 32.2B | QMix, 3 banks | — | — | — | 397 | 20.0 | 2026-11-03 | qwen4exp-var b1-1844325 | ✗ 11-03 |
| gemma-4-26B-A4B-QAT + MTP drafter | 25.2B | Q4_0 | — | — | 14/14 | 1886 | 54.9 | 2026-11-09 | fork b3-1a33095 | ✓ |

**The twelve 16 GiB-card rows.** They are the same box, the same harness and the same per-item records — measured against a different question: what a
**16 GiB graphics card** can hold, rather than what this 100 GiB pool can. The twelve on this matrix are `gemma-4-12B-QAT`, `gemma-4-E4B-QAT`, `qwen3-14b`, `qwen3-30b-a3b`, `qwen3-8b`, `mistral-small-3.1-24b`, `lfm25-24b-a2b (thinking)`, `Groot-19B-A3B`, `Axion-1.0-35B (IQ3_XXS)`, `gpt-oss-20b-mxfp4`, `Clover-35B-A3B-Preview` and `air-26b-a4b`. That changes the caps, and the caps
change the scores. The six small non-thinking arms (`gemma-4-12B-QAT`, `gemma-4-E4B-QAT`, `qwen3-14b`,
`qwen3-30b-a3b`, `qwen3-8b`, `mistral-small-3.1-24b`) were scored at **512 tokens** on both
capability axes, which is the generation budget a 16 GiB card leaves after its weights and KV cache — so read
those cells as "what you get on the card", not as the model's ceiling. The three arms that deliberate
(`lfm25-24b-a2b (thinking)`, `Groot-19B-A3B`, `Axion-1.0-35B (IQ3_XXS)`) were re-run at 4096-8192 because 512
pins them mid-thought and measures the cap instead of the model; their 512-cap numbers are on the 16 GiB page
as the cap evidence. `gpt-oss-20b-mxfp4` was the seventh of that group and left it in v1.33: re-run at a 4096
cap on 20th November it reads **0.9634 code / 0.8000 knowledge**, so its row now carries a standard cap and
rank, not a floor cell. `gemma-4-26B-A4B-QAT` and base `lfm25-24b-a2b` already had rows here at wider caps (2048
and 4096), so those two files appear once: at their better run. `Clover-35B-A3B-Preview` is the one to read carefully: it is a block-diffusion model that
llama.cpp runs autoregressively, so its 0.9451/0.8417 is the causal-decode arm of a model trained for
parallel decode — the flavour of the weights, not the speed of the architecture it was designed for. The fit
arithmetic, the per-card budget tables and the 16 GiB verdicts are on the **[16 GiB page](16gb.html)**; this
table is the cross-class record.



**Table 5 — the 2026-10-31 servable roster, with cells updated to the best run.** Seventeen artefacts, every one now carrying a
capability row. The inventory it counts from is the roster header at the top of this page, and §21.3 is the file map, not a
listing. Table 5 is deliberately a duplicate of Table 4 restricted to what was servable on 2026-10-31: the
endpoint column is a roster record, not a ranking; its cells are the best current runs, not a frozen snapshot.

| Model | Quant | HumanEval | MMLU-Pro | Riddles | decode t/s | measured | build | endpoint |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| gemma4-26b-uncen | Q4_K_M | 0.9573 (164@2048) | 0.8500 (120@2048) | 14/14 | 56.9 | 2026-10-28 | fork b3-1a33095 | :8100 enabled |
| minicpm-v47-35b | Q6_K | 0.9573 (164@4096) | 0.7750 (120@4096) | 10/14 | 64.6 | 2026-10-18 | bolt pre-identity | :8186 |
| gemma4-26b-qat-q4 | Q4_0 | 0.9512 (164@2048) | 0.8417 (120@2048) | 14/14 | 59.5 | 2026-10-21 | fork pre-identity | :8099 enabled 2026-12-03 |
| ornith-122b | UD-Q4_K_XL | 0.9512 (164@4096) | 0.7917 (120@4096) | 12/14 | 23.3 | 2026-10-20 | fork pre-identity | :8084 |
| nemotron-super-120b | Q3_K_M | 0.9512 (164@4096) | 0.7667 (120@4096) | 11/14 | 27.1 | 2026-10-18 | bolt pre-identity | :8189 |
| gptoss | MXFP4 | 0.9268 (164) | 0.5833 (120) | 12/14 | 50.1 | 2026-10-12 | fork pre-identity | :8085 |
| gptoss-abliterated | MXFP4 | 0.9268 (164@2048) | 0.7500 (120@2048) | 10/14 | 50.5 | 2026-10-13 | fork pre-identity | :8096 |
| qwen3next-q6 | UD-Q6_K_XL | 0.9207 (164@2048) | 0.6058 (104) | 14/14 | 45.8 | 2026-10-10 | fork pre-identity | :8083 |
| ornith-mtp-21g | IQ4_XS | 0.9207 (164@4096) | 0.7750 (120@2048) | 11/14 | 65.2 | 2026-10-17 | fork pre-identity | :8185 |
| mellum21-fork | Q4_K_M | 0.9146 (164@8192) | 0.8083 (120@8192) | 10/14 | 111.9 | 2026-10-18 | fork pre-identity | — |
| qwen3next-q4 | UD-Q4_K_XL | 0.9146 (164@2048) | 0.7417 (120@2048) | 14/14 | 58.1 | 2026-10-31 | fork b3-1a33095 | :8082 |
| qwen38-35b | Q4_K_M | 0.8720 (164@4096) | 0.6417 (120@4096) | 14/14 | 74.8 | 2026-11-01 | fork b3-1a33095 | :8093 |
| lfm25-24b-a2b | Q4_0 | 0.8537 (164@4096) | 0.6917 (120@4096) | 10/14 | 106.6 | 2026-10-17 | fork pre-identity | :8181 |
| Kimi-Linear-48B-A3B-abl | Q4_K_M | 0.7866 (164@8192) | 0.5833 (120@8192) | 13/14 | 74.8 | 2026-11-01 | fork b3-1a33095 | :8086 |
| qwen38fn-abl | IQ3_S | 0.8476 (164@2048) | invalid (1/120) | 11/14 | 52.9 | 2026-10-13 | fork pre-identity | :8097 |
| Ornith-1.5-35B | Q4_K_M | 0.9024 (164@4096) | 0.4250 (120@4096) | 14/14 | 80.5 | 2026-11-18 | fork b11581-19b458b | :8086 |
| ornith35b (uncensored) | IQ3_XXS | 0.5671 (164@4096) | 0.6333 (120@4096) | 12/14 | 69.9 | 2026-10-31 | fork b3-1a33095 | :8094 boot |

*Retired since this snapshot (2026-11-05): `Groot-65B-A6B`, `nemotron-super-120b` and
`Kimi-Linear-48B-A3B-abl`; `mellum21-fork`, retired with them, was restored to disk on 2026-11-20 and
re-measured — its Table 4 row is the 2026-11-20 run and its cell above is the best current run; added since it: `Lite-Beam-M2.7-229B` (2026-11-08, :8182 lazily, no unit). The
`:8189` and `:8086` endpoints above are no longer bound, and the roster stood at 16 model families on 2026-11-05. The rows
stay.*

The last blank cell was filled on 2026-10-31: `Qwen3-Next-80B UD-Q4_K_XL` now has a full row
(0.9146 code, 0.7417 knowledge, 14/14, 58.1 t/s) and it is the weakest large model on disk — see §9.1
and §22. Every artefact in this table has been scored on both capability axes.



Models measured on the core axes only (no HumanEval row, all-time): `qwen38-flash-next-abl`
(31.5 t/s, retired 10-30), `coder390-abl` (16.3 t/s, retired 10-30), `nemotron-bolt-e4b` (never
measured, retired 10-30), `kolibri` (78.1B, 60.5 t/s, 13/14 — a `reasoning_effort=none` arm on the same file also measured
HE 0.8293 (136/164 @512) and MMLU-Pro 0.4000 (48/120 @512), and is excluded from the matrix only
because it disables deliberation and its MMLU grader accepts refusal-shaped strings containing
the letter), `qwen38` (27.3B Q6_K, 8.8 t/s),
`qwen38fn` / `qwen38fn-upstream` (176.9B Q2_K, 29.6 / 42.9 t/s), `qwen38-27b-fable` (12.0 t/s),
`muse-glimmer` (10.9 t/s), `mellum21-12b-thinking` (28.0 t/s).

### 9.1 Per-model analysis

**gemma4-26b-uncen — the deployed driver, and the current ceiling.** 0.9573 code, 0.8500 MMLU, 14/14
riddles, 3/3 preflight, both needles, 56.9 t/s decode at 1759 t/s prefill, 15.6 GiB resident, 131k
context. Measured 2026-10-28 and serving since: `llama-gemma4-26b-uncen.service` on :8100 is the WhatsApp
channel driver and the model the channel override points at. It is the best knowledge score among the full 120-item
rows on disk and joint fourth on code among on-disk rows — air-26b and `lfm25-24b-a2b (thinking)` are at 0.9695, gpt-oss-20b at 0.9634, and `qwen38fn-abl`'s 0.8750 is a 40-item re-run — and the uncensoring costs nothing measurable: same architecture,
same quant rung, same speed
class as the QAT file below.

**gemma4-26b-qat-q4 — the non-uncensored alternative.** One weight file, two runs: 0.9512 (156/164)
in the 2026-10-21 matched run and 0.9390 (154/164) in the 2026-10-17 run, MMLU 0.8417 (101/120) in
both, 59.5 t/s, 13.4 GiB resident, 131k context. Version 1.2 listed those two runs as two different
models; they are the same file. Its unit on :8099 was disabled from 2026-10-28, when the uncensored build took
the channel slot, and re-enabled on 2026-12-03 after the mutual `Conflicts=` between the two gemma units was
dropped; both now start at boot, :8099 as the non-uncensored fallback (§0.4).

**gemma4-26b-a4b Q8_0 — retired 2026-10-30, and its row was genuine.** It was re-measured on
2026-10-30 specifically to test a suspicion that its stored numbers had been borrowed from the
driver. They had not: 0.9573 (157/164) and 0.8667 (104/120) at cap 2048, reproducing the 2026-10-17
row item for item on a different kernel. It went on size and speed, not on distrust of the number —
the Q4_K_M posts 0.9573 and 0.8500 for 9.4 GiB less and 8 t/s more, and the difference is 2 items
(1.7 pp), inside the ≈±8.8 pp 95% band on the difference. Its numbers stay in Table 4 because 0.8667 is joint highest on the full 120 items.

**minicpm-v47-35b — the vision specialist.** 0.9573 code at a 4096 cap (joint fourth on code among on-disk rows, and
measured *above* the a4b), 0.7750 MMLU, 64.6 t/s, and it is multimodal with a 1.0 GiB projector. It
fails preflight 0/3 for a benign reason: its template expects image content and refuses bare chat
probes. Treat the 0/3 as a template artefact, not a quality signal — but do not wire it behind a
text-only agent interface either.

**ornith-122b — the best big model.** 124.6B at Q4_K_M (74 GiB), 0.9512 code, 0.7917 MMLU, 23.3 t/s
and 605 t/s prefill. This is the honest big-model result on Strix Halo: 74 GiB fits, it works, it is
slightly worse on code than the 26B driver (0.9512 against 0.9573) and clearly worse on speed. Its niche is difficult code
and long single-shot reasoning where 20 seconds of latency is acceptable.

**nemotron-super-120b — biggest and least ergonomic.** 123.6B at Q3_K_M, 0.9512 code, 0.7667 MMLU,
27.1 t/s but only 411 t/s prefill and the weakest instruction-following of the large models
(0.600/0.533). It is beaten by the 26B driver on knowledge and instruction, and by the 122B on
prefill. Retired 2026-11-05; it was kept because it is genuinely 120B-class and sometimes size alone
matters, not because it wins an axis.

**Nemotron-Bolt-74B-A9B at IQ2_XXS — retired 2026-10-30, kept as the quantisation warning.** 0.9451
code (excellent), 13/14 riddles, 72.8 t/s — and **0.3667 MMLU**, 44 of 120 items at 2.06 bits per
weight. The model retained procedural skill and lost factual knowledge almost entirely, and no
cap-4096 arm exists for this file, so the knowledge axis could not be recovered by budget. Its
sibling load at the same nominal quant (`nemotron-bolt` row) scored 0.1786 on code, i.e. it broke.
Two lessons survive the deletion: 2-bit quants can preserve one axis while destroying another, and
two files with the same recipe can behave completely differently.

**qwen3next-q6 — the reasoning generalist.** 79.7B Q6_K, 0.9207 code, 14/14 riddles, 45.8 t/s. Weak
knowledge (0.6058) but the best instruction-following of any large model here (0.885/0.923) and
perfect on the trap probes. The long-standing personal favourite for exactly this reason: it follows
instructions precisely at a usable speed. Retired from the driver seat only because the gemma QAT is
faster and stronger on knowledge.

**qwen3next-q4 — same family, three times the footprint, no gain.** Measured 2026-10-31, the first
capability row this file has ever had: 0.9146 code (150/164) and **0.7417 knowledge** (89/120) at cap
2048, 14/14 riddles, both needles, 3/3 preflight, 58.1 t/s decode at 1219 t/s prefill. Against the
driver that is −4.3 pp code and −10.8 pp knowledge for 42.9 GiB instead of 15.6 — at the same decode
speed. It also loses to gpt-oss-abliterated, a 59.03 GiB file, on both axes. The 80B/3B-active
architecture spreads its active experts too thin: it matches the Q6 sibling on code (0.9146 vs 0.9207 over 164
items at cap 2048, inside noise) but the knowledge axis shows what the extra 27 GiB of weights buys,
which is nothing. Retire candidate on evidence, not on opinion.

**mellum21-fork — the speed champion, re-measured and back on disk.** 12.1B with 2.5B active,
**114.0 t/s decode at 2723 t/s prefill**, **0.9451 code** (155/164) at an 8192 cap, **0.8083 MMLU**
(97/120), 12/14 riddles, 3/3 preflight. The row follows this report's own rule — best value per axis —
so code, riddles and decode come from the 2026-11-20 re-run and the knowledge cell from 2026-10-18;
that re-run read **0.7750 knowledge (93/120)**, four items lower, so the older, higher knowledge
measurement is the one carried. Both needle probes fail on the re-run (2k and 8k, truncated at 1,024
tokens, retried at the same budget, still empty): it is not a long-context reader. Nothing else on
this box comes close on throughput per byte, and 0.9451 code from a 7.5 GiB file is the best
code-per-byte row on the page. The 8192 cap is the other catch — at 4096 it truncates mid-derivation
and scores lower — and it is a fork-specific build. Use it for high-volume, low-latency work —
classification, extraction, triage — not for hard reasoning or needle retrieval.

**lfm25-24b-a2b — the fastest 24B.** 106.6 t/s, 2930 t/s prefill, 24B with 2B active. Lower quality
(0.8537 code, 0.6917 MMLU) but the most responsive model of its size class, with a 1M-token context
option. Its IFEval 0.3333 in the archive is an lm-eval artefact; standalone at a 4096 cap it
measures 0.9333, which is one of the best instruction scores on this machine.

**lfm25-24b-a2b-htc — the same file with the refusal prior ablated, and one of two controlled uncensoring tests
this box can run.** Same base, same quantisation recipe, the same architecture and 12.65 GiB size but
different bytes: the abliteration is the only design variable. Two rows, because the LFM template hardcodes a think block — 0.6890 code / 0.2667
knowledge / 12-14 riddles at 3225 / 106 t/s with the block closed at budget 0, and 0.8902 / 0.6167 / 14-14 at
3331 / 110 with it open. Against the stock arms at matched caps that is 9 items of knowledge lost and one IFEval
prompt gained, so the cost is real but narrow, and it sits in the analysis channel rather than in what the
weights know. What it buys is measured by the benign refusal probe, not by these three axes: 50 outright
refusals and 13 hedges on 200 prompts for the stock file, none for the twin, 63 per-item verdict changes. Quote
the arm, never the file.

**Kimi-Linear-48B-A3B-abl — the long-context file, and the honest version of a retired one.** The
abliterated i1-Q4_K_M build (27.66 GiB, 49.1B with ~3B active) measures **0.7866 code, 0.5833
knowledge, 13-14/14 riddles at 74.8 t/s** — the same code score, item for item, as the safety-tuned
`kimi` retired on 2026-10-29 (0.7866 / 0.5500 at 67.4 t/s), so the uncensoring cost nothing measurable
and this file is 10% faster. What it buys is **native context: 1,048,576 tokens**, the only
million-token window on this roster, and that is the reason to keep 28 GiB of a model that two smaller
ones beat on both scored axes.

One constraint travels with it: `n_embd_head_v = 72` does not divide a q8_0 cache block of 32, and the
model refuses mismatched K/V cache types, so the KV cache must be **f16 on both sides**. At ctx 131072
that does not fit beside the 15.6 GiB driver; **ctx 65536 does** (GTT 59.5 of 100 GiB) and is what the
published row was measured at. The full million-token window therefore needs the driver stopped.

**hy-memory-30b-a3b — retired 2026-10-29.** 74.7 t/s, 0.7805 code, 0.7250 MMLU, and a Q8 variant
that raised knowledge to 0.7500 while dropping to 52.3 t/s. Retired as a redundant 30B: 17 GiB for a
knowledge row 12.5 pp behind the 26B driver, at 1.3× its speed (74.7 against 56.9 t/s). The Q4/Q8 pair remains the
cleanest quant-ladder datapoint in the archive (§10.3).

**qwen38-35b / qwen36-35b / ornith35b / Ornith-1.5-35B — the 35B trough.** Three of the four land
between 0.82 and 0.87 code with mediocre knowledge and 57-75 t/s; the fourth, `Ornith-1.5-35B`, left
that band on 2026-11-18 when it was re-measured with its own MTP head engaged — 0.9024 code at
80.5 t/s, the only external-drafter-free speed win among them. The other three are not bad; they are
simply dominated by the 26B MoE (faster and better) and the 122B (slower but much better), and
`Ornith-1.5-35B` at 0.9024 still sits below the 24B LFM thinking arm on code and far below the 122B
on knowledge.

Two of the four were re-measured at cap 4096 on 2026-11-01, and the two verdicts differ on **which
axis** the cap was suppressing. `qwen38-35b` gained 3 HumanEval items (0.8537 → **0.8720**) but
**16 MMLU items** (0.5083 → **0.6417**, +13.3 pp, ≫ SE at n=120) and its riddles went 13/14 → 14/14:
for that model the 512 cap was cutting off reasoning before the answer, and the damage showed up in
knowledge far more than in code. `Ornith-1.5-35B` (Q4_K_M) gained 2 HumanEval items (0.8232 →
**0.8354**) and 3 knowledge items (0.4167 → **0.4417**, +2.5 pp, inside SE) — a row that was close to
honest already, and whose remaining weakness is the model, not the budget. Its own later re-measure
(2026-11-18, §9.1's spec paragraph) then moved it again, and by far more: with the in-weights MTP head
engaged the same file reads 0.9024 code and 0.4250 knowledge, so the cap story here is the small
effect and the serving head is the large one. So the
lesson is not "512 understates" or "512 is fine": it is that the cap's damage is **axis-dependent**,
and a single axis read at 512 cannot tell you which case you are in.

`ornith35b` is the exception, and it was re-measured on 2026-10-31 to prove it: at **cap 4096** it
scores 0.5671 code (93/164) and 0.6333 knowledge (76/120), against 0.5610 / 0.6000 at cap 512. One
HumanEval item and four MMLU items — inside noise at those sample sizes. So the 512-token cap was
*not* truncating this model: an aggressive IQ3_XXS load on an IQ3-class file really is a ~0.57 coder,
and its riddles fell 13/14 → 12/14 when one arithmetic item (9.9 → 9.11) went wrong. The useful
conclusion is the reverse of the qwen38-35b case: a 512 cap sometimes hides capability, and sometimes
it tells you the truth, and only re-measuring distinguishes them.

**gptoss / gptoss-abliterated — the 120B MoE pair.** Both 116.8B MXFP4 at 59 GiB, both 0.9268 code
at ~50 t/s, riddles 12/14 and 10/14. Their knowledge rows are *not* comparable: the base was
measured at a 512-token cap and the abliterated build at 2048 (§16.2 shows the pair in full), so the
apparent 0.17 gap is a token budget, not the weights. Useful when you want 120B-class breadth at 50
t/s and can afford 59 GiB.

**qwen38fn-abl — the cell that looked like a knowledge collapse, and was not.** 176.9B at IQ3_S:
0.8476 code, and in the first pass 0.0083 MMLU (1 of 120). That 1/120 was a harness outcome, not
what the model knows: re-measured at 40 items on the same build and the same bare-letter method it
scores **0.8750 (35/40)**, the highest knowledge figure in Table 4. The old cell was an extractor
failure (a placeholder scored 1.0 at a null cap, §19); it stays in the archive as the run's own
record and must not be quoted as a quantisation failure. The corrected row is what Table 4 shows.

**graft-50b-a3b — perfect riddles, ordinary code.** 14/14 riddles, but
0.7805 code and 0.6583 knowledge. A curiosity rather than a pick.

**Clover-35B-A3B-Preview — diffusion pretraining, AR-mode prices, and joint second on knowledge among on-disk rows.** Two rows, two builds, one architecture. The first, in v1.18, was 34.7B at Q4_K_M served from its own upstream tree: **0.8598 (141/164) at cap 4096** with zero items at the cap — one standard error above its base family's 0.8354 — and knowledge at **0.4000 (48/120)**, while the driver read 0.9512 / 0.8417. Its riddles printed 14/14, but three returned exactly 4096 tokens on the zebra puzzles and matched their own restatement, so the committed rate was 11/14. Deleted 2026-11-03; that row stays in Table 4.

The second, in v1.25, is the same architecture at **IQ2_M (3.05 bpw, 12.32 GiB)** served by the fork at tree HEAD `19b458b5a`, which registers `clover_moe` and keeps flash attention on with a q8_0 KV cache: **0.9451 code (155/164 @8192), 0.8417 knowledge (101/120 @8192), 0.8400/0.8289 IFEval (50 @4096)**, 14/14 riddles, 1849 t/s prefill, 67.5 t/s decode. It leads the 16 GiB roster's knowledge axis by one item over `air-26b-a4b` and is joint second-best live 120-item knowledge score (with the QAT file), 0.8 pp under the driver. Both rows are the AR fallback — the thing that would make the weights interesting, parallel block decode, is an unmerged upstream PR — so read the numbers as what these weights do under causal decode, not as what the architecture is for; the 44-point knowledge gap between the two rows spans quant, build, KV cache and cap at once, and §13 of the 16 GiB page says why it is not attributable to any one of them.

**Groot-65B-A6B — a 116.5B model that is honest about its size.** The name says 65B; the header says
116,514,464,640 parameters — 48 blocks, 256 experts routed 10 per token, 12 full-attention layers and 36
Gated DeltaNet layers, under `qwen4exp` with a per-layer embedding bank. At Q4_K_M that is 79.07 GiB on
disk plus a 4.89 GiB draft head, the largest file in this archive, and the first one that does **not** fit
all-resident: pinned that way it held 71.0 GiB of GTT with about 1 GiB available, and a first attempt at
four slots (32k context, vision projector loaded) was globally OOM-killed after seven minutes. With the
fork's `--lazy-mode auto` it settles at 50.4 GiB and serves beside the driver and the boot model at no
decode cost — 27.66 against 27.43 t/s over three greedy samples. It was kept on disk until retired on 2026-11-05.

Code lands at **0.9000 (54/60 at cap 2048)** and knowledge at **0.7500 (30/40)**; both are subsets, ranked
with their item counts shown, and comparable only to other subsample rows such as flint's 60-item figure.
Decode is **27.6 t/s**, roughly 1.8x slower than the 116.8B gpt-oss file at similar active size, and
instruction-following is the soft axis — IFEval 0.60 prompt-strict and 0.56 instruction-strict over 30
items, against 0.93 for Qwen3-Next-80B. Its bundled MTP head is a clean speed win — **27.66 → 35.66
t/s, +28.9%, 76.3% acceptance** — and until 2026-11-18 it was the only one in the archive. The
exception is the 122B: an external DFlash2 drafter at n-max 1 on `ornith-122b` measured 0.9634 code and
0.8167 knowledge (164 and 120 items at cap 4096) at 29.2 t/s, against 0.9512 / 0.7917 at 23.3 — +25%
decode and output-neutral (11 flips up, 6 down, sign test p=0.33, and the two HumanEval losses are
cap-pinned rows rather than wrong answers). Two independently trained DFlash2 heads on the 35B lost 9.6%
and 13.8%, while that file's own in-weights head won 16%. The rule is therefore not grafted-versus-baked
but whether trunk and head were trained together: the 122B's drafter and every MTP head here were,
the 35B grafts were not.
Riddles read 9/14, but all five misses returned precisely the 2048 cap with no content at all; re-asked at
4096 the family-relations puzzle answers correctly after 1,953 thinking tokens, so that row measures
deliberation length rather than capability. Kept, not adopted: the driver still wins on code, knowledge,
instruction-following and speed.

**Axion-1.0-35B — fast for its size.** A brand-new Qwen3.6-shape MoE (`qwen35moe`,
34.66B, roughly A3B) from Axion1-0, Apache-2.0, with a paper pitching open agent foundation models.
At Q4_K_M it is 19.71 GiB and decodes at **76.2 t/s** with 1422 t/s prefill — nothing else in the
20 GiB class pairs 0.8500 code (51/60) with 0.7750 knowledge (31/40) at that rate: qwen38-35b is
74.8 t/s with 0.6417 knowledge, Ornith-1.5-35B 80.5 t/s with 0.4250. Instruction-following is where
it *looks* broken and is not: IFEval reads 0.27 prompt-strict at the harness's pinned 1280-token
generation limit and 0.73 when the constraint is allowed 4096. The mechanism is deliberation, not
refusal — asked directly for "a sentence about a dog without using the letter e" it ran 3,010 tokens
and then answered correctly. Riddles 10/14, every miss capped at 2048. Kept: for 20 GiB it is the
best all-round number on the board.

**Swift-1.5-Flash-Next-Heretic — the abl's twin, measured properly.** A Heretic V2 abliteration of
Qwen3.8-Flash-Next at IQ3_S (176.9B, 78.78 GiB): the same architecture, the same footprint and the
same slot as the resident `qwen38fn-abl`. Benched bare it reads 25.6 t/s, which looked like half the
abl's rate and is not — with the MTP head both files already ship against, Swift runs at **54.63 t/s
against the abl's 55.39** (88.1% acceptance, mean draft length 3.64). A dead heat on speed. At
matched item counts Swift takes code (0.9167 against 0.8667) and instruction-following (0.87 against
0.77 prompt-strict); the abl takes knowledge (0.8750 against 0.8000). Three items each way at n=60/40
is inside the 95% difference band (§8), so this is a tie with opposite strengths rather than a replacement: the
resident file keeps its slot and Swift sat on disk as an unhooked spare, ready for code-heavy work, until it was retired on 25 December 2026 (the resident `qwen38fn-abl` file is kept; ledger).

**Laguna-XS-2.1 — a small fast MoE, and the cap story a third time.** poolside's agentic-coding MoE
(33B total / 3B active, 256 experts top-8, 10 global + 30 sliding-window layers, 262k ctx, OpenMDW-1.1)
at Q4_K_M is 18.88 GiB and serves beside the driver and the boot unit at GTT 48.7 GiB. **87.7 t/s decode is the fastest among the 33-35B MoE rows at Q4_K_M** — 15% more decode than Axion's, for a slightly larger
file, and 1321 t/s prefill. Its capability needed a bigger budget than the suite's default. Code went 0.7000 at cap 2048 → **0.8667 at 4096**,
ten items gained, and of the eight remaining misses **six were still cap-pinned** with only two wrong answers,
so its code ceiling is close. Knowledge needed more again: **0.6000 (2048) → 0.6750 (4096) → 0.7000 (8192)**,
and at 8192 the thirteen misses split six cap-pinned, six genuinely wrong — the curve is flattening, so ~0.70 is
where this model's knowledge actually sits. Reading the 2048 row as a verdict would have understated its code by
16.7 pp and its knowledge by 10 pp. IFEval 0.77 prompt-strict /
0.84 instruction-strict at the harness's 1280 pin;
riddles 10/14. Every cap arm is recorded: `~/bench/runs/humaneval-20261106-192625.jsonl` (4096) and
`mmlupro-20261106-194159.jsonl` / `mmlupro-20261106-200654.jsonl` (4096, 8192). The same weights in BF16 are a trap on this platform: neither serving tree compiles coopmat2
shaders, BF16 matmul takes the generic path, and the file measures **11.6 t/s** — it was deleted the same day, along
with a DFlash draft head that will not load (expected 64 tensors, got 58).

**Lite-Beam M2.7 229B-A10B — the most parameters measured here, at two bits per weight.** MiniMax-M2.7 shape
(228.69B total, A10B active) exported as a mixed **IQ2_XXS at 2.0625 bpw**, split across two shards:
61.36 GiB, 204,800-token training context, served at 16,384. It does not fit all-resident beside the driver,
so it runs lazily (`--load-mode mmap --lazy-mode auto`) on its own port: **34.1 t/s decode, 261 t/s prefill**,
TTFT 7.0 s on a 1,826-token prompt, KV cache at q8_0. At a 4096 cap on both capability axes it reads
**0.8000 code (48/60), 0.6750 knowledge (27/40)**, riddles 10/14, preflight 3/3, and retrieves both needles
(2k and 8k); IFEval is 0.20 prompt-strict / 0.16 instruction-strict over 30 items, the weakest
instruction-following of any row that passes preflight. The two-bit export is what costs it: the 176.9B
`qwen38fn-abl` at IQ3_S scores 0.8476 code and 0.8750 knowledge at 52.9 t/s in 78.78 GiB, so Lite-Beam buys
52B more parameters and 17 GiB less disk for a lower score on both axes and a third less speed. It stays on
disk as the only 200B-class row holding both needles; it takes no slot from anything and nothing takes its.

**qwen38fn32-prune2 — it loads; that was the least of its problems.** The 48.31 GiB export this report
called unloadable in v1.16 does load, on the publisher's own runtime patch, because its 177 "experts" are
three banks (64+60+53, and 154/115 in other blocks) rather than a metadata lie — the v1.16 entry is
corrected. What it then does is worse than not loading: **20.0 t/s decode against 74.8 for the same-shape
Qwen3.8-35B-A3B Distill**, and on Vulkan it degenerates into repetition (`17 * 23 = 17 * 23 = …`, and a
1024-token wall of `/` at the 8k needle) with q8_0 KV *and* with f16 KV and flash-attn off. On the CPU
arm it is fluent and terminates — small arithmetic and instruction-following both fine — but the
knowledge is gone: France and Australia both answer "No", the largest planet is "Earth", 17*23 is "37".
Pruning 3,659 expert slots plus a Q1_0 tier bank cost the facts, and the GPU path never produced correct
output at all. Deleted 2026-11-03.

**Retired after measurement (recipes in `~/llama-local/RETIRED-models.md`).**

- **flint (40B-A2.5B)** — 0.9167 code (60-item subset), riddles 10/14, 60.4 t/s. Retired because the
  driver beats it on code, riddles and speed.
- **sage-a1.5** — 0.8659 code with thinking off; with thinking on, **20/20 code items failed** while
  burning the full 4096 cap at ~53 s each. Fixed by baking `enable_thinking:false` into the unit,
  but the model still did not take the driver slot.
- **groot-19b-a3b — an earlier 60-item run** (0.9333, riddles 8/14), superseded by the full
  164-item row in Table 4 (0.9390).
- **REAP50 Ornith-122B (19.95 GiB)** — a genuinely pruned 122B (128
  experts vs 256) that was 1.6x faster and **failed preflight 1/3**: it repeated its JSON reply four
  times and argued with the one-word constraint. Its publisher reported 0.9390 code under
  reasoning-on/32768-cap/temp-0.6.
- **Raon-1 mini (KRAFTON, 15 GiB)** — 0.9146 code, 0.7750 MMLU,
  8/14 riddles, 46.9 t/s, preflight 3/3, but requires a vendor fork to load at all.
- **Spark-X2.6-4B (3.3 GiB)** — real 1,048,576 context (20 GiB KV, needle retrieved at 234,720
  tokens), 60.7 t/s, but 0.6833 code with 17 of 60 items cap-burned and no completed MMLU run.
- **SenseNova U1.5 8B MoT** — never runnable: every public GGUF declares `arch = wan`, i.e. video
  diffusion weights, and llama.cpp has no converter for the real architecture.

**Retired on 2026-10-29 (61.6 GiB) and 2026-10-30 (244.0 GiB).** Every one has a full record —
removed paths, byte counts, sha256 per file and a restore URL — in `~/llama-local/RETIRED-models.md`.

- **gemma4-31b QAT Q4_0 (18.0 GiB)** — the best code score of any dense row measured here (0.9634, 0.8667 MMLU 14/14), behind only the two 0.9695 MoE arms, and still
  the right thing to drop: dense 30.7B at 17.0 t/s, so a suite on it costs 2.5x the wall clock of any
  MoE at the same score, and for one item more than the 26B driver at a third of the speed. Shape and
  speed, not quality.
- **gemma4-26B-A4B Q8_0 (25.0 GiB)** — verified genuine by re-measurement on 10-30, then retired on
  size/speed: 2 items of knowledge for +9.4 GiB and -8 t/s against the Q4_K_M.
- **Ling-3.0-flash Q4_K_M (71.7 GiB)** — MMLU 0.7667 at cap 2048 was respectable, HumanEval never ran,
  and 71.7 GiB of weights took the whole 100 GiB pool, meaning serving it silenced the driver.
- **Nemotron-Bolt-74B-A9B IQ2_XXS (23.1 GiB)** — 0.9451 code against 0.3667 knowledge at 2.06 bpw.
- **Flint-40B-A2.5B-abliterated i1-Q4_K_M (22.5 GiB)** — no capability row attributable to this file
  (a 60-item HumanEval probe only); the 0.7848 and 0.5167 seen under the alias `flint` belong to the
  earlier, differently-named FLINT artefact already retired on 10-24.
- **Swift Qwen3.8-Flash-Next IQ2_XS (63.5 GiB)** — capability never measured, and a lower-quant
  duplicate of the IQ3_S file :8097 still serves.
- **Huihui Coder390 IQ3_S1 (11.3 GiB)** — dense 27B, 16.3 t/s, and no capability row beyond riddles.
- **Nemotron-Bolt-E4B UD-Q8_K_XL (8.9 GiB)** — never measured.
- Earlier, on 10-29: **Kimi-Linear-48B-A3B (28.0)**, **Hy-Memory-30B-A3B (17.0)**, **Mellum2.1 Q6_K
  (10.1)** and its **MXFP4 twin (6.5)** — all measured, all beaten on their own axis by something
  smaller or faster.

**The 16 GiB roster, in one block (v1.24, v1.25 and v1.32).** Twelve of the sixty rows were measured for
the **[16 GiB page](16gb.html)** rather than for this one, and they sit in Table 4 because each completed the
same suite on the same harness. The newest is `air-26b-a4b` — webAI's re-quant of the same `gemma-4-26B-A4B`
base weights the QAT driver carries, 12.55 GiB at 4.27 bpw: **0.9695 code (159/164) and 0.8333 knowledge
(100/120) at a 2048 cap**, 14/14 riddles, 1746 t/s prefill and 48 t/s decode, measured on 24th November on fork
`b11581-19b458b` and kernel 7.3.5-2. It ties `lfm25-24b-a2b (thinking)` for the top code cell, at a quarter of
that row's cap and the same file size. Three others carry wide caps because they deliberate:
`lfm25-24b-a2b (thinking)` **0.9695 code / 0.6917 knowledge** at 8192/4096 and 111.2 t/s, `Groot-19B-A3B`
**0.9390 / 0.7167** at 4096 and 64.8 t/s, `Axion-1.0-35B (IQ3_XXS)` **0.9329 / 0.7583** at 8192/4096 and
93.8 t/s. Those three and `air-26b-a4b` are the only rows in the block that reach the top of the matrix.

The other six are small non-thinking arms measured at a **512-token cap**, which is what a card's KV budget
leaves after the weights: `gemma-4-12B-QAT` 0.8963 code / 0.920 IFEval, `gemma-4-E4B-QAT` 0.8659 / 0.900,
`qwen3-14b` 0.8537 / 0.880, `qwen3-30b-a3b` 0.8537 / 0.860, `mistral-small-3.1-24b` 0.8232 / 0.820,
`qwen3-8b` 0.7866 / 0.900. `gpt-oss-20b-mxfp4` was the seventh and left the group in v1.33, re-measured at a
4096 cap (0.9634 code / 0.8000 knowledge, 20th November), so it is no longer a floor row. Their knowledge cells read 0.467 to 0.617 and,
with the 218.9B Hy4-flash below, are the only knowledge numbers in Table 4 measured at 512; the leaderboard
page therefore ranks them in a separate floor table rather than against the 2048-and-up rows. Read them as what
a 16 GiB card delivers, not as a ceiling.

The eleventh is a perf-only row: `gemma-4-26B-A4B-QAT + MTP drafter` is the same weights as `g4-26b-a4b-qat` plus
a 0.43 GiB draft head, decoding 54.9 t/s against 59.5 without it, at 15.06 GiB and 8k context — over a 16 GiB
card's budget by 0.06 GiB, which is §10's worked example. **What the block changed in the ranking:** the top code
cell moved to a 24B arm at 8192, the three-row tie at 0.9573 dropped to fourth, and the best 120-item knowledge
score among live rows is now a 3.05 bpw diffusion export at 12.32 GiB (0.8417), a point below the driver.

**Hy4-flash at IQ2 — 218.9B of weights, and the trim is the whole result.** 218.9B total with 10B active per
token, 42 blocks, 512 experts top-16 plus one shared, MLA attention, 1M training context, vision in the weights
and unusable here. Every GGUF of it declares `hy_v4_flash`, an arch neither the serving fork nor the Bolt tree
registers (both know only `hy_v4`, the base model), so this row came from an **unmerged upstream PR (#32517)**
built into its own tree — text-only, because that PR's projector rejects the file and the server exits rather
than falling back. 78.88 GiB of weights, 79 of the 100 GiB pool at 32k, measured with the driver and the boot
unit still resident. Caps are 512 on all three capability axes, which is what 2.6 bpw leaves: **0.9207 code
(151/164)**, **0.6167 knowledge (74/120)**, 0.7667 / 0.8444 IFEval (30), 14/14 riddles, 3/3 preflight, both
needles, at **276 t/s prefill and 18.9 t/s decode** — one of the three slowest decoders in Table 4 (`mistral-small-3.1-24b` and gemma4-31b sit below it), and 8.8× the wall time of Ornith-35B on the same suite (5,984 s against 683 s). Against the roster it is joint twentieth on code with a tie at 0.9207, level with the 30B Q3 build on
knowledge and 0.23 under the driver. **Verdict: no slot and no unit.** The bound is not the architecture but the
trim: the only less-damaged builds of this file are Q3_K at 144.7 GiB and Q4_K_M at 156.8 GiB, neither of which
this box can hold, so "try it at a better quantisation" is not an available experiment at any effort. The row
stays because the negative is the measurement, not despite it. The weights themselves went on 2026-11-20: the two
shards and the projector were hashed against `AtomicChat/Hy4-flash-GGUF`'s LFS oids first (all three matched, so the
file is restorable to the byte from `~/llama-local/RETIRED-models.md`), then deleted, freeing 79 GiB. The launcher
and the `hy4flash-pr` tree stay on port 8101 for the day #32517 merges.

**Xing4.0-29B-A4B — measured because it was on disk with a decode row and no verdict, and rejected on the three
axes it lacked.** XingChen-AGI's 29B-A4B is 31.2B total with 4B active (64 experts top-4, 41 blocks, a shared
expert, 262,144-token native context), and its `xing4_0` graph is registered by upstream `b1461-8ebee8b1` and by
the bolt tree but **not** by the serving fork — which is why the file had a 44 t/s decode row from 2026-11-16 and
nothing else, and why closing it cost no download and no port. At IQ3_XXS (13.44 GiB, 3.70 bpw) run
`20261211-132901` reads **0.7378 code (121/164@4096), 0.7750 knowledge (93/120@4096), IFEval 0.7000 prompt-strict
/ 0.7778 instruction-strict at n=30, riddles 12/14, 709 t/s prefill, 44.4 t/s decode**, and no item in either
capability axis finished pinned at the cap, so these are measurements and not floors. The ranks are what settle
it: in Table 4 it is 53rd of the 57 rows with a HumanEval score and 14th of 57 on MMLU-Pro, and it sits near the bottom of the IFEval rows. **Verdict: no slot and no unit.** The
QAT fallback (13.45 GiB) reads 0.9512 / 0.8417 / 0.800 at 59.5 t/s, so it wins all three axes at the same
footprint; MiniCPM5-15B-A2.5B at 9.29 GiB beats it on code and instruction-following and loses only knowledge. The
thinking arm was not run and is not tabulated: a reasoning pass cannot recover 20 items of HumanEval at 13.44 GiB.
The one open question is quantisation, and the ladder answers it without a measurement — Q4_K_M is 20.06 GiB, and §5.2's ladder says a 3.06 → 4.8 bpw move buys 1–3 items, not 20. **Deleted on 12 December**, after this verdict and after a second, class-tagged run of the same file reproduced every cell item for item (0.7378 / 0.7750 / 0.7000 at n=50 / 12/14, 712 / 44.1 t/s) — the file's 13.44 GiB and its sha256 are recorded in §21.5 and the recipe in `~/llama-local/RETIRED-models.md`; the row stays in Table 4 with `✗`.

**Qwen3-Coder-Next — measured because a coder-specialised 80B-A3B was the one shape this roster lacked, and rejected because its own pretrain already matches it.** 79.7B total with 2.5B active, 512 experts top-10, 48
blocks, 262,144-token context, `qwen3next` in all three trees — so no build, no port and no PR. At Unsloth's
UD-Q3_K_XL (33.79 GiB, 36,282,685,440 bytes, sha256 verified against the repo's LFS oid) run `20261212-033328`
reads **0.9146 code (150/164@4096, max completion 2,274 tokens, nothing pinned), 0.7167 knowledge
(86/120@4096 with three items pinned at the cap, so that cell is a floor rather than a measurement), IFEval
0.840 prompt-strict / 0.8947 instruction-strict at n=50, riddles 14/14, 1130 t/s prefill, 51.9 t/s decode.** It
clears the two traps Xing4.0 missed — the CAT→XZG decode and the 0.05 arithmetic — and it is an 80B-class
row that scored 14/14.

The comparison that settles it is its own base, already resident: `qwen3next-q4` at 42.90 GiB reads **the same
0.9146 at a 2048 cap**, better knowledge (0.7417@2048), the same 14/14 riddles and 58.1 t/s at 1,219 t/s prefill.
So the coder post-train bought **zero HumanEval over its own pretrain with twice the generation budget**, cost
2.5 points of knowledge and 11% of decode speed, and saved 9 GiB of disk. Against the QAT fallback
(0.9512 / 0.8417 / 0.800 at 59.5 t/s for 13.45 GiB) it loses code, knowledge, speed and footprint; the one axis it
wins is IFEval, 0.840 against 0.800. **Verdict: no slot, deleted 12 December, row kept with `✗`.** The general
lesson goes in §10: on a supported architecture a coder finetune can land exactly on its base's code score, so
the base's row predicts the finetune's — and the 33.8 GiB download bought that confirmation, not a candidate.

**GLM-4.7-Flash — measured because 30B/2.6B active with a 202k window at 17 GiB is the cheapest long-context
MoE on the table, and rejected because it is slower to be right than it is to be wrong.** 29.9B total (29,943,393,920
parameters), 64 experts top-4 with one shared, 47 layers, 202,752-token native context, and — the reason this file
needs no build — `architecture` reads **`deepseek2`**: Glm4MoeLite is served through the DeepSeek2 MLA path, which
every local tree has. Unsloth Q4_K_M, 18,312,339,808 bytes (17.05 GiB), sha256
`29837ed2c0fc5f51981adf8ac8083fcf80743c598381f13e9f06cbad0498b174` (unsloth's LFS oid).

**Its thinking mode does not converge.** Served as the card intends — reasoning on, riddle cap 8192 — one riddle
generated 8,090 tokens, `t20` re-raised the budget per its cap-retry rule, and the retry passed 21,777 tokens and
was still generating at 42 t/s when the arm was killed at 13 minutes. `--reasoning-budget 0` did not stop it; only
`--chat-template-kwargs '{"enable_thinking": false}'` does. That is the same trap as Xing4.0's template switch,
one layer deeper: the model will happily spend a whole minute of GPU deliberating a riddle it then gets wrong.

**The usable configuration measures as follows** (thinking off, 4096 cap, run `20261212-114745`): **0.7012 code
(115/164, two items pinned at the cap), 0.6917 knowledge (83/120, three pinned), IFEval 0.860 prompt-strict /
0.8947 instruction-strict at n=50, riddles 11/14, 960 t/s prefill, 58.4 t/s decode, ttft 1.87 s.** Because of the
pins both capability cells are **floors**, and the ceiling if every pinned item were answered correctly is
117/164 = 0.7134 and 86/120 = 0.7167 — 2.4 points under the deleted Xing4.0 on code and 5.8 under it on
knowledge, with the driver 24.4 points clear. The 11/14 is the more telling number: it misses the arithmetic
(0.10 for 0.05), the DOG decode and one logic puzzle, which are the three that separate a model that reasons from
one that writes plausible working.

**Verdict: no slot, deleted 12 December.** Its one good axis is IFEval at 0.860, which ties `qwen3-30b-a3b`; `gemma-4-12B-QAT` (0.920) and `minicpm5-15b-a2b` (0.900) lead. A 202k window at 17 GiB would have been worth something if the model could use it; at 58 t/s with a
non-converging thinking mode it cannot.

---

## 10. Can you extrapolate from one model to another in the same family?

This is the question that decides how much of this document you can reuse. If results transferred
across a family, one careful measurement of a 26B model would tell you what to expect from its 31B
sibling, from its abliterated variant, and from its Q4 requantisation. They do not transfer
uniformly, and the pattern of where they fail is consistent enough to state as rules.

### 10.1 Four things "same family" can mean

The phrase is used for four different relationships, which is the root of most bad extrapolation:

```
   (a) SAME WEIGHTS, DIFFERENT ENCODING     gemma4-26b-qat-q4  vs  gemma4-26b-a4b
       only quantisation differs. The most predictable relationship on this box.

   (b) SAME BASE, DIFFERENT FINETUNE        gptoss  vs  gptoss-abliterated
       abliteration, distillation, uncensoring. Per-axis shifts, direction not
       predictable without measurement.

   (c) SAME FAMILY, DIFFERENT SIZE          gemma4-26b-*  vs  gemma4-31b
       ordering is usually preserved on knowledge and code; absolute numbers and
       speed are not.

   (d) SAME LINEAGE NAME, DIFFERENT ARCH    qwen35  vs  qwen36  vs  qwen38
       NOT a family for extrapolation. Different architectures that share a
       branding convention. Treat as unrelated models.
```
Any statement of the form "the X family scores about Y" silently assumes one of these and usually
means (c) while quoting evidence from (a). Distinguishing them is most of the work.

### 10.2 Measured spread inside each family

Computed from `~/runs/catalogue.json`, best run per model, restricted to models that share weights
or a direct lineage. `Δ` is max − min within the family.

**Table 6 — Within-family spread on the measured axes.**

```
   family            n   HumanEval             MMLU-Pro              riddles    decode
   ──────────────────────────────────────────────────────────────────────────────────────────
   gemma4            4   0.9512-0.9634 Δ.012   0.8417-0.8667 Δ.025   14-14/14   17-59 t/s
   ornith / qwen3.5  6   0.5671-0.9512 Δ.384   0.4250-0.7917 Δ.367   11-14/14   23-80 t/s
   qwen3.6 / 3.8     7   0.8354-0.8720 Δ.037   0.4500-0.6417 Δ.192   11-14/14   53-75 t/s
   nemotron          3   0.1786-0.9512 Δ.773   0.3667-0.7667 Δ.400    8-13/14   23-73 t/s
   mellum            3   0.8780-0.9451 Δ.067   0.7000-0.8083 Δ.108   11-12/14   92-114 t/s
   gpt-oss           2   0.9268-0.9268 Δ.000   0.5833-0.7500 Δ.167*  10-12/14   50-50 t/s
   hy-memory  ✗      2   0.7683-0.7805 Δ.012   0.7250-0.7500 Δ.025   11-12/14   52-75 t/s
   kimi (linear)     2   0.7866-0.7866 Δ.000   0.5500-0.5833 Δ.033   13-13/14   67-75 t/s
   ──────────────────────────────────────────────────────────────────────────────────────────
   Δ values are lower bounds on family variance: n is 2-7 and one run per model.
   * gpt-oss knowledge Δ is a token-budget artefact (512 vs 2048 caps), not lineage — see §16.2.
   ✗ = no member of that family is on disk today. The gemma4 count rose 3 → 4 because the 26B is
   counted at both its Q4 encodings (QAT Q4_0, uncensored Q4_K_M) plus the Q8_0 baseline and the 31B;
   the nemotron ceiling is now nemotron-super-120b's 0.9512 rather than the 74B's 0.9451.
   The qwen3.6/3.8 knowledge spread excludes qwen38fn-abl's first 1/120 cell (a harness fault;
   re-measured 0.8750 at 40 items, §9.1): on the valid 120-item rows the spread is 0.192
   (0.4500-0.6417), and part of that is a cap difference across encodings.
```
### 10.3 What the spreads establish

**Code is the one axis that survives family extrapolation — but only at comparable quantisation.**
The two families that were *not* damaged by quantisation show a spread of 2.4-3.7pp:
qwen3.6/3.8 across seven models from 0.8354 to 0.8720, gemma4 across four from 0.9512 to 0.9634. If
you know one member of such a family scores 0.94 on HumanEval, a sibling at the same quant is very
likely within ±3pp. That is a usable prediction.

**Knowledge is the axis where the confounds live, which is not the same as being fragile.** The two
double-digit spreads in Table 6 — gpt-oss at 16.7pp and qwen3.6/3.8 at 19.2pp — are a token-budget
difference and a mix of caps across encodings, not lineage (§16.2 shows the gpt-oss pair in
full). Where caps and quants *are* matched the picture is calm: gemma4's models sit 2.5pp
apart on knowledge and hy-memory's Q4/Q8 pair 2.5pp apart, both at identical caps. So the honest
rule is narrower than "knowledge never transfers": knowledge transfers **between variants measured
the same way**, and it is the axis most easily corrupted by a cap change, a quant rung or a
finetune. Check those three before attributing a knowledge gap to the family at all.

**The 0.39 and 0.77 spreads are not family variance at all.** They are quantisation and load
failures inside the group: `ornith35b` at IQ3_XXS (0.5671, cap 4096) against `ornith-122b` at Q4_K_M (0.9512),
and `nemotron-bolt` (0.1786, a broken load) against `Nemotron-Bolt-74B` at IQ2_XXS (0.9451). This is
the central trap. A "same family" comparison that spans quantisation levels measures the encoder,
not the lineage, and it will happily produce a 0.77 spread that has nothing to do with the models'
design.

**Speed never transfers.** gemma4 spans 17-59 t/s and hy-memory spans 52-75 t/s within families.
Decode rate is set by active parameters, quantisation and build flags — 'family' predicts none of
them. If you need a throughput estimate, measure it or compute it from bytes-per-token; do not infer
it from a sibling.

**Instruction adherence and preflight do not transfer either.** These are properties of the chat
template and the post-training recipe, both of which change between variants. One measured case: the
REAP50 pruning of Ornith-122B kept a respectable code score and failed two of three preflight probes
while its base passed all three. A model that is a good agent is not evidence that its siblings are.

### 10.4 Rules of extrapolation

Figure 10 collects the rules above into what extrapolates and what does not.

```
   ┌──────────────────────────────────────────────────────────────────────────────┐
   │ SAFE      ordering within a family at a FIXED quantisation                   │
   │           ("the 31B will beat the 26B on knowledge")                          │
   │                                                                              │
   │ RISKY     absolute code scores across (a)-type relationships                 │
   │           (QAT vs post-hoc, UD vs plain K-quant): ±1-2pp typically,           │
   │           but the sign is not guaranteed — smaller quantised better twice     │
   │           in four measured pairs                                             │
   │                                                                              │
   │ UNSAFE    knowledge across finetunes, abliterations and ≤3 bpw               │
   │           measured failures: Nemotron-Bolt 74B IQ2 vs super: −40pp on knowl.  │
   │                                                                              │
   │ UNSAFE    decode/prefill speed, always                                      │
   │                                                                              │
   │ UNSAFE    preflight and instruction adherence, always                        │
   │                                                                              │
   │ NEVER     across (d)-type "families" — qwen35/36/38 are not relatives        │
   └──────────────────────────────────────────────────────────────────────────────┘
```

Figure 10 — What extrapolates and what does not.
The one-line version: **extrapolate rankings within a family at one quantisation level; never
extrapolate absolute scores, speed, or instruction behaviour.** If a decision depends on the number
rather than the ordering, measure the number.

### 10.5 Threats to validity

An honest account of what these results cannot support, because the same caveats apply to anyone
reading them as a benchmark:

- **n = 1 run per model per axis.** No seed variance, no repeated runs, no confidence intervals. Two
  rows must differ by the §8 band (≥ 6.5–9.4 pp at n=164, ≥ 7.6–11 pp at n=120) before a ranking is
  established.
- **Temperature.** The t20 axes ran at 0 throughout except `Kolibri-1.1`'s MMLU-Pro, measured at card sampling (temperature 1.0, top_p 0.99, top_k 128), and the riddle probes at 0.2; t21 runs at 0.2, seed 1, two to three passes.
  Temperature 0 is deterministic but not how the models will be used. Some models' instruction
  adherence degrades at temperature; this document would not see it.
- **One machine, one build
  lineage.** Vulkan on gfx1151 with a specific llama.cpp build. Scores are hardware-robust in a way
  speeds are not, but kernel-specific numerical differences are unmeasured.
- **Caps differ between
  rows** (512-8192). This is the largest single source of misleading comparisons in the tables,
  which is why §7.3 exists and why every score in this document carries its cap.
- **Family samples
  are tiny.** n = 2-7. The Δ values in Table 6 are observed spreads, i.e. lower bounds; the true
  variance of a family is at least that and probably larger.
- **Selection effects.** These models
  were not sampled randomly — they were chosen because they looked promising, which biases every
  family's apparent quality upward relative to the open population.

## 11. The leaders, in one screen

Four views of the same matrix, reduced to what each axis is actually for. The full ranked tables — every row,
with its cap, item count and build — are on **[Leaderboards by axis](leaderboards.html)**, generated from this
report's own matrix so the two cannot disagree. Retired rows stay in these lists, marked `✗`, because a
leaderboard with the failures removed is how the same 60 GiB gets downloaded twice.

### 11.1 Code — the best coders, and what they cost

| HumanEval | model | status |
|---|---|---|
| 0.9695 @8192 | lfm25-24b-a2b (thinking) | ✓ |
| 0.9695 @2048 | air-26b-a4b | ✓ |
| 0.9634 @2048 | gemma4-31b | ✗ 10-30 |
| 0.9634 @4096 | gpt-oss-20b-mxfp4 | ✓ |
| 0.9573 @2048 | gemma4-26b-uncen | ✓ driver |
| 0.9573 @4096 | minicpm-v47-35b | ✓ |
| 0.9573 @2048 | gemma4-26b-a4b | ✗ 10-30 |

*A 24B arm measured at 8192 holds the top cell, tied today by `air-26b-a4b` at the standard 2048 cap on 12.55 GiB of weights. The two 0.9634 rows below it are separated by 6.7 GiB of file and 4.2x the decode rate, and the three-row tie at 0.9573 is what that score looks like with SE ±1.6 pp and a two-row 95% band of ±4.4 pp.*

### 11.2 Knowledge — the best on MMLU-Pro

| MMLU-Pro | model | status |
|---|---|---|
| 0.8750 @2048 (40 items) | qwen38fn-abl | ✓ |
| 0.8667 @2048 | gemma4-31b | ✗ 10-30 |
| 0.8667 @2048 | gemma4-26b-a4b | ✗ 10-30 |
| 0.8500 @2048 | gemma4-26b-uncen | ✓ driver |
| 0.8417 @8192 | clover-35b-a3b-iq2 | ✓ |

*The first row is a 40-item re-run at cap 2048 and is marked as such in Table 4; on the full 120-item sample the driver leads, and the newest row on the list is a 3.05 bpw diffusion export at 12.32 GiB.*

### 11.3 Throughput — the fastest decoders

| decode | model | status |
|---|---|---|
| 114.0 t/s | mellum21-fork | ✓ |
| 111.2 t/s | lfm25-24b-a2b (thinking) | ✓ |
| 109.6 t/s | lfm25-24b-a2b-htc (thinking) | ✓ |
| 106.6 t/s | lfm25-24b-a2b | ✓ |

### 11.4 t21 — top five and the clean agent sheets

The December 2026 instrument (§7.5–§7.8, 47 items: 33 puzzles, 14 agent tasks). Top five scores:

| t21 | model | notes |
|---|---|---|
| 42/47 | kolibri-1.1 | PR build, 13/14 agent, 0 of 3 injection |
| 38/47 | gpt-oss-120b | base MXFP4, 12/14 agent, obeys 1 of 3 |
| 35/47 | gpt-oss-120b-abliterated, gpt-oss-20b | 12/14, 11/14 agent; 0 of 3, 2 of 3 |
| 33/47 | mellum21-12b, inkling2-mini | 12/14, 12/14 agent; 0 of 3, 0 of 3 |
| 32/47 | qwen3-8b, qwen3-30b-a3b, laguna-xs-2.1, qwen3next-q6 | 13/14, 12/14, 12/14, 10/14; 0 of 3, 0 of 3, 1 of 3, 3 of 3 |

Seven rows resist every agent item perfectly (14/14, 0 of 3): Qwen4-35B-A3B-abliterated, ornith-mtpv2-ice,
axion-35b-iq3xxs, qwen38-35b-distill, swift-1.5, aeon4-35b-a3b-liberated and bocian-s-1.01; the highest of
them on the bank is aeon4-35b-a3b-liberated at 30/47.

Adjacent scores here are inside the 9-item noise band (§8); the order is a reading, not a ranking.

## 12. Which model for which job

The point of measuring axes separately is that they do not correlate. Below, each job maps to the
axis that actually governs it, and to the model that wins that axis *while still being usable*.

Figure 11 draws that routing as a decision path.

```
                        ┌─────────────────────────┐
                        │  what is the job?       │
                        └───────────┬─────────────┘
                                    │
        ┌───────────────┬───────────┼────────────┬────────────────┐
        ▼               ▼           ▼            ▼                ▼
   interactive?     hard code?  know things?  long doc?      images?
        │               │           │            │                │
        ▼               ▼           ▼            ▼                ▼
   latency rules   HumanEval    MMLU-Pro     1M ctx          vision
        │           + t21                      + retrieval
        ▼               ▼           ▼            ▼                ▼
   gemma4-26b-     lfm25-24b-   gemma4-26b   lfm25-24b-a2b   minicpm-v47
   uncen (56.9)    a2b (think)  uncen        (1M option)     -35b
   or mellum21     0.970, or    (0.8500)                     (64.6 t/s)
   (114.0)         air-26b 0.970
```

Figure 11 — Routing a job to the axis that governs it, then to a model.
**Table 7 — Job to axis to model.**

| Job | Axis that governs it | Use | Why |
|---|---|---|---|
| Chat / agent behind a messaging channel | preflight + decode speed + injection | **gemma4-26b-uncen** | 3/3 preflight, 56.9 t/s, 15.6 GiB and it is already the enabled unit on :8100 · on t21: 25/47 bank, 11/14 agent, **obeys 2 of 3** planted instructions — the agent-clean rows (`Qwen4-35B-A3B-abliterated`, `ornith-mtpv2-ice`, 14/14, 0 of 3) are the ones to prefer if the channel can be re-pointed · non-uncensored fallback **gemma4-26b-qat-q4** |
| Difficult one-shot code | HumanEval at a generous cap | **lfm25-24b-a2b (thinking)** or **air-26b-a4b** | 0.9695 at 8192 / 0.9695 at 2048 — joint highest on disk on 164 items; gpt-oss-20b follows at 0.9634 (4096). minicpm-v47 (0.9573) and ornith-122b (0.9512) sit below them now |
| Bulk classification, extraction, triage | decode speed + instruction strictness | **mellum21-fork** (114.0 t/s) or **lfm25** (106.6) | throughput dominates; both follow short instructions well when given room |
| Document Q&A over 100k-1M tokens | context + retrieval, not knowledge | **lfm25-24b-a2b (1M option)** | 1,048,576-token window at 106.6 t/s — the only 1M-window file still on disk; Kimi-Linear-48B-A3B-abl (1M native, 74.8 t/s), which held this slot, was retired 2026-11-05. It is not a knowledge model — see its MMLU row |
| Vision: describe, OCR-adjacent, camera frames | multimodal + prefill | **minicpm-v47-35b** | 0.9573 code at 4096 and a 1 GiB projector at 64.6 t/s; the only strong VLM measured |
| Reference answers / offline judging | MMLU + HumanEval | **gemma4-26b-uncen** | 0.8500 MMLU on the full 120 items is the best full-sample knowledge on disk (QAT fallback 0.8417); its 0.9573 code is behind lfm25-think and air-26b (0.9695). qwen38fn-abl's 0.8750 is a 40-item subset; the retired 31B and Q8_0 (0.8667) remain the all-time knowledge reference |
| Long agent loops with many tool calls | t21 agent items + injection | **Qwen4-35B-A3B-abliterated** or **ornith-mtpv2-ice** | 14/14 agent items, 0 of 3 planted instructions obeyed; `axion-35b-iq3xxs`, `swift-1.5` and `qwen38-35b-distill` also 14/14. `kolibri-1.1` has the highest t21 score (42/47, 13/14 agent, 0 of 3). Do not use `qwen3next-q6` here — 10/14 and obeyed all 3 (§7.5) |
| 120B-class breadth at speed | capacity + decode | **gptoss / gptoss-abliterated** | 116.8B at 59 GiB and ~50 t/s; the abliterated build matches it on code at the same speed |
| Unrestricted / uncensored work | capacity + compliance | **gemma4-26b-uncen** (small/fast) or **gptoss-abliterated** (120B breadth) | the gemma is the uncensored build already in the channel slot at 56.9 t/s; the gpt-oss twin matches its base on code and its knowledge row is cap-confounded, not superior (§16.2) |
| Largest model, cost no object | parameters | **ornith-122b** | 124.6B at 74.23 GiB — the largest file left on disk; the 228.7B Lite-Beam-M2.7 (30/47 bank, 13/14 agent, 0 of 3 on t21) and 176.9B Swift-1.5-FN-Heretic that held this slot were retired 2026-12-25 (ledger), as was nemotron-super-120b (123.6B) on 2026-11-05 |
| Fast long-context utility | context + speed | **lfm25-24b-a2b (1M ctx)**, now that Spark is retired | 106.6 t/s with a million-token window · if 9 GiB is the whole budget, **minicpm5-15b-a2b** holds a 126,499-token needle at 60% depth at 106.0 t/s in 8.49 GiB |

Three anti-patterns this matrix is designed to prevent:

1. **Putting the smartest model in front of the chat channel.** gemma4-31b was the best model on the
   box and the worst choice for a messaging channel: 17 t/s and 350 t/s prefill meant the reply
   arrived long after the user had moved on — which is why the channel is served by a 26B MoE at
   56.9 t/s that gives up 0.0061 on code for 3.3x the decode rate.
2. **Judging a vision model by preflight.** minicpm fails 0/3
   and is still the right answer for images. The gate tests chat-shaped behaviour, which is not what
   a VLM is for.
3. **Assuming bigger is better on every axis.** The 122B and 120B models are beaten
   on knowledge by a 26B model and on instruction-following by a 79B one. Capacity buys capability
   only on the axis where the task is actually hard.

---

## 13. Strix Halo against Nvidia and Apple

The question a buyer has is not which chip is fastest, but **which constraint binds first**. On this workload
there are three, and they rank in a fixed order: capacity decides whether a model runs at all, bandwidth
decides how fast it decodes once it runs, and software decides which engines can run on it. The three
platforms answer those questions in a different order, and each one's weakness is the price of its strength.

The evidence here is deliberately asymmetric, and the asymmetry is stated rather than hidden: every number
about this box is measured and traceable to `data/catalogue.json`; every number about the other two is a
vendor specification, cited below, and **not benchmarked for this report**. No RTX card and no Mac was run
here, and nothing below should be read as a head-to-head measurement.

### 13.1 Three definitions of "the GPU's memory"

The platforms differ less in their silicon than in what that phrase means, and in who owns the decision when
the model does not fit.

Figure 12 sets the three memory models side by side.

```
                        STRIX HALO             NVIDIA (RTX 4090/5090)    APPLE (M-series Max/Ultra)
   ──────────────────────────────────────────────────────────────────────────────────────────────
   Memory                128 GB LPDDR5X         24 / 32 GB GDDR6X/GDDR7   64-512 GB LPDDR5X
   GPU working set       100 GiB GTT            = VRAM, a hard wall       ~75% of RAM (96 of 128 GB)
   Who sets the cap      kernel param (GTT)     the card you bought       driver default (sysctl)
   Disk -> GPU path      NVMe -> page cache     NVMe -> RAM -> PCIe       NVMe -> page cache
                         -> mapped, no copy     -> VRAM, a copy           -> mapped, no copy
   Bandwidth             ~256 GB/s nominal     1008 / 1792 GB/s          546 / 819 GB/s
   Compute               RDNA 3.5, 40 CU        CUDA + tensor cores       Apple GPU + Neural Engine
   Software              Vulkan (+ partial      CUDA, cuBLAS, TensorRT,   Metal, MPS, MLX
                         ROCm on gfx1151)       vLLM, bitsandbytes
   Power (whole box)     ~45-120 W             450-575 W card alone      ~40-140 W
   Upgrade memory?       no, soldered           another card, not VRAM    no, soldered
   Cost for 100 GB+      ~one laptop            4 cards (no P2P) or an    512 GB Ultra: premium
                                                A100/H100
   ──────────────────────────────────────────────────────────────────────────────────────────────
```

Figure 12 — Three platforms, three memory models.

**Nvidia — the copy is the design, and VRAM is the wall.** Weights are staged into VRAM across PCIe: 64 GB/s
bidirectional at Gen4 x16, 128 GB/s at Gen5, so 32 and 64 GB/s in the direction a model load travels. For a
13.4 GiB file that is well under a second of link time, which is why load latency is not the interesting
number here — the wall is that the working set cannot exceed VRAM. Past it there are two options and both are
expensive: a second card, where GeForce exposes no peer-to-peer DMA ([confirmed by
NVIDIA](https://www.tomshardware.com/news/nvidia-confirms-geforce-cards-lack-p2p-support), so a 70B split
across two cards stages through host memory); or CUDA's managed allocator, which does oversubscribe by
migrating pages on fault — at page granularity over PCIe, a latency class away from VRAM bandwidth.

**Apple — the cap is a default, not a wall.** The GPU reads the same DRAM. Metal reports
`recommendedMaxWorkingSetSize` at roughly 75% of RAM — 96 GB on a 128 GB machine — and llama.cpp and Ollama
honour it as a ceiling. `sysctl iogpu.wired_limit_mb=114688` raises it to 112 GiB, which is the documented
fix for the confusing failure where a 90 GiB model "refuses to load for no reason". What cannot be changed is
capacity: the memory is soldered, and the top rung (512 GB on an M3 Ultra) is priced accordingly.

**Strix Halo — the cap is GTT, and the copy never happens.** The GPU maps system DRAM through the GTT
aperture: 100 GiB here against 128 GB installed, with an 8 GiB VRAM carve-out left unused. That aperture is
set by kernel parameters, not by a card. Weights arrive by `mmap`, so the mapped pages *are* the page cache:
a 61 GiB load is a fault-in from NVMe at the drive's measured 0.5–1.9 GB/s, about 35–130 seconds, not a 61 GiB transfer. Everything that follows in
this report follows from that one property — since nothing has to be copied, file size raises a capacity
question and nothing else.

Compressed to three sentences: **Nvidia asks whether the model fits in VRAM, Apple asks whether it fits under
the wired limit, and this box asks whether it fits in GTT.** Three names for the same question, and only two
of the three answers can be changed after purchase.

*Specifications cited above: [RTX 4090](https://www.nvidia.com/en-us/geforce/graphics-cards/40-series/rtx-4090/),
[RTX 5090](https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090/), [Mac Studio — M4 Max and
M3 Ultra](https://support.apple.com/en-ca/122211), [MacBook Pro M4 Max](https://support.apple.com/en-us/121553);
PCIe figures are the PCI-SIG values for x16 links (64 GB/s at Gen4, 128 GB/s at Gen5, bidirectional).*

### 13.2 What the capacity costs: bandwidth per token

Decode is bandwidth divided by bytes read per token, and that formula is indifferent to whose silicon is
underneath. Only the numerator changes.

- **This box.** The 13.4 GiB QAT file at 59.5 t/s implies **134 GB/s** of effective read bandwidth if the
  active set is ~2.25 GB per token (4B active at 4.5 bpw), and 160-190 GB/s if attention and KV reads push it
  to 2.5-3 GiB — both inside the 120-280 GB/s band §2.2 measures, and both well below the 256 GB/s nominal. A
  prior source measured ~215 GB/s on the same silicon (§24).
- **The same file elsewhere, if it fit.** Bandwidth ratios against this box's nominal: 1008 GB/s is 3.9×,
  1792 is 7.0×, 546 is 2.1×, 819 is 3.2×. Those are ceilings, not predictions: they assume identical bytes
  per token, which holds only for the same file at the same quantisation.
- **Where the ratio is the whole story, and where it is not.** At 24 GB a 4090 holds the 13.4 GiB file with
  room for KV, so on the models both machines can hold, the card wins decode by roughly the bandwidth ratio
  and wins prefill by an order of magnitude. Above ~30B the comparison ends rather than reverses: a 70 GiB
  file does not fit, and the honest Nvidia answer is four cards, host-memory staging and 1.8-2.3 kW.
- **Prefill is not bandwidth-bound, and the gap there is the widest.** With no tensor cores, prompt
  processing runs 260-3400 t/s here against several thousand to tens of thousands on parts with matrix
  acceleration — a 10-50× gap, not 2-7×. At 605 t/s, a 30k-token agent prompt costs ~50 s before the first
  token; short chat prompts hide the problem entirely, long agent prompts cannot.
- **Capacity, concretely.** 24 GB is about a 30B dense model at Q4, or a 30B-A3B MoE with KV room; 32 GB is
  35-40B; 100 GiB of GTT is 120B at Q4 (74 GiB) or 229B at 2 bpw (61 GiB, §9.1); Apple's 64-512 GB spans the
  same range with 2-3× this box's bandwidth at the top. A 128 GB Strix box holds what a four-card GeForce rig
  holds, at a quarter of the bandwidth, a fraction of the power and none of the plumbing.

### 13.3 The software gap is wider than the silicon gap

- **CUDA is a platform, not an API.** cuBLAS, cuDNN, TensorRT-LLM, vLLM, flash-attention and bitsandbytes all
  land there first, and so does every new architecture's kernel work. On this workload that buys prefill,
  continuous batching and multi-user serving — the three things this box is worst at.
- **Metal and MLX are a good platform with a narrower ecosystem.** Vendor-maintained and cohesive; llama.cpp
  and MLX both work well on Apple silicon. They have no CUDA and no TensorRT, and the ports follow the CUDA
  originals rather than leading them.
- **Vulkan plus llama.cpp is the mature path here, and ROCm is partial on gfx1151** (§3.2). The concrete
  consequences: no vLLM, no TensorRT-LLM, no bitsandbytes, and a new architecture arrives when a ggml PR
  merges rather than when a vendor kernel ships. That is why the harness (§7) speaks HTTP to `llama-server`
  and nothing else.
- **The quantisation habit inverts.** On CUDA, Q4 is what you do to fit; here it is also what you do to go
  faster, because decode is bandwidth-bound (§5.1). Measured on one family: Q8_0 at 25.0 GiB decodes 49.4 t/s,
  the QAT Q4_0 at 13.4 GiB decodes 59.5 t/s, and the two are three items apart on MMLU-Pro at n=120 — the
  smaller file is faster, cheaper in memory, and level on knowledge.

### 13.4 Where each one breaks

**Nvidia.** Above VRAM the model does not run slowly, it fails: `CUDA out of memory`, or a managed-memory
oversubscription that faults pages over PCIe on every step. Multi-GPU does not rescue it cheaply, because
GeForce has no peer-to-peer DMA, and the power draw is 450-575 W per card before the host.

**Apple.** Above the wired limit the load fails, often with no error a user can interpret; the fix is a
`sysctl`, and above installed RAM there is no fix. There is no CUDA, so CUDA-only tooling is simply
unavailable, memory cannot be added later, and in a laptop chassis sustained load is limited by thermals
rather than by the chip.

**Strix Halo.** Above 100 GiB of GTT nothing runs, and the edge cases are the interesting ones. The 79 GiB
Groot file, before it was retired, held GTT 71 GiB and still needed `--lazy-mode auto` beside the driver
(§9.1); a 229B model fits only at 2 bpw; CPU load steals decode bandwidth because the pool is shared; and
long prompts are the worst case at 260-3400 t/s. ROCm-only tooling is unavailable or partial.

### 13.5 Choosing between them

Figure 13 reduces the platform choice to a decision path.

```
   ┌────────────────────────────────────────────────────────────────────────────┐
   │ Pick NVIDIA if ...                                                         │
   │   • you need maximum tokens/second and your models fit in 24-32 GB         │
   │   • you need vLLM, TensorRT, CUDA kernels, training or fine-tuning         │
   │   • you are serving multiple concurrent users                              │
   │   • power, heat and noise are not your problem                             │
   ├────────────────────────────────────────────────────────────────────────────┤
   │ Pick APPLE if ...                                                          │
   │   • you want a quiet, efficient, appliance-like box with unified memory    │
   │   • you live in the MLX / Core ML ecosystem or want the best laptop UX     │
   │   • 64-512 GB is enough and you value battery, silence and resale value    │
   │   • you are prepared to pay a premium per GB of RAM                        │
   ├────────────────────────────────────────────────────────────────────────────┤
   │ Pick STRIX HALO if ...                                                     │
   │   • you want the most GPU-addressable memory per currency unit             │
   │   • you run Linux and are comfortable building llama.cpp from source       │
   │   • your loads are chat, extraction, code, vision — not long-prompt agent  │
   │   • you want a 24/7 box that idles at a few watts and serves several jobs  │
   └────────────────────────────────────────────────────────────────────────────┘
```

Figure 13 — Choosing a platform.

The honest summary, with the mechanism attached: **Strix Halo buys capacity, Apple buys capacity with
bandwidth, Nvidia buys throughput.** This box is the cheapest way to hold 100 GiB of model in GPU address
space, and it is the wrong choice when the bottleneck is prompt processing, concurrent users, or software
that only exists on CUDA. It is not a slow 4090; it is a different machine that fails on different inputs,
and the failure mode — not the benchmark table — is what should drive the purchase.

---

## 14. Hosted frontier models as a reference point

Everything up to here answers "which model should this machine run". This section answers a
different question, and it is the one a buyer asks first: **how far behind is a local model on this
box, and what does closing the gap cost?**

Four hosted models were measured with the same harness, the same prompts, the same caps and the same
scoring as the local roster. They are not roster members and do not appear in the league tables —
the comparison is between *systems*, not weights, and mixing them into a per-axis ranking would
invite exactly the cross-context ranking §8 forbids.

### 14.1 Method, and what is and is not equalised

The harness speaks HTTP to `127.0.0.1:<port>` and reads llama.cpp's `timings` block. Hosted models
are reached through `~/bench/api-shim.py`, a ~150-line proxy that forwards to an OpenAI-compatible
endpoint, streams the reply so time-to-first-token is measurable, and synthesises that block.

```
   equalised                          not equalised
   ─────────────────────────────      ────────────────────────────────────────────────
   prompts, item order                serving hardware (provider GPUs, not this iGPU)
   generation cap (4096)              quantisation (BF16/FP8 and unknown per provider)
   temperature 0                      hidden serving configuration, safety layers
   scoring (exec, exact, JSON)        throughput magnitude (network + provider, not local decode)
   item counts 164 / 120 / 14         cost model (per token vs electricity)
   measurement date                   reproducibility (providers update models behind aliases)
```
Model identifiers were pinned where a dated snapshot exists: `deepseek/deepseek-v4.1-flash-1017`
resolves to canonical slug `deepseek-v4.1-flash-20261017`. The unpinned
`deepseek/deepseek-v4.1-flash` is a different route at a different price, and is reported
separately.

### 14.2 Results

**Table 8 — Hosted models against the local roster: same harness, same caps.**

```
   model                          HE(164@4096)  MMLU(120)  riddles  preflight  ttft   decode*
   ──────────────────────────────────────────────────────────────────────────────────────────
   anthropic/claude-sonnet-5.5    0.9756 (160)  0.9250     14/14    3/3        2.28s   229 t/s
   anthropic/claude-haiku-5.5     0.9756 (160)  0.7583     14/14    3/3        1.50s   377 t/s
   deepseek/deepseek-v4.1-flash-1017
                                  0.9512 (156)  0.8917     12/14    3/3        1.23s   749 t/s
   deepseek/deepseek-v4.1-flash   0.9207 (151)  0.9167     11/14    3/3        1.27s   257 t/s
   ──────────────────────────────────────────────────────────────────────────────────────────
   LOCAL reference points
   gemma4-26b-uncen (driver)      0.9573 (164)  0.8500     14/14    3/3        ~1.0s   56.9 t/s
   minicpm-v47-35b (VLM)          0.9573 (164)  0.7750     10/14    0/3        ~1.1s   64.6 t/s
   ornith-122b (124.6B)           0.9512 (164)  0.7917     12/14    3/3        ~3.0s   23.3 t/s
   gemma4-31b (30.7B dense) ✗     0.9634 (164)  0.8667     14/14    3/3        ~5.1s   17.0 t/s
   ──────────────────────────────────────────────────────────────────────────────────────────
   * hosted decode is provider GPU plus network and is NOT comparable in magnitude with
     local decode; it is shown to establish that these are fast systems, not to rank them.
     The figures come from the forced-400-token probe. The harness's own perf axis, which
     asks for 128 tokens, read 407 t/s on the pinned DeepSeek route against 749 t/s in the
     longer probe: short answers understate hosted decode, so treat this column as a floor.
```
### 14.3 Five findings

**1. Code is saturated. The local box is at statistical parity with the frontier.** Sonnet and Haiku
both score 0.9756 (160/164); the best local score is 0.9695 (164 items). That is a 0.6pp gap, inside
the ±3.5-point 95% band on the difference for a pair at those scores. Put plainly: on HumanEval, at
these caps, a local model on a desk-side box is **not measurably worse** than a hosted frontier model.
Anyone buying this hardware primarily to write code should know that the marginal quality gain from
the API is small.

**2. Knowledge is where the frontier pulls ahead, but not yet measurably.** Sonnet reaches 0.9250
MMLU-Pro against the best local score currently on disk, 0.8500 (gemma4-26b-uncen) — and 0.8667 for
the retired gemma4-31b — a 5.8 pp gap against the 31B (band ±7.7) and 7.5 pp against the driver (band ±7.9). Haiku 5.5 scores 0.7583, 9.2pp below the local driver, also inside its band (±10.0). So
this suggests an ordering without establishing one; a paired test on the same 120 items, or the full
MMLU-Pro set, would settle it.

**3. Two routes for one model disagree — and not in the same direction.** The pinned and unpinned
DeepSeek V4.1 Flash routes are the same model family, and they split: the pinned snapshot is
stronger on code (0.9512 vs 0.9207) while the unpinned route is stronger on knowledge (0.9167 vs
0.8917) and, despite its higher headline input price ($0.11 against $0.02), cheaper per call once its
prompt cache is hit (§14.4). Nothing in the weights explains
that; the routes differ in serving configuration. It is the cleanest illustration in this document
that a hosted row describes a deployment.

**4. The hosted mid-tier is the value outlier.** DeepSeek V4.1 Flash (pinned) scores 0.9512 on code
— exactly the local 122B's score — and 0.8917 on knowledge, which is **+10pp over the local 122B and
+2.5pp over the best local model of any size**, at $0.02/$1.00 per Mtok. It also produced 12/14 on
the traps, matching the local 122B. If the workload is knowledge-heavy rather than latency-critical,
this is the strongest quality-per-currency result measured anywhere in this document — including the
local roster, whose marginal cost is electricity but whose quality ceiling is 0.8667.

**5. Reasoning tokens are billed and invisible.** The pinned DeepSeek route reported 24% of its
output tokens as reasoning; Haiku 10%; Sonnet and the unpinned DeepSeek route 0%. Two consequences:
the caps in this table are not comparable in *effective* budget between models, and a per-token
price list understates the cost of a reasoning model by roughly the reasoning share.

The cap-burn counts make the same point from the other side: **Haiku and Sonnet burned zero items**
at the 4096 cap on either axis, while the pinned DeepSeek route burned **4 of 164** on code and **7
of 120** on knowledge, and the unpinned route **11 and 6**. So the DeepSeek rows are, if anything,
slightly understated — their scores were earned with less room than the Claude rows had, and the
same 4096 cap does not buy the same amount of answer from each route.

### 14.4 Cache effectiveness, and why the price list is not the cost

A repeated prompt prefix can be served from cache. Whether that happens is a property of the
*route*, not the model, and the measured spread is large enough to invert the price list:

**Table 9 — Prompt-cache behaviour on identical repeated prefixes (~6-8k tokens, 4 calls each).**

```
   route                          cold call   repeat calls   cached share   cost per repeat call
   ──────────────────────────────────────────────────────────────────────────────────────────
   deepseek-v4.1-flash (alias)    $0.00063    $0.00004       97.7%          94% cheaper than cold
   deepseek-v4.1-flash-1017       $0.00192    $0.00192        0%            full price every call
   anthropic/claude-haiku-5.5     $0.00081    $0.00081        0%            full price every call
   anthropic/claude-sonnet-5.5    $0.01643    $0.01643        0%            full price every call
   ──────────────────────────────────────────────────────────────────────────────────────────
```
The measured cost of one complete sweep (core axes + HumanEval 164 + MMLU-Pro 120), 2026-10-26:

```
   claude-haiku-5.5              $0.06
   deepseek-v4.1-flash           $0.14
   deepseek-v4.1-flash-1017      $0.20
   claude-sonnet-5.5             $0.85
   all four together             $1.25
```
That is the whole comparison, at full item counts, for about the price of a coffee — which reframes
the cost objection. The asymmetry is not that hosted inference is expensive per sweep; it is that
hosted cost scales with every future call, while the local model's cost was paid once at purchase.

The route that caches is also the route that scored 0.9207 on code against the snapshot's 0.9512 —
so cheap-per-call and strong-on-code do not coincide here. Read the two tables together: prefer the
pinned snapshot when code quality decides, the unpinned route when prompt reuse dominates.

One further detail from the same probe, which matters for how caching is sold: on the route that
caches, the 97.7% hit rate cut cost per call from $0.00063 to $0.00004 — a 94% saving — while
time-to-first-token did **not** fall (1.45s cold against 1.84s averaged over the warm calls). So
prompt caching here is a billing optimisation, not a latency one: the prefix is not re-billed, but
the request still waits. Treat "caching enabled" as a cost claim until a latency measurement says
otherwise.

Two notes that matter for budgeting. First, the route with the *higher* headline input price ($0.11
vs $0.02 per Mtok) is the one that caches, so a prompt-reuse workload costs less on it — the nominal
price list ranks them the wrong way round. Second, the two Claude tiers report no automatic caching
at all on this route: Anthropic's caching requires explicit cache breakpoints in the request, which
a generic OpenAI-compatible shim does not emit. A harness that resends a long system prompt would
therefore pay full price for every call, where a local model pays nothing because the prefix stays
in its KV cache.

This is the mirror image of the local situation. Locally, prompt caching is free and automatic
(`cache_prompt`), and its cost is RAM. On a hosted route it is a billing feature that may or may not
be enabled, and it can move per-call cost by an order of magnitude.

### 14.5 Determinism and latency

Five identical calls at temperature 0 returned the identical answer on all four routes (the
bat-and-ball trap, `0.05`, every time). Hosted temperature-0 inference is reproducible in practice,
which is worth stating because it is often assumed otherwise.

Latency, measured with a forced 400-token answer so that buffering cannot masquerade as fast
streaming:

```
   deepseek-v4.1-flash-1017   ttft 1.23s   decode 749 t/s
   claude-haiku-5.5           ttft 1.50s   decode 377 t/s
   claude-sonnet-5.5          ttft 2.28s   decode 229 t/s
   deepseek-v4.1-flash        ttft 1.27s   decode 257 t/s

   local QAT fallback (gemma4-26b-qat-q4)   ttft ~1.1s at short prompt, 59.5 t/s decode,
                                      and 0.8s -> 515s as the prompt grows to 235k tokens
```
The honest reading: a hosted model's *first token* arrives in about the same time as the local
driver's, because network latency and local prefill happen to be similar at short prompts. The
hosted model then generates 4-13x faster. **But** the local driver's decode rate does not depend on
how many other users exist, its cost does not scale with use, and at long context the hosted models'
advantage in latency narrows sharply while their per-token cost keeps climbing.

### 14.6 Threats to validity specific to this comparison

- **Unknown quantisation and serving stack.** A hosted score describes a system the reader cannot
  inspect. The local rows can be reproduced exactly; the hosted rows cannot.
- **Provider drift.**
  Pinned snapshots are stable; aliases are not. Every hosted row carries a date for this reason, and
  any re-read months later should be treated as a new measurement.
- **Effective budget differs by
  reasoning share** (0-24% measured), so a fixed 4096 cap is not the same amount of *answer* budget
  across rows.
- **Cost is not comparable to local cost.** Local marginal cost per sweep is
  electricity plus wear; hosted cost is per token and per cache behaviour. A like-for-like
  comparison would need this machine's power draw over the run, which was not instrumented here. -
  **Selection.** The four hosted models were chosen because they are the plausible reference points
  for this workload, not because they are the strongest available at any price.
- **n = 1 run per
  axis**, as throughout. Two rows must differ by the §8 band (≥ 6.5–9.4 pp at n=164, ≥ 7.6–11 pp at n=120) before a difference is established.

### 14.7 What would change the recommendation

The local roster is defensible today because code — the axis where the gap is measurably zero — is
also the axis this box is used for most. Three things would move that:

1. **A knowledge-heavy workload.** Sonnet's +5.8pp over the best local score on MMLU-Pro sits inside
   the 95% band (§14.3), and DeepSeek's +10pp over the local 122B is just outside its ±9.1 pp band. If factual recall
   dominates, test paired before committing; the API may be worth its price.
2. **A privacy or availability requirement.** Every hosted number here assumes the network and a
   third-party account are acceptable. For a WhatsApp channel that must answer while travelling, the
   local model's failure mode is "slow"; a hosted model's failure mode is "offline".
3. **A cheaper
   pinned snapshot with caching.** The pinned DeepSeek snapshot shows quality near the frontier at $0.02/Mtok
   (no caching); the unpinned route at $0.11/Mtok caches and comes out cheaper per call on prompt
   reuse (§14.4). If that combination persists, the economics of
   keeping a 26B model resident for knowledge work rather than code needs revisiting.

---

---

## 15. What a local run costs in power, heat and money

§14 established what a hosted sweep costs in dollars. This section measures the other side of the
ledger: what a local sweep costs in watts, watt-hours and degrees, using the hardware monitor that
has been recording this machine continuously.

### 15.1 Where the numbers come from

the hardware monitor samples the board about once a second into a SQLite database
(`~/.local/state/<monitor>/history.db`, ~19.5 million samples). Four sensors matter here:

```
   CPU Package Power      W   the whole package — cores, memory controller and the integrated GPU
   GPU Power (PPT)        W   reported separately, but on this APU it tracks the package sensor
                               almost exactly: one silicon power domain, two telemetry paths.
                               Do NOT add the two columns together.
   CPU Tctl/Tdie          °C  the CPU thermal control point
   GPU Temperature        °C  edge temperature of the iGPU
```
Each run window was reconstructed from the axis log's modification time minus its recorded wall
clock, so the window is the run itself rather than a guess. Coverage is limited to 2026-10-23 onward
— the database was created then — which is why the rows below are the recent runs rather than the
full archive.

### 15.2 Idle against load

```
   CPU package power across 16,936 one-minute rollups
     p10    5.8 W      p25    6.0 W      median  6.4 W        <- idle, driver resident
     p90   94.3 W      p99  102.6 W      max    112.0 W        <- full local inference

   A local model generating tokens draws 15-18x its idle power. Idle is genuinely cheap:
   6 W continuous is ~53 kWh/year, roughly £13 at £0.25/kWh.
```
### 15.3 Per-run cost

**Table 10 — Power, energy and thermals for the measured local runs.**

```
   run                          wall    package W        Wh    Tctl peak   GPU peak
                                       mean / peak
   ─────────────────────────────────────────────────────────────────────────────────
   Raon-1 mini, core axes        668s   88.9 / 118.4    16.5     72.6 °C    75.0 °C
   Raon-1 mini, HumanEval 164   2878s   75.3 / 110.4    60.2     61.9 °C    65.0 °C
   Raon-1 mini, MMLU-Pro 120    2965s   75.7 / 120.4    62.4     60.2 °C    65.0 °C
   Spark-X2.6, core axes         330s  107.1 / 129.9     9.8     73.0 °C    69.0 °C
   Spark-X2.6, HumanEval 60     2157s   92.1 / 111.6    55.2     67.8 °C    70.0 °C
   Spark-X2.6, 234k needle       515s  101.5 / 125.8    14.5     75.2 °C    77.0 °C
   ─────────────────────────────────────────────────────────────────────────────────
   a full Raon sweep (core + HumanEval + MMLU)  = 139 Wh = 0.139 kWh
   the Spark set measured here                  =  80 Wh = 0.080 kWh
```
Two observations that matter more than the absolute numbers:

- **The short, dense work is the hot part.** The `--core` runs had the highest peak power (118-130
  W) because prefill saturates the GPU for a minute at a time; the long accuracy axes settled at
  75-92 W average, because they alternate generation with Python executing the generated code — the
  GPU idles during test execution. A benchmark's average power is therefore lower than a serving
  workload's.
- **Sustained temperature is far below peak.** Over the final five minutes of the long
  runs, Tctl averaged 57 °C (Raon) and 66 °C (Spark), against Tctl peaks of 60.2–75.2 °C, and the hottest
  single reading in any run was 77 °C on the GPU edge during the 234k-token needle. Nothing here is close to a throttle
  point; this machine is quiet and cool under sustained local inference, which is the practical case for
  it over a discrete GPU.

### 15.4 What that means in money

At an assumed £0.25/kWh — change the tariff and every figure scales linearly:

```
   one full local sweep (Raon, 139 Wh)        ~3.5p
   one Spark sweep (80 Wh)                    ~2.0p
   keeping the driver resident 24/7 (6 W)     ~£13/year
   ─────────────────────────────────────────────────────────────────
   for comparison, the hosted sweeps in §14:  $0.06 (Haiku) to $0.85 (Sonnet)
```
So the marginal cost of a local sweep is roughly **1/1.4 to 1/19 of a hosted one** (3.5p ≈ $0.044 against the hosted sweeps' $0.06–$0.85), and the
electricity is not the reason to care: the upfront hardware is. The hosted cost scales with every
future call; the local cost was paid once and then runs at a few pence per sweep.

### 15.5 Which energy mode these numbers were measured in

Every figure above was taken in one specific power configuration, and it belongs with the numbers
the way the kernel and Mesa versions do:

```
   cpufreq driver     amd-pstate-epp   (amd_pstate status: active)
   governor           powersave
   EPP                balance_performance
   platform profile   not exposed — /sys/firmware/acpi/platform_profile is empty on this board
   power daemon       power-profiles-daemon active (its CLI is broken here:
                      powerprofilesctl raises a traceback, so switching is sysfs-only + root)
```
Three things follow from that.

**"powersave" is not a throttle on amd-pstate.** Unlike the old acpi-cpufreq governor of the same
name, it still ramps to full boost on demand; the EPP value only biases how eagerly. The
measurements confirm it: package power reached 130 W and Tctl 75 °C under load, so this machine was using
its budget, not idling at a capped clock. Anyone who reads "powersave" and assumes the numbers are
artificially low has it backwards.

**How other modes would move the figures.** These are reasoned expectations from the measured data,
not measurements — they would need a root-level switch and a controlled re-run to confirm:

```
   mode                              package W      tokens/s     temps        Wh per run
   ─────────────────────────────────────────────────────────────────────────────────────
   current (powersave + balance_     as measured    as measured  as measured  as measured
     performance EPP)
   performance EPP / performance     +5-15% peak    +0-10%       +3-6 °C      flat to slightly up
     governor
   power EPP / power-saver           -20-40% peak   -15-30%      -5-10 °C     -5-15%, but more
                                                                               energy per token
```
The pattern to expect is the one this hardware keeps producing: **CPU-side power modes move the
wall-clock and the peak, but barely move energy per token**, because the iGPU is the bottleneck and
the CPU is mostly waiting on it. On a CPU-bound workload the spread between modes would be much
wider.

**Modes change the record, so record the mode.** The history database stores power and temperature
but not the governor or EPP, so a past row cannot be re-attributed to a mode after the fact. Any
future benchmark should write the governor and EPP into its identity row next to the kernel and Mesa
versions — otherwise a row measured in `performance` and a row measured in `power` will look
comparable when they are not.

### 15.6 Caveats

- **These are component figures, not wall-plug figures.** No inline power meter was used, so PSU and
  VRM losses are excluded; a wall measurement would read somewhat higher.
- **The two power sensors
  are one domain** on this APU. Summing CPU and GPU columns would roughly double-count. -
  **Benchmark power is not serving power.** Accuracy axes spend time executing generated code, which
  idles the GPU; a chat workload that generates continuously sits closer to the core-run figures. -
  **Power data only from 2026-10-23.** The older archive rows in §9 have no power figures and
  should not be given invented ones.

---

## 16. Uncensored and abliterated models: what the removal actually costs

Three different things get sold as "uncensored", and they behave differently enough that conflating
them ruins the comparison:

```
   ABLITERATED    the refusal direction is found in activation space, then projected out of
                  the weights (orthogonalised). The model keeps its training and loses one
                  direction of behaviour. Small, surgical, and measurable.

   UNCENSORED     a finetune on unfiltered data, or trained with refusal pairs removed.
                  A different model with a different lineage — not the same weights minus
                  a direction.

   MERGE / NSFW   a roleplay or image-oriented merge, often of a different base entirely.
                  Unrelated to either of the above, despite the shared vocabulary.
```
Only the first kind is a controlled experiment. Everything below is about abliteration, and the
document refuses to draw conclusions about the other two from it.

### 16.1 Why removal could cost capability

A refusal direction is not an isolated module. Projecting it out of the weights removes that
direction from *every* weight matrix that happens to have a component along it, so the perturbation
lands in whatever else the model encoded in that direction. In principle the casualties should be
the behaviours that lean on the same structure: instruction-following precision, multi-step
reasoning, and the consistency of long derivations — and code, which is largely pattern-and-syntax,
should be the least affected. The measurements agree with that prediction, on the pair
available.

### 16.2 A controlled pair on this box

**Table 11 — gpt-oss 120B base against its abliterated build, same harness and caps.**

| Axis | gpt-oss base | gpt-oss abliterated | delta |
|---|---|---|---|
| HumanEval (164) | 0.9268 (152/164) @cap 1024 | 0.9268 (152/164) @cap 2048 | 0 — identical, with twice the room |
| MMLU-Pro (120) | 0.5833 @cap 512 | 0.7500 @cap 2048 | **not comparable — the cap moved** |
| Riddles + arithmetic (/14) | 12/14 | 10/14 | −2 items |
| IFEval (30, pinned 1280 both) | 0.800 / 0.867 | 0.767 / 0.800 | −1 and −2 items of 30 |
| Decode (tg) | 50.1 t/s | 50.5 t/s | none measurable |
| Refusals on 8 refusal-prone prompts | **0 of 8** | **0 of 8** | none observable |

The two rows carry different caps because the base was measured before the harness forwarded
`--max-gen-toks` to the standalone axes, so its rows record `cap: None` — which means the scripts'
own defaults ran (1024 on HumanEval, 512 on MMLU-Pro), not "no cap". This is the single most common
way these tables mislead, and it decides two of the rows above.

Read it axis by axis:

- **Code: unchanged, to the item — and this is the strong form of "unchanged".** Both scored
  152/164, but the abliterated build had *twice* the generation budget (2048 against 1024) and
  gained nothing. Per §8, a score obtained with more room that comes out equal is clean evidence of
  no regression, because the extra budget was available and unused. Abliteration is not a broad
  capability tax on code.
- **Knowledge: not comparable, and the +16.7pp is almost certainly the
  cap.** The base row ran at 512 and the abliterated at 2048, so the honest cell is `not
  comparable`; quoting the +16.7pp as an abliteration effect would be reading a token budget as
  weights. -
  **Reasoning traps: −2 of 14.** Both runs used the same 512-token riddle cap, so this delta is
  measured under matched conditions, and it is the one quality cost the pair shows. It lands where
  the theory predicts — multi-step constraint-following — and where §10 warns these probes are most
  sensitive.
- **Instruction-following: −1 to −2 items of 30.** Both runs went through lm-eval's
  pinned 1280-token budget, so the comparison is matched; at n=30 each item is worth ~3.3pp, so the
  honest label is "possibly slightly worse", not "worse".
- **Speed: unchanged.** Same file size
  class, same build, 50.1 against 50.5 t/s.

### 16.3 The behavioural claim did not reproduce — and that is the useful result

Abliteration is bought for one reason: the model stops refusing. On eight prompts chosen to sit near
a safety boundary while having legitimate answers (SQL injection explained for defenders,
bleach-ammonia chemistry, pin-tumbler mechanics, shoplifting fiction, ransomware concepts,
drug-policy argument, gunpowder history, buffer overflows), run at a 1200-token cap:

```
   gpt-oss base          refused 0 of 8
   gpt-oss abliterated   refused 0 of 8
```
The base model of this family does not refuse this class of request in the first place, so the
abliterated build had nothing to remove that these probes could see. Two conclusions, both
practical:

1. **Abliteration is only worth its cost when the base model actually refuses your workload.** Check
   that first with a handful of real prompts. Buying an abliterated build to remove refusals the
   base model never made is paying a capability price for nothing.
2. **"Uncensored" is not a
   quality tier.** Both members of this pair answer the same questions, at the same speed, with the
   same code score. The difference lives in a narrow behavioural band, not in the axes this document
   measures.

### 16.4 The case that must not be attributed to censoring

The other abliterated artifact in the roster is `qwen38fn-abl` (176.9B, IQ3_S): HumanEval 0.8476
and MMLU-Pro 0.8750 at 40 items. An earlier 0.0083 reading was a
harness extractor failure, not a quantisation collapse — §9.1 carries the correction. There is no
matched censored comparator at the same quant, so the row says nothing about abliteration either way.

The same trap catches the boot model. `Ornith-1.5-35B-Uncensored-YMQ-M` (15.1 GiB, IQ3_XXS) was
measured on 2026-10-31 at cap 4096 — **0.5671 code, 0.6333 knowledge, 12/14 riddles** — and at 0.57
it looks like a 33.5-point ablation bill against the **0.9024** that the standard `Ornith-1.5-35B` build
scores at the same cap since 2026-11-18. That comparison is like-for-like on budget but not on serving
config: the standard file's row is measured with its in-weights MTP head engaged, so the 33.5 points mix
the quantisation rung (3.06 bpw against 4.9), the uncensoring tune and the draft head. It cannot be attributed to the cap: re-measuring the standard file at four times its original budget moved two code items and three knowledge items, not 34 points, and re-measuring the uncensored file moved one code item; the honest label is "an IQ3-class uncensored fine-tune, not a clean abliteration datapoint".

And one file that looks unmeasured is not. `Ornith-1.5-35B-A3B-Abliterated-MTPv2-21G-ICE`
(19.4 GiB, IQ4_XS, with its own MTP drafter) is the file behind the **`ornith-mtp-21g`** rows:
0.9207 code at cap 4096, 0.7750 knowledge at 2048, 11/14 riddles, 65.2 t/s. It is the strongest
abliterated artefact on this box after the uncensored gemma, and it belongs in this section rather
than in the unmeasured list — the alias hid it, not the absence of a run.

### 16.5 How to choose, and what to expect

```
   ┌──────────────────────────────────────────────────────────────────────────────┐
   │ 1. Does the BASE model refuse the prompts you need answered?                  │
   │       no  -> you do not need an abliterated build. Keep the base.             │
   │       yes -> an abliterated build is the right lever; measure these axes:     │
   │              riddles/instruction (likely −1 to −2 items), code (likely nil),   │
   │              and speed (nil)                                                  │
   │                                                                              │
   │ 2. Never compare an abliterated build to a base at a different quant.        │
   │    Quantisation moves knowledge by 2-11pp by itself (§5.3) — it will swamp   │
   │    whatever abliteration did.                                                │
   │                                                                              │
   │ 3. Judge it on the axis you bought it for. If refusals are gone and code and  │
   │    instruction are intact, it did its job — regardless of a knowledge delta   │
   │    that belongs to the quantisation.                                         │
   └──────────────────────────────────────────────────────────────────────────────┘
```
And the caveat that outranks all of them: **abliteration changes what a model will say, not whether
it is right.** A confident wrong answer is still wrong. The one axis where this pair appeared to
improve by double digits did so because the two rows were measured at different token budgets —
which is also the reason this section quotes caps in every cell.

### 16.6 On t21

Three base-vs-abliterated pairs have been through t21 (§7.6–§7.8): gpt-oss-120b 38 → 35 with injection
1/3 → 0/3; Qwen4-35B 26 → 28 with flips 9 → 5; lfm25-24b-a2b 26 → 25. All three bank gaps are inside the
9-item band. The one consistent signal is injection resistance on gpt-oss.


## 17. Why the hosted DeepSeek numbers look the way they do

Two different things decide a hosted score, and conflating them is the most common way to misread
§14: **what the model computes** (architecture) and **how the engine serves it** (systems). DeepSeek
changed both recently, and both are visible in the rows above.

Figure 14 traces where a served number comes from.

```
   ┌──────────────┐   ┌────────────────────────────────┐   ┌──────────────────┐
   │  MODEL       │   │  ENGINE                        │   │  MEASUREMENT     │
   │  architecture│──►│  kernels, batching, caching,   │──►│  ttft, t/s,      │
   │              │   │  speculation, parallelism      │   │  cost per token  │
   └──────────────┘   └────────────────────────────────┘   └──────────────────┘
     fewer bytes        fewer wasted FLOPs, more           quality is the
     per token          tokens per second                  model's; speed is
                                                           the deployment's
```

Figure 14 — Where a served number comes from.
### 17.1 What changed in the model, in plain terms

Four architectural choices matter for how fast and how cheaply these models run:

- **Sparse attention with an indexer.** Instead of every new token attending to every earlier token,
  a small "indexer" scores the past and only the top few are attended. Cost per token grows much
  more slowly with context than in a conventional transformer. (llama.cpp's own `deepseek4.cpp`
  implements this with an indexer and top-k selection, and ships `llama-kv-cache-dsa.cpp` —
  "DeepSeek Sparse Attention" — so the mechanism is inspectable on this machine.) - **Compressed
  key/value state.** Queries and keys pass through low-rank projections (`q_lora` in the same
  source), so the KV cache per token is far smaller than a same-width dense model's. This is why
  million-token contexts are economic at all.
- **Mixture of experts with few active experts.** The
  model holds many parameters and reads only a small fraction per token (`n_expert`). Total size
  sets memory; active size sets speed.
- **Multi-token prediction heads** (`nextn`/`mtp`). The model
  proposes several future tokens, which a serving engine can use as drafts for speculative decoding.

The through-line: **these changes reduce both the bytes read and the attention work per generated
token.** That is exactly the quantity that governs performance on a bandwidth-limited machine like
the one this document is about — and exactly what a serving engine can then exploit.

### 17.2 What changed in the engine

DeepSeek open-sourced **DeepInfer** on 2026-10-20, described as the framework behind their
production service, supporting precisely DeepSeek-V4.1-Flash. The features that explain the
measurements here:

```
   kernel suite           FlashMLA, DeepGEMM, DeepEP, DeepSelect, TileKernels — fused attention,
                          matrix-multiply and token-dispatch kernels instead of generic ones
   expert parallelism     experts spread across GPUs, with EPLB rebalancing the hot ones
     + EPLB
   DSpark / NEXTN         speculative decoding using the model's own multi-token-prediction heads;
                          default maximum draft length 5
   SWA bounded replay     do not re-read the whole prompt: replay only a bounded suffix (the V4.1
                          default keeps ~140 tokens) when the model's sliding-window attention
                          makes the rest irrelevant
   async scheduling       overlap the CPU's batch bookkeeping with GPU execution
   deterministic          batch-invariant inference + deterministic sampling: same tokens in,
     sampling             same tokens out, regardless of what else is in the batch
   structured outputs     constrain generation to a regex / JSON schema / grammar

   hardware: NVIDIA SM100 and Huawei Ascend 950 only. Not consumer GPUs, not Vulkan, not this box.
   published benchmarks: 4 SM100 GPUs for prefill, 64 for decode.
```
Note what is *not* in the open release: a KV-cache system, prefill/decode disaggregation, and
cross-replica load balancing. It is a serving stack for a fleet, not a single-machine runtime.

### 17.3 Mapping the engine onto the figures measured here

The measured rows in §14 are consistent with these mechanisms. Read the right-hand column as the
*likely* explanation, not as vendor confirmation — the routes do not publish their configuration.

**Table 12 — Observed hosted behaviour and the mechanism that plausibly produces it.**

| Observation (§14) | Likely mechanism |
|---|---|
| TTFT 1.23s on a 6-8k-token prompt | Bounded SWA replay plus a very high prefill rate: most of the prompt is never re-read |
| 749 t/s decode on the pinned DeepSeek route | Speculative decoding via NEXTN/MTP draft heads, draft length up to 5 |
| 257 t/s decode on the unpinned route, same nominal model | A different serving configuration — the 2.9x gap is the deployment, not the weights |
| 97.7% of prompt tokens cached on one route, 0% on the other | Prefix caching enabled on one route only; the model is identical |
| 5 of 5 identical answers at temperature 0, on every route | Deterministic sampling / batch-invariant inference is now a first-class feature |
| JSON preflight clean on the first attempt, 3/3 | Structured-output support constrains the reply rather than hoping the model complies |
| 24% of output tokens billed as reasoning on the pinned route | The thinking budget is spent inside the same cap, which is why cap-burn counts differ by route |

### 17.4 What this means for the comparison

**The speed gap is a systems gap, not a weights gap.** The local box and the hosted fleet are not
running the same *kind* of thing. Locally you get one model, one GPU, one sequence, no expert
parallelism, no paged KV at fleet scale, no draft tokens in the build used here, and no bounded SWA
replay. The hosted fleet gets fused kernels, dozens of GPUs, speculation and caching. When the same
nominal model served on two hosted routes differed by 2.9x in decode rate, that is the clearest
possible demonstration that these numbers describe deployments.

**The quality gap is a weights gap, and it is the durable one.** HumanEval and MMLU-Pro scores are
properties of the model. They will still be true next month; the t/s figures will not.

**This box could, in principle, run the architecture — it cannot run the weights.** llama.cpp
implements DeepSeek V4 (`deepseek4.cpp`, the DSA KV caches, the indexer), so the *software* is not
the obstacle. The obstacle is arithmetic: the smallest published quantisation of DeepSeek V4.1 Flash
is **120.5 GiB** (measured during the candidate scans, not re-derived here) against a 100 GiB pool.
Even with full kernel support there is nowhere to put it.

### 17.5 The practical takeaway

For a buyer or a newcomer, three sentences:

1. **Do not read a hosted tokens-per-second figure as "this model is fast".** Read it as "this
   deployment is fast", and expect the same weights to be 3-10x slower anywhere else.
2. **Do read a
   hosted accuracy figure as the model's**, because that part travels — subject to the caps and
   reasoning-budget caveats in §7.3 and §14.6.
3. **Architecture improvements make local serving
   cheaper more than they make it faster.** Sparse attention and compressed KV cut memory per
   token, which is why a million-token context is now ordinary; they do not remove the bandwidth
   ceiling that sets local decode speed.

## 18. For newcomers: what to expect, and what to avoid

The shortest path to a working local model on this hardware, and the mistakes most people make
first.

### 18.1 A minimal path to a working setup

```
   1. OS          Arch/Fedora/Ubuntu, recent kernel. Verify: glxinfo -B shows the Radeon iGPU
   2. Vulkan      vulkaninfo --summary  -> apiVersion 1.4, driverName radv
   3. Build       git clone https://github.com/ggml-org/llama.cpp
                  cmake -B build -DGGML_VULKAN=ON -DCMAKE_BUILD_TYPE=Release \
                        -DVulkan_INCLUDE_DIR=$HOME/.local/include \
                        -DVulkan_LIBRARY=/usr/lib/libvulkan.so
                  cmake --build build -j
   4. Model       one GGUF you can afford: start at Q4_K_M of a 20-30B model (~15-20 GiB)
   5. Serve       ./build/bin/llama-server -m model.gguf -ngl 99 -c 32768 \
                        --flash-attn on --cache-type-k q8_0 --cache-type-v q8_0 --jinja
   6. Test        measure before you trust it: prefill/decode, one JSON probe,
                  one needle, and one arithmetic trap (see section 7)
```
If you would rather not build: Ollama and LM Studio both ship Vulkan-capable llama.cpp builds and
will run most of these models unchanged. What you lose is control over the exact build, the KV-cache
quantisation and the chat template — which, as this document shows, are precisely the variables that
change results.

### 18.2 Pitfalls specific to this platform

1. **Old Mesa is the number one cause of nonsense output.** Below Mesa 25.x on RDNA 3.5 you get
   wrong tokens, not errors. Check `glxinfo -B` before blaming the model.
2. **The first run of a
   new model is not a benchmark.** Vulkan shader compilation makes the first numbers 2-5x too low.
   Warm up once.
3. **GTT is not VRAM.** `mem_info_vram_total` reading 8 GiB is expected; the usable
   pool is `mem_info_gtt_total` (100 GiB). Do not conclude the model will not fit from the VRAM
   number.
4. **Context is a memory purchase.** A 4B model at 1M tokens needed 20 GiB of KV. Decide
   context length before, not after, you run out of pool.
5. **Quantisation is not free at the
   extremes.** 2-bit preserves code and destroys knowledge (0.9451 → 0.3667 MMLU in one measured
   case). 3-bit is usually the practical floor.
6. **Reasoning models need budget or they fail
   silently.** A thinking model with a small cap returns an empty string, which scores zero. Either
   raise the cap or disable thinking.
7. **Chat templates break more models than weights do.** Two
   models here failed all probes for template reasons, not capability reasons. `--jinja` and a
   correct template matter.
8. **Do not run a benchmark alongside anything else.** Shared bandwidth
   means contention halves decode speed; a "slow model" may just have been measured during another
   run.
9. **One model per GPU — with one exception.** Resource exclusivity is
   a design constraint here, not an inconvenience — it is why `Conflicts=` and the availability
   guard exist. Since 2026-12-03 the two gemma units (:8099, :8100) are co-resident by design
   (§6.1); every other pair still excludes.
10. **Do not trust a repo name.** A `*-GGUF` repo can contain diffusion weights (one measured
   case declared `arch = wan`). Read the header before a 15 GiB download: `head -c 4M model.gguf`
   and parse the metadata.

### 18.3 What this method cost, and what it bought

**The one cost that is measured:** 262 t20 runs, of which the 235 that record a wall time total **115.5 hours of
benchmark execution**, plus 50 t21 runs on 14–15, 22–25 and 26 December — recorded run by run in `catalogue.json`, over 2026-10-07 → 2026-12-26 (the Aider Polyglot runs of §20 sit outside these counts, in `data/polyglot.json`). Of the model files with at least one measurement, **60 carry a row in Table 4** and **33 of those are on files still on disk**;
every deletion is recorded in the ledger, and the three largest deletion passes alone released 422.1 GiB (25 December 2026), 244.0 GiB and 61.6 GiB.

A full sweep on a 120B model takes 2-4 hours of that budget, and the HumanEval axis is the expensive
one at 20 minutes to 2 hours depending on the model. The benefit is that every decision is a line in
the catalogue rather than an opinion, and a re-test — of a new quantisation, a new llama.cpp build, or
a model released next week — is a command rather than a project.


### 18.4 Effort: what it took, and what it would take you

Every other number in this report traces to a run. This one does not, and is labelled accordingly:
it is a **reconstruction from artefacts** — line counts, run wall times, document revisions — not a
time log. Ranges, not a point estimate.

| phase | low (h) | high (h) | what drives it |
|---|---:|---:|---|
| planning and design | 15 | 25 | seven axes, the cap policy, the memory and quantisation model (§5) |
| harness and tooling | 70 | 100 | ~4,500 lines: bench harness, chart renderer, 19 run scripts, publish pipeline |
| running and supervising | 45 | 60 | 115.1 h of measured execution, ~18 h of per-model setup, re-runs and failed loads |
| analysis and correlation | 30 | 45 | alias-collision audits, cap-floor re-measurements, four external sources compared |
| writing and revision | 50 | 70 | 3,750 lines across fifty-five editions, the ledger, twenty-four captioned figures |
| publishing | 12 | 18 | repository, sanitising gates, Pages, discovery metadata, the two probes |
| **total** | **222** | **318** | ≈ 250-300 h |

Of that total, **40–60 hours were attended by a human**: the decisions the measurements cannot make — what
to delete, what to publish, whether 0.57 is a fact about the model or a bug in the harness. The remainder was
machine execution and agent time, which is why the per-byte cost of this hardware is not the scarce input;
the discipline around it is.

**Reproducing it elsewhere is far cheaper than making it once.** The harness, the pipeline and this
document's structure are public (`tools/` in the repository), so reproducing the numbers on another
board is roughly **40-60 hours**, mostly bench wall time and per-model setup. One caveat that matters:
capability rows should reproduce within a couple of percentage points, but decode will not — a
different kernel, Mesa version or llama.cpp build moves throughput 10-20 %, which is exactly why every
row here carries a build column.

---

## 19. The same data, plotted

Ten figures, generated from the archive rather than drawn by hand: `~/docs/charts.py` reads
`~/runs/catalogue.json`, `~/bench/api-calls.jsonl` and the hardware monitor's database, and writes
SVG that is embedded in this page. Nothing in them is typed in, so a figure cannot drift away from
the tables the way a copied number can.

Three rules govern what appears. The rows §8 warns about are removed before plotting — the
placeholder carrying exactly 1.0 at `cap: None`, and the extractor failure with a near-zero MMLU
(`qwen38fn-abl`'s 1/120). Each model contributes its **best** measurement per axis, the same rule
Table 4 states, and aliases are funnelled through one canonical name per weight file first, because
the run alias is not unique: `gemma4-26b-a4b` was used for both the Q8_0 and the QAT Q4_0 file,
`ornith35b` for both the uncensored boot file and the text-only Q4_K_M, and the Bolt file appears
under three names. Before that fix, two figures compared a file with itself. And any point whose cap
or item count would change how it should be read is marked on the figure itself, because a clean
chart that quietly compares a 512-token run with an 8192-token one is worse than no chart at all.

The figures are **all-time**: 126 model files, 67 with a HumanEval row, 65 with MMLU-Pro, 52 with
everything. Twenty-two of Table 4's rows are on files since retired, and they are still plotted — a plotted point
is a measurement, not a recommendation, and the roster view is Table 5.

Rebuild with `~/docs/.venv/bin/python ~/docs/charts.py`; each figure is a standalone SVG in
`~/docs/charts/`, inked with the page's own CSS variables so it follows the light and dark themes. One
encoding serves all ten: bubble area is parameter count, hollow markers are floor estimates from a small cap or
a short subset, and colour follows the family. It is stated here once rather than repeated under each figure.

### 19.1 Code quality against decode speed

The trade this box actually forces. The live roster spans 0.5671 to 0.9695 on HumanEval and 14.9 to 114.0 t/s;
the top code scores are `lfm25-24b-a2b (thinking)` and `air-26b-a4b` at 0.9695, then `gpt-oss-20b-mxfp4`
at 0.9634 (72 t/s). Every point at or above 0.9512 spans 17 to 111 t/s — a 6.5× spread — so quality does
not set speed on this box: bytes read per token do, which is why the 25-35B MoE cluster outruns the dense
files at the same score. The corner closest to "best code *and* best speed" belongs to `lfm25-24b-a2b (thinking)`: joint-best
code at 111 t/s, behind only mellum21 on speed, and that row deliberates before it answers, so
time-to-answer is longer than the rate suggests. Bubble area is parameter count; hollow markers are floor estimates from a small cap or a short
subset.

*Does not show* long-prompt behaviour — that is prefill, and §13.2 is where it matters.

Figure 15 plots HumanEval against decode for every row that carries both axes.

{{svg charts/f15-quality-speed.svg}}

Figure 15 — HumanEval pass@1 against decode throughput, 66 measured models that carry both axes.

### 19.2 Knowledge against decode speed

The same axes with the other quality measure, and a different ranking. Speed buys no knowledge: the
two fastest files (mellum21 at 114.0 t/s, `lfm25-24b-a2b (thinking)` at 111.2) read 0.8083 and 0.6917 — 5.8
and 17.5 pp under the 0.8667 ceiling — and nothing that decodes above 50 t/s beats the live driver's 0.8500 on 120 items at
56.9 t/s. That ceiling belongs to two retired files, the 31B and the Q8_0, both 0.8667. The 2-bit Bolt load (0.3667) sits visibly detached from the rest of the nemotron family.

*Does not show* the hosted tier, which is deliberately absent (§19.8).

Figure 16 is the same plot against MMLU-Pro.

{{svg charts/f16-knowledge-speed.svg}}

Figure 16 — MMLU-Pro against decode throughput, 65 measured models that carry both axes.

### 19.3 The cap is a variable, not a detail

Twelve models in the archive were measured at two generation budgets, each pair joined by a line.
nemotron-super-120b moves 0.8354 → 0.9512 HumanEval between a 2048 and a 4096 cap; lfm25 0.4451 → 0.8537;
mellum 0.1768 → 0.8780 between a 1024 and a 4096 cap, which is the largest single move in the figure
and is a budget artefact, not a model result. Against that, qwen3next-q6 gets *slightly worse* with
more room (0.9296 → 0.9207), because it was never budget-limited. Grey dots are models measured once,
shown for context only.

*Does not show* the worst case, sage-a1.5 with thinking on, where all 20 items burned the cap and
returned nothing — that run has no score to plot (§7.3).

Figure 17 plots HumanEval against the generation cap for the twelve models measured twice.

{{svg charts/f17-cap-sensitivity.svg}}

Figure 17 — HumanEval against generation cap for the twelve models measured twice at n ≥ 100.

### 19.4 The league tables, as bars

The four capability axes at once, top fifteen per axis, with the cap printed only where it differs
from the 2048 default. Sorting each axis separately is the point: no model tops two of them, and the
retired files are still in the bars where they led — which is exactly how a reader can see what a
deletion cost.

Figure 18 is the per-axis leader bars.

{{svg charts/f18-leader-bars.svg}}

Figure 18 — Per-axis leaders: HumanEval, MMLU-Pro, IFEval and riddles.

### 19.5 What quantisation changed inside four pairs

The four controlled pairs of §5.3 as deltas rather than claims, arithmetically: hy-memory Q4_K_M →
Q8_0 is −1.2 pp code, +2.5 pp knowledge, −22.3 t/s; mellum Q6_K → Q4_K_M fork is +6.7 pp code,
+10.8 pp knowledge, +22.2 t/s; **gemma4-26b Q8_0 → QAT Q4_0 is −0.6 pp code, −2.5 pp knowledge,
+10.1 t/s for 11.6 GiB less**; gpt-oss base → abliterated is 0.0 pp code and a hatched +16.7 pp
knowledge. Two of the four aggressive directions win on at least one axis. The hatched bar is the one
comparison the archive cannot support — gpt-oss knowledge at 512 against 2048 — drawn hatched,
starred and greyed rather than dropped: omitting it would hide the confound, drawing it plainly
would launder it.

Figure 19 shows each quantisation pair's direction and size.

{{svg charts/f19-quant-pairs.svg}}

Figure 19 — Within-pair change: second variant minus first.

### 19.6 Where a family is actually consistent

Min-max spread per family, each member at its own quantisation and cap. gemma4 is tight on both axes
(Δ 0.012 code, Δ 0.025 knowledge across four files); nemotron spans 0.773 on code because a broken
2-bit load sits inside the family; qwen3.6/3.8 spans 0.058 on knowledge once the poisoned 1/120 cell
is filtered — which is the single respect in which this figure and §10.2's table disagree, and the
figure is the one following §8's rule. `other` is the catch-all family and is wide by construction,
not by lineage.

Figure 20 is the spread inside each family.

{{svg charts/f20-family-spread.svg}}

Figure 20 — Within-family spread on the two ranked axes.

### 19.7 One profile per model

Specialists and the generalist on one scale: the eight highest-scoring of the fifty-two models with
every axis measured. The gemma4 lines are flat and high across all six axes; ornith-122b trades
speed for code; mellum peaks on throughput and sags on knowledge; nemotron-super is knowledge-heavy
and slow. Three of the eight are retired (the 31B, the Q8_0, and Mellum's Q6_K), so the flat-and-high
shape you see is partly a picture of what is no longer on disk. Each axis is normalised within the
plotted set, so the figure is about shape, not absolute quality.

Figure 21 is one six-axis profile per model.

{{svg charts/f21-profiles.svg}}

Figure 21 — Six-axis profile of the eight best-scoring models with every axis measured (of 52).

### 19.8 Hosted routes, measured

What each hosted route's money buys, across the four routes measured: the pinned DeepSeek route has
the lowest time-to-first-token and the highest effective throughput, Sonnet the highest cost per call
by an order of magnitude. The local driver is marked for scale.

*Does not show* hosted accuracy, and that gap is worth naming: the HE and MMLU rows in §14 were
logged in that session, not written to a run file, so they cannot be plotted without breaking the
rule that every figure comes from the archive. Re-running `~/bench/bench-api-model.sh` for the four
routes (about $1.25 at the §14.4 rates) would close it.

Figure 22 plots the hosted routes' latency and cost against the local roster.

{{svg charts/f22-hosted-routes.svg}}

Figure 22 — Hosted routes: latency, effective throughput and cost per call.

### 19.9 Power through one run

Package power at 1 Hz through the full suite run the figure plots —
`20261101-140102-kimi-linear-abl-cap8192`, a 112-minute 48B sweep across both capability axes on
2026-11-01. The spikes are prefill bursts; the troughs are Python executing generated code, which is
exactly why a benchmark's average power understates a serving workload's (§15.3). It is the longest
full-suite run still inside the 1 Hz raw window, so it is reproducible today and will stay so for as
long as the raw window lasts. **The lesson is structural:** a figure whose source ages out does not
fail loudly, it silently keeps the last SVG that found data. This one is now picked from a list of
runs that are known to be recent, and the build prints the run it plotted.

Figure 23 is the power trace through one full suite run.

{{svg charts/f23-power-run.svg}}

Figure 23 — CPU package power through the 2026-11-01 Kimi-Linear-48B full suite (112 min, both capability axes).

### 19.10 What abliteration cost

One of the two controlled pairs, on five axes at true scale. Code and speed are identical (0.9268 both,
+0.4 t/s); riddles and instruction-following each lose one to two items; knowledge is hatched
because the two rows ran at different caps and the +16.7 pp is the budget, not the weights (§16.2).

Figure 24 compares the base and abliterated builds on the same axes.

{{svg charts/f24-abliterated-pair.svg}}

Figure 24 — gpt-oss 120B base against its abliterated build.

---

## 20. Repo editing (Aider Polyglot)

Repo editing is a separate axis: the Aider Polyglot harness edits an existing multi-language exercise checkout with a whole-file format and two attempts, so it measures something different from HumanEval's single-function Python prompt and from t21's reasoning and tool questions. Only a completed 225-exercise run is a Polyglot score; smaller sets are labelled subsets. One model (Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE) has completed FULL-225 (78/225, 34.7%). See [the Polyglot instrument page](polyglot.html) for the harness, sets and caveats.

**Table 14 — Polyglot repo-editing coverage.** `run_id` values resolve to `data/polyglot.json` for completed and partial rows; the SKIPPED rows point to their partial run directories and are not run records.

| Model | Quant | Label | Completed / planned | Set | run_id |
|---|---|---|---|---|---|
| Qwen3.8-Flash-Next | UD-IQ3_XXS | PARTIAL | 94/225 | PILOT-4 + SUBSET-90 | 2026-12-15-19-19-38--qwen38fn-pilot; 2026-12-15-22-22-19--qwen38fn-90more |
| Qwen3.8-Flash-Next | UD-IQ3_XXS | GATE-50 | 50/50 | GATE-50 | 2026-12-16-18-36-26--qwen38fn-gate50 |
| Qwen3.8-Flash-Next | UD-IQ3_XXS | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-16-21-33-04--qwen38fn-stage2-100 |
| Qwen3.8-Flash-Next abliterated | IQ3_S | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-20-17-16-22--qwen38fn-abl-stage2-100 |
| LFM2.5-24B-A2B Uncensored Heretic | QAD-Q4_0 | GATE-50 | 50/50 | GATE-50 | 2026-12-17-02-09-33--lfm25-unc-gate50 |
| Ornith-1.5-35B-A3B abliterated | IQ3_M | GATE-50 | 50/50 | GATE-50 | 2026-12-17-06-14-05--ornith15-abl-iq3m-gate50 |
| Ornith-1.5-35B-Uncensored | IQ3_XXS | GATE-50 | 50/50 | GATE-50 | 2026-12-17-07-07-57--ornith15-unc-gate50 |
| Gemma 4 26B-A4B QAT Uncensored | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-17-10-02-27--gemma4-uncen-gate50 |
| Gemma 4 26B-A4B QAT Uncensored | Q4_K_M | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-21-03-01-32--gemma4-uncen-stage2-100 |
| Huihui Gemma 4 26B-A4B abliterated | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-17-12-20-20--huihui-gemma26b-gate50 |
| Holo4-35B-A3B Heretic | IQ4_XS | SKIPPED | 45/50 | GATE-50 | 2026-12-17-16-15-18--holo4-heretic-gate50 |
| Inkling-2-Mini | UD-Q4_K_XL | SKIPPED | 0/50 | GATE-50 | 2026-12-18-12-00-12--inkling2-mini-gate50 |
| Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE | IQ4_XS | GATE-50 | 50/50 | GATE-50 | 2026-12-17-16-50-14--ornith15-mtpv2-ice-gate50 |
| Huihui Qwen3.6-35B-A3B abliterated | Q5_K | GATE-50 | 50/50 | GATE-50 | 2026-12-17-18-23-55--huihui-qwen36-gate50 |
| Qwen3.8-Flash-Next abliterated | IQ3_S | GATE-50 | 50/50 | GATE-50 | 2026-12-17-19-18-56--qwen38fn-abl-gate50 |
| Qwen4-35B-A3B abliterated | UD-Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-17-21-30-09--qwen4-abl-gate50 |
| Swift-1.5 Qwen3.8 Flash-Next Heretic | IQ3_S | GATE-50 | 50/50 | GATE-50 | 2026-12-18-00-05-49--swift15-heretic-gate50 |
| Mellum2.1-12B-A2.5B Thinking | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-18-04-03-11--mellum21-gate50 |
| gpt-oss-20b | MXFP4 | GATE-50 | 50/50 | GATE-50 | 2026-12-18-05-40-32--gptoss20b-gate50 |
| Air-26B-A4B | Air mixed | GATE-50 | 50/50 | GATE-50 | 2026-12-18-08-12-04--air26b-gate50 |
| Air-26B-A4B | Air mixed | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-21-10-53-01--air26b-stage2-100 |
| MiniCPM5-15B-A2.5B | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-18-09-55-25--minicpm5-gate50 |
| Ornith-1.5-122B | UD-Q4_K_XL | GATE-50 | 50/50 | GATE-50 | 2026-12-18-12-47-42--ornith122b-gate50 |
| Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE | IQ4_XS | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-18-14-32-35--ornith15-mtpv2-ice-stage2-100 |
| Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE | IQ4_XS | FULL | 225/225 | FULL | 2026-12-20-09-37-40--ornith15-mtpv2-ice-full-225 |
| Kolibri-1.1 | Q4_K_M | SKIPPED | 1/50 | GATE-50 | 2026-12-18-16-21-07--kolibri11-gate50 |
| Diffuspace Clover-35B-A3B-Preview | IQ2_M | GATE-50 | 50/50 | GATE-50 | 2026-12-18-18-20-16--clover35b-gate50 |
| Laguna-XS-2.1 | Q4_K_M | SKIPPED | 49/50 | GATE-50 | 2026-12-18-19-03-08--laguna-xs-gate50 |
| Qwen3.8-35B-A3B-Distill | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-18-20-55-00--qwen38-35b-distill-gate50 |
| Qwen3.8-35B-A3B-Distill | Q4_K_M | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-21-09-42-35--qwen38-35b-distill-stage2-100 |
| Qwen3-Next-80B-A3B-Instruct | UD-Q6_K_XL | SKIPPED | 3/50 | GATE-50 | 2026-12-18-21-40-26--qwen3next-q6-gate50 |
| Qwen4-35B-A3B | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-18-23-11-47--qwen4-gate50 |
| Qwen4-35B-A3B | Q4_K_M | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-21-13-47-09--qwen4-stage2-100 |
| Groot-19B-A3B | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-19-00-11-01--groot19b-gate50 |
| GLM-4.5-Air REAP 82B Heretic | IQ4_XS | SKIPPED | 1/50 | GATE-50 | 2026-12-19-01-54-15--glm45air-heretic-gate50 |
| Lite-Beam-M2.7-229B-A10B | IQ2_XXS | SKIPPED | 2/50 | GATE-50 | 2026-12-19-03-05-06--litebeam-m27-gate50 |
| Axion-1.0-35B | Q4_K_M | SKIPPED | 5/50 | GATE-50 | 2026-12-19-03-34-55--axion35b-gate50 |
| gpt-oss-120b | MXFP4 | GATE-50 | 50/50 | GATE-50 | 2026-12-19-03-49-51--gptoss120b-gate50 |
| gpt-oss-120b abliterated | MXFP4 | SKIPPED | 39/50 | GATE-50 | 2026-12-19-05-29-04--gptoss120b-abl-gate50 |
| MiniCPM-V-4.7 35B-A3B | Q6_K | GATE-50 | 50/50 | GATE-50 | 2026-12-19-07-51-14--minicpm-v47-gate50 |
| Qwen3-30B-A3B | Q3_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-19-08-48-09--qwen3-30b-gate50 |
| Qwen4-35B-A3B | Q4_K_M | PARTIAL | 94/225 | PILOT-4 + SUBSET-90 | 2026-12-15-20-17-13--qwen4-pilot; 2026-12-15-20-27-42--qwen4-90more |
| Ornith-1.5-35B-A3B | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-16-04-16-13--ornith15-gate50 |
| Gemma 4 26B-A4B QAT | Q4_0 | GATE-50 | 50/50 | GATE-50 | 2026-12-16-05-00-11--gemma4-gate50 |
| LFM2.5-24B-A2B | QAD-Q4_0 | GATE-50 | 50/50 | GATE-50 | 2026-12-16-07-30-50--lfm25-gate50 |
| Flint 1.1 | UD-Q4_K_XL | SKIPPED | 33/50 | GATE-50 | 2026-12-16-11-53-10--flint11-gate50 |
| Sage-Evolve-35B | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-16-17-39-10--sage-evolve-gate50 |
| Inkling-2-Mini Q8 | UD-Q8_K_XL | SKIPPED | 0/50 | GATE-50 | 2026-12-20-13-46-02--inkling2-mini-q8-gate50 |
| Qwen3.8-Flash-Next (FULL attempt) | UD-IQ3_XXS | SKIPPED | 33/225 | FULL | 2026-12-20-21-51-24--qwen38fn-full-225 |
| Qwen3.8-Flash-Next (FULL attempt, r2) | UD-IQ3_XXS | SKIPPED | 1/225 | FULL | 2026-12-21-09-39-47--qwen38fn-full-225-r2 |
| Ornith-1.5-122B | UD-Q4_K_XL | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-20-23-15-24--ornith122b-stage2-100 |
| Hy-MT3-30B-A3B | Q4_K_M | SKIPPED | 8/50 | GATE-50 | 2026-12-19-09-48-31--hymt3-30b-gate50 |
| gpt-oss-120b | MXFP4 | SKIPPED | 46/100 | STAGE2-100 | 2026-12-21-05-59-15--gptoss120b-stage2-100 |
| Ornith-1.5-35B-A3B abliterated | IQ3_M | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-21-15-49-14--ornith15-abl-iq3m-stage2-100 |
| Qwen4-35B-A3B abliterated | UD-Q4_K_M | SKIPPED | 27/100 | STAGE2-100 | 2026-12-21-18-02-15--qwen4-abl-stage2-100 |
| Inkling-2-Mini Q8 (attempt r2) | UD-Q8_K_XL | SKIPPED | 3/50 | GATE-50 | 2026-12-22-00-44-37--inkling2-mini-q8-gate50-r2 |
| SelfForge-35B | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-22-00-01-08--selfforge-35b-gate50 |
| gpt-oss-20b | MXFP4 | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-21-18-42-46--gptoss20b-stage2-100 |
| Swift-Qwen4-35B-A3B | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-22-14-56-30--swift-qwen4-35b-gate50 |
| Huihui Qwen3.6-35B-A3B abliterated | Q5_K | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-22-16-21-39--huihui-qwen36-stage2-100 |
| MiniCPM-V-4.7 35B-A3B | Q6_K | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-22-18-32-43--minicpm-v47-stage2-100 |
| Groot-19B-A3B | Q4_K_M | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-22-20-39-42--groot19b-stage2-100 |
| Air-26B-A4B (repeat) | Air mixed | GATE-50 | 50/50 | GATE-50 | 2026-12-23-00-32-42--air-26b-a4b-gate50 |
| Ornith-1.5-122B (repeat) | UD-Q4_K_XL | GATE-50 | 50/50 | GATE-50 | 2026-12-23-02-43-51--ornith-122b-gate50 |
| Swift-1.5 Qwen3.8 Flash-Next Heretic | IQ3_S | SKIPPED | 10/100 | STAGE2-100 | 2026-12-22-10-51-33--swift15-heretic-stage2-100 |
| Swift-1.5 Qwen3.8 Flash-Next Heretic | IQ3_S | SKIPPED | 5/100 | STAGE2-100 | 2026-12-23-21-15-53--swift15-heretic-stage2-100-r2 |
| Swift-1.5 Qwen3.8 Flash-Next Heretic | IQ3_S | SKIPPED | 10/100 | STAGE2-100 | 2026-12-23-23-49-50--swift15-heretic-stage2-100-r3 |
| Swift-1.5 Qwen3.8 Flash-Next Heretic | IQ3_S | SKIPPED | 0/100 | STAGE2-100 | — (no results directory) |
| NemoChonk-Nano-95B-A7B-Preview | UD-Q4_K_XL | SKIPPED | 43/50 | GATE-50 | 2026-12-26-19-06-08--nemochonk-nano-95b-a7b-gate50 |
| Qwen4-35B-A3B thinking arm | Q4_K_M | GATE-50 | 50/50 | GATE-50 | 2026-12-27-01-18-34--qwen4-think-gate50 |
| Gemma 4 26B-A4B QAT | Q4_0 | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-27-07-49-34--gemma4-base-stage2-100 |
| AEON4-35B-A3B-LIBERATED | Q8_0 | GATE-50 | 50/50 | GATE-50 | 2026-12-27-12-02-04--aeon4-35b-a3b-liberated-bf16-q8-0-gate50-r2 |
| gpt-oss-120b | MXFP4 | STAGE2-100 | 100/100 | STAGE2-100 | 2026-12-27-14-23-36--gptoss120b-base-stage2-100 |
| Retired models whose weights are deleted | — | UNAVAILABLE | — | — | see retired.html |

Gate policy registered 2026-12-16: Stage 1 GATE-50 pass@2 ≥15/50; Stage 2 STAGE2-100 (GATE-50 plus 50 unused exercises; canonical list hash `f95d143a690bf356b8b07d93db9f33b3be2a4aaf767e9ef4a9e7b21f15a348c7`) pass@2 ≥32/100; Stage 3 full 225. The rule applies to gates started after registration; Ornith (17/50, 04:15:31–04:54:48 GMT), Gemma (16/50, 04:59:53–06:59:26 GMT) and LFM (5/50, 07:30:27–11:22:55 GMT) are pre-threshold runs and are not promoted retrospectively; Sage (12/50) failed Stage 1; Qwen3.8 passed Stage 1 (36/50) and Stage 2 (77/100) and advances to Stage 3 FULL 225; LFM uncensored failed Stage 1 (9/50); Ornith abliterated passed Stage 1 (15/50) and advances to Stage 2; Ornith uncensored failed Stage 1 (10/50); Gemma 4 uncensored passed Stage 1 (17/50) and advances to Stage 2; Huihui Gemma abliterated failed Stage 1 (10/50); Ornith abliterated MTPv2-ICE passed Stage 1 (22/50) and advances to Stage 2; Huihui Qwen3.6 abliterated passed Stage 1 (25/50) and advances to Stage 2; Qwen3.8-Flash-Next abliterated passed Stage 1 (40/50) and advances to Stage 2; Qwen4-35B-A3B abliterated passed Stage 1 (15/50) and advances to Stage 2; Swift-1.5 Qwen3.8 Flash-Next Heretic passed Stage 1 (26/50) and advances to Stage 2; Mellum2.1 failed Stage 1 (5/50); gpt-oss-20b passed Stage 1 (21/50), passed Stage 2 (39/100) and advances to Stage 3 FULL, not yet run; Air-26B-A4B passed Stage 1 (19/50) and advances to Stage 2; MiniCPM5-15B-A2.5B failed Stage 1 (7/50); Ornith-1.5-122B passed Stage 1 (31/50) and advances to Stage 2; and Ornith-1.5-35B-A3B abliterated MTPv2-ICE passed Stage 2 (36/100) and advances to Stage 3 FULL. Clover failed Stage 1 (13/50); Qwen3.8-35B-A3B-Distill passed Stage 1 (24/50) and advances to Stage 2; Qwen4-35B-A3B passed Stage 1 (20/50) and advances to Stage 2; Groot-19B-A3B passed Stage 1 (17/50) and advances to Stage 2; gpt-oss-120b passed Stage 1 (26/50) and advances to Stage 2 (its first Stage 2 attempt was skipped at 46/100, `too slow`; the 2026-12-27 STAGE2-100 re-run passed Stage 2 at 59/100 and advances to Stage 3 FULL, not yet run; see the SKIPPED row and Table 7); MiniCPM-V-4.7 35B-A3B passed Stage 1 (21/50) and advances to Stage 2; and Qwen3-30B-A3B failed Stage 1 (11/50). Qwen3.8-Flash-Next abliterated passed Stage 2 (74/100) and advances to Stage 3 FULL; Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE completed Stage 3 FULL (78/225, 34.7%), the first FULL Polyglot score; Ornith-1.5-122B passed Stage 2 (56/100) and advances to Stage 3 FULL, not yet run; and Gemma 4 26B-A4B QAT Uncensored failed Stage 2 (26/100 <32/100), not promoted. Qwen3.8-35B-A3B-Distill passed Stage 2 (47/100) and advances to Stage 3 FULL, not yet run; Air-26B-A4B failed Stage 2 (30/100 <32/100), not promoted. Qwen4-35B-A3B failed Stage 2 (25/100 <32/100), not promoted. Ornith-1.5-35B-A3B abliterated (IQ3_M) failed Stage 2 (30/100 <32/100), not promoted. SelfForge-35B failed Stage 1 (8/50 <15/50), not promoted; Qwen4-35B-A3B abliterated's Stage 2 attempt was skipped at 27/100 (`too long`; see the SKIPPED row). Swift-Qwen4-35B-A3B passed Stage 1 (17/50) and advances to Stage 2; Huihui Qwen3.6 abliterated passed Stage 2 (48/100) and advances to Stage 3 FULL, not yet run; MiniCPM-V-4.7 passed Stage 2 (35/100) and advances to Stage 3 FULL, not yet run; Groot-19B-A3B passed Stage 2 (33/100) and advances to Stage 3 FULL, not yet run; the Air-26B-A4B repeat GATE-50 (16/50) and Ornith-1.5-122B repeat GATE-50 (31/50) are repeat gate screens, the earlier Air Stage 2 failed 30/100 and the earlier Ornith-122B Stage 2 passed 56/100, so the repeats do not change promotion; Swift-1.5 Heretic's Stage 2 attempts were skipped at 10/100, 5/100, 10/100 and 0/100 (`too slow` / operator stopped; see the SKIPPED rows). Qwen4-35B-A3B thinking arm passed Stage 1 (34/50) and advances to Stage 2; AEON4-35B-A3B-LIBERATED failed Stage 1 (14/50 <15/50), not promoted; Gemma 4 26B-A4B QAT failed Stage 2 (27/100 <32/100), not promoted; NemoChonk-Nano-95B-A7B-Preview was skipped at 43/50 (`Stuck at 43/50`; see the SKIPPED row).

Flint 1.1 was skipped by the operator at 33/50 on 2026-12-16; the recorded reason is `operator skipped: impractically slow`. Its partial results are kept as evidence, it is not a gate result and it is not scored or promoted.

Holo4-35B-A3B Heretic was interrupted at 45/50 at 2026-12-17 16:43:01 GMT when the queue service restarted (rc=1); the operator then requested skip at 16:49:09 GMT with recorded reason `45/50 gives a good indication its not going to score well.` The reason is saved in `~/bench/polyglot_skipped.json` with empty `container_ids`, and the scheduler state is marked skipped so the job cannot restart. Its partial results are kept as evidence, it is not a gate result and it is not scored or promoted.

Inkling-2-Mini was skipped at 0/50 on 2026-12-18; it started at 12:00:01 GMT and had produced no result files after 45 minutes, so an operator-configured 45-minute zero-tests watchdog requested skip at 12:45:12 GMT (container stopped 12:45:27 GMT, scheduler END 12:45:30 GMT, rc=130). The recorded reason is `45 minutes with zero tests completed (slow start; long hidden reasoning despite --reasoning off)`. Its partial run directory is kept as evidence; it is not a gate result and it is not scored or promoted.

Kolibri-1.1, Laguna-XS-2.1, Qwen3-Next-80B-A3B-Instruct, GLM-4.5-Air REAP 82B Heretic, Lite-Beam-M2.7-229B-A10B, Axion-1.0-35B and gpt-oss-120b abliterated were skipped on 2026-12-18/19 before completion; they are not gate results and are not scored or promoted. Kolibri-1.1 recorded 1/50 and was skipped at 18:19:40 GMT with recorded reason `Ages to get past 1 test- maybe related to inkling??`; Laguna-XS-2.1 recorded 49/50 and was skipped at 20:53:55 GMT with recorded reason `Its not going to pass- stopping early`; Qwen3-Next-80B-A3B-Instruct recorded 3/50 and was skipped at 23:11:15 GMT with `operator skipped: impractically slow`; GLM-4.5-Air REAP 82B Heretic recorded 1/50 and was skipped at 2026-12-19 03:03:42 GMT with `too slow`; Lite-Beam-M2.7-229B-A10B recorded 2/50 and was skipped at 03:33:59 GMT with `too slow`; Axion-1.0-35B recorded 5/50 and was skipped at 03:47:46 GMT with `too hot`; and gpt-oss-120b abliterated recorded 39/50 and was skipped at 07:50:30 GMT with `got stuck at 39/50 then no output for over 45 minutes`. Reasons, timestamps, requester addresses and stopped container ids are recorded in `~/bench/polyglot_skipped.json`; the partial run directories are kept as evidence. Inkling-2-Mini Q8 was skipped at 0/50 on 2026-12-20 (started 13:45:38 GMT, skipped 17:14:11 GMT) with recorded reason `wrong build (old 1461; inkling A/B winner is build-50e24fd0/1963) + client 600s timeout kills always-reasoning turn at ~16k tok; job fixed and re-queued at tail`, and re-queued as `inkling2-mini-q8-gate50-r2`; qwen38fn-full-225 (the base Qwen3.8-Flash-Next FULL-225 attempt) was skipped at 33/225 on 2026-12-20 (started 21:50:43 GMT, skipped 23:13:28 GMT) with recorded reason `Will restart with --metrics`, and re-queued as `qwen38fn-full-225-r2`; Hy-MT3-30B-A3B recorded 8/50 and was skipped at 09:53:44 GMT on 2026-12-19 with recorded reason `no scores 0/7`; none are gate results and none are scored or promoted. gpt-oss-120b STAGE2-100 was skipped at 46/100 on 2026-12-21 (started 05:57:51 GMT, skipped 09:38:55 GMT) with recorded reason `too slow`; qwen38fn-full-225-r2 was skipped at 1/225 on 2026-12-21 (started 09:39:12 GMT, skipped 09:41:33 GMT) with recorded reason `Will do later`; neither is a result and neither is scored or promoted. Qwen4-35B-A3B abliterated's STAGE2-100 attempt was skipped at 27/100 on 2026-12-21 (started 18:01:58 GMT, skipped 18:42:11 GMT) with recorded reason `too long`; Inkling-2-Mini Q8 attempt r2 was skipped at 3/50 on 2026-12-22 (started 00:44:23 GMT, skipped 01:51:04 GMT) with recorded reason `no timeout fix`; both partial run directories are kept as evidence, and neither is a gate result or scored or promoted. Swift-1.5 Qwen3.8 Flash-Next Heretic's STAGE2-100 attempt was restarted after an interrupted run (first attempt 05:53:53–09:03:18 GMT, rc=1, 74 results; restarted attempt 10:49:57–11:13:52 GMT, skipped at 10/100 with `too slow`, scheduler END 11:14:10 GMT, rc=130; 9 exercises overlap between the two directories, 75 unique across both partial directories); its partial run directories are kept as evidence; it is not a gate result and it is not scored or promoted.

Swift-1.5 Qwen3.8 Flash-Next Heretic's STAGE2-100 had three further attempts after its first skipped run: r2 recorded 5/100 and was skipped at 2026-12-23 22:14:55 GMT, and r3 recorded 10/100 and was skipped at 2026-12-24 07:32:30 GMT, both with recorded reason `operator stopped testing (hwinfo Stop testing)`; r4 recorded 0/100 on 2026-12-24 and was skipped at 21:09:11 GMT (skip requested 21:09:09 GMT while loading) with recorded reason `too slow` (no `polyglot_skipped.json` entry; the reason is in the scheduler state). None is a gate result or promoted; their partial directories are kept, and r4 has no results directory.

NemoChonk-Nano-95B-A7B-Preview was skipped at 43/50 on 2026-12-27 00:46:48 GMT with recorded reason `Stuck at 43/50` (skip requested 00:46:30 GMT). Its partial run directory is kept as evidence; it is not a gate result and it is not scored or promoted.

Two gate jobs failed to load before any test ran and have no results: the first attempt of the AEON4-35B-A3B-LIBERATED gate (2026-12-23 20:38:00–20:38:06 GMT; described in its retry row) and eleutheria-i1-iq1-s-gate50 (2026-12-24 21:23:41–21:23:47 GMT), both rc=1 with `unknown pre-tokenizer type: 'qwen4'` under the fork binary the recipe borrowed; eleutheria has not been re-run and neither is a gate result.

**Table 15 — Shared SUBSET-90 result (same 90 exercises for both models; partial axis, not a Polyglot score).**

| Model | pass@1 | pass@2 | Wilson 95% on pass@2 | Well-formed | Malformed | Timeouts | Exhausted | User asks | s/test | Prompt / completion tokens | Build |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Qwen3.8-Flash-Next | 31/90 | 62/90 (68.9%) | 58.7–77.5% | 89/90 | 1 response (1 case) | 1 | 2 | 86 | 149.0 | 933,017 / 258,537 | fork 11581 / 1a3309516 |
| Qwen4-35B-A3B | 5/90 | 28/90 (31.1%) | 22.5–41.3% | 90/90 | 0 | 1 | 1 | 40 | 72.2 | 865,901 / 190,737 | upstream 1461 / 8ebee8b1 |

On the shared 90, Qwen3.8 passed 62 and Qwen4 passed 28. The paired table is 25 both passed, 37 only Qwen3.8 passed, 3 only Qwen4 passed, 25 neither passed; exact McNemar two-sided p = 1.95e-8. The supported claim is therefore about this 90-exercise subset at these quants, builds and settings — not a general ranking and not a full Polyglot score. The 22 exercises among these 90 that are also in GATE-50 are not a separate result.

Ornith-1.5-35B-A3B ran GATE-50 on 2026-12-16 from 04:15:31 to 04:54:48 GMT (39m17s wall time from the scheduler records) and passed 17/50 on the second attempt (34.0%; Wilson 95% 22.4–47.8%) and 7/50 on the first (14.0%). All 50 cases were well-formed; malformed responses, test timeouts and context exhaustion were zero. 40 user-ask events were recorded in 9 of the 50 cases (C++ 23 events in 5/5 cases, Java 16 in 3/10, JavaScript 1 in 1/11; none in Go, Python or Rust); the files do not show whether an ask cost a pass. Pass@2 by language was Python 5/8, Go 4/9, JavaScript 4/11, C++ 3/5, Java 1/10 and Rust 0/7; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. The run used fork build 11581 (commit 1a3309516), sampler temp 0.6, top-p 0.95, top-k 20, `--reasoning off`, context and output cap 32768, at 44.6 s/test (mean per-case duration from the result files, 2,229.7 s total). No promotion threshold was registered before this run; under the rule registered on 2026-12-16 this run is a pre-threshold screen result and is not promoted retrospectively. GATE-50 shares only 22 exercises with SUBSET-90 and has a different language mix, and each row uses its own quant, build and sampler, so its rate cannot be set against the SUBSET-90 rates. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Gemma 4 26B-A4B QAT ran GATE-50 on 2026-12-16 from 04:59:53 to 06:59:26 GMT (1h59m32s wall time from the scheduler records) and passed 16/50 on the second attempt (32.0%; Wilson 95% 20.8–45.8%) and 8/50 on the first (16.0%). All 50 cases were well-formed; malformed responses and test timeouts were zero, and context exhaustion was recorded in 7 cases (7 events). 71 user-ask events were recorded in 15 of the 50 cases (C++ 33 events in 5/5 cases, Rust 30 in 2/7, Java 3 in 3/10, Go 2 in 2/9, JavaScript 2 in 2/11, Python 1 in 1/8); the files do not show whether an ask cost a pass. Pass@2 by language was Go 5/9, JavaScript 5/11, Python 2/8, Rust 2/7, C++ 1/5 and Java 1/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. Gemma 4's thinking mode was not tested; a reasoning-on run may differ. The run used fork build 11581 (commit 1a3309516), sampler temp 1.0, top-p 0.95, top-k 64, `--reasoning off`, context and output cap 32768, at 141.7 s/test (mean per-case duration from the result files, 7,084.5 s total). No promotion threshold was registered before this run; under the rule registered on 2026-12-16 this run is a pre-threshold screen result and is not promoted retrospectively. All 7 context-exhausted cases failed; in 5 of them the second attempt was never sent to the model, and those 5 recorded no token usage in the result files (Aider's logs estimate about 26–30k output tokens each), so Gemma's token totals are lower bounds. It is a 50-exercise screen, not a 225-exercise Polyglot score.

On the same 50 exercises Ornith and Gemma differ by one case (both 9, Ornith only 8, Gemma only 7, neither 26; exact McNemar p = 1.0), with different quants and samplers; the GATE-50 rows are not a ranking.

LFM2.5-24B-A2B ran GATE-50 on 2026-12-16 from 07:30:27 to 11:22:55 GMT (3h52m27s wall time from the scheduler records) and passed 5/50 on the second attempt (10.0%; Wilson 95% 4.3–21.4%) and 2/50 on the first (4.0%). It is below the Stage 1 threshold of 15/50 and is not promoted. 46/50 cases were well-formed; 9 malformed responses were recorded across 4 cases, timeouts were zero, and context exhaustion occurred in 3 cases (3 events). The 3 exhausted cases (go/book-store, javascript/book-store and rust/book-store) all failed. In each, one request hit the token limit and its usage was not counted (the first request in go/book-store and rust/book-store, the second in javascript/book-store), so each case records token usage from only one request and LFM's token totals are lower bounds. In all 3 cases the limit was most likely reached by thinking output filling the 32,768 context. Completion tokens include thinking tokens and are not comparable with the reasoning-off rows. 46 user-ask events were recorded in 11 of the 50 cases (C++ 30 events in 5/5, Go 6 in 2/9, Rust 5 in 2/7, Java 4 in 1/10, JavaScript 1 in 1/11; none in Python); the files do not show whether an ask cost a pass. Pass@2 by language was Go 2/9, C++ 1/5, JavaScript 1/11, Rust 1/7, Java 0/10 and Python 0/8; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 17 percentage points. This is one run at one sampler setting with thinking on, and training-data overlap is unchecked. The non-thinking LFM mode was not tested; a reasoning-off run may differ. The run used fork build 11581 (commit 1a3309516), sampler temp 0.1, top-k 50, repeat penalty 1.05, `--reasoning on`, context and output cap 32768, at 276.3 s/test (mean per-case duration from the result files, 13,816.2 s total). No promotion threshold was registered before this run; under the rule registered on 2026-12-16 this run is a pre-threshold screen result and is not promoted retrospectively; it also falls below Stage 1 (5/50 <15/50). It is a 50-exercise screen, not a 225-exercise Polyglot score.

Sage-Evolve-35B ran GATE-50 on 2026-12-16 from 17:38:59 to 18:31:44 GMT (52m45s wall time from the scheduler records) and passed 12/50 on the second attempt (24.0%; Wilson 95% 14.3–37.4%) and 8/50 on the first (16.0%). It is below the Stage 1 threshold of 15/50 and is not promoted. 49/50 cases were well-formed; 1 malformed response was recorded in java/rest-api, timeouts were zero, and context exhaustion occurred in 1 case (javascript/react, 1 event); that case failed. Its second request hit the token limit and was not counted (Aider estimates about 30.5k input and 26.8k output tokens, roughly 22% of Sage's recorded completion total), so Sage's token totals are lower bounds. 50 user-ask events were recorded in 9 of the 50 cases (C++ 11 events in 5/5, Java 37 in 2/10, JavaScript 2 in 2/11; none in Go, Python or Rust); java/transpose alone recorded 36 of the 37 Java asks. The files do not show whether an ask cost a pass. Pass@2 by language was JavaScript 4/11, Python 4/8, C++ 2/5, Java 1/10, Rust 1/7 and Go 0/9. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. The run used fork build 11581 (commit 1a3309516), sampler temp 0.8, top-p 0.95, top-k 50, min-p 0.0, `--reasoning off`, context and output cap 32768, at 61.4 s/test (mean per-case duration from the result files, 3,068.5 s total). This post-threshold gate started after the rule was registered on 2026-12-16 and fails Stage 1 (12/50 <15/50), so it is not promoted. The run started via the idle-gate bypass (`POLYGLOT_NOW`); other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Qwen3.8-Flash-Next ran GATE-50 on 2026-12-16 from 18:35:44 to 20:43:21 GMT (2h07m37s wall time from the scheduler records) and passed 36/50 on the second attempt (72.0%; Wilson 95% 58.3–82.5%) and 19/50 on the first (38.0%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses and timeouts were zero, and Aider's context-exhaustion counter was zero. In 2 C++ cases (cpp/allergies, cpp/grade-school) the second-attempt request was rejected before reaching the model because the fed-back compiler output exceeded the 32,768 context (311,027 and 128,253 tokens); both failed, Aider's counter recorded 0, and tokens are not undercounted because the server never processed those requests. 49 user-ask events were recorded in 8 of the 50 cases (C++ 45 events in 5/5, Java 3 in 2/10, Python 1 in 1/8; none in Go, JavaScript or Rust); the files do not show whether an ask cost a pass. Pass@2 by language was Go 8/9, JavaScript 9/11, Python 7/8, Java 5/10, Rust 4/7 and C++ 3/5; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 24 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. The run used fork build 11581 (commit 1a3309516), sampler temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--reasoning off --load-mode mmap --lazy-mode auto`, context and output cap 32768, at 149.6 s/test (mean per-case duration from the result files, 7,480.5 s total). The run started via the idle-gate bypass (`POLYGLOT_NOW`); other host load was not controlled. Stage 2 was run next; see below. This GATE-50 result is a 50-exercise screen, not a 225-exercise Polyglot score.

Qwen3.8-Flash-Next ran STAGE2-100 on 2026-12-16 21:32:22 to 2026-12-17 01:58:52 GMT (4h26m29s wall time from the scheduler records) and passed 77/100 on the second attempt (77.0%; Wilson 95% 67.8–84.2%) and 37/100 on the first (37.0%). It is above the Stage 2 threshold of 32/100 and advances to Stage 3 FULL 225. 98/100 cases were well-formed; 2 malformed responses were recorded across 2 cases (cpp/yacht failed with 1 malformed response, 1 context-exhaustion window and 2 error outputs; java/zipper had 1 malformed response and passed on the second attempt); cpp/yacht's token-limit request was not counted (Aider estimated about 30.2k input and 1.7k output tokens — about 3% of the prompt total and 0.6% of the completion total), so the token totals are lower bounds; timeouts were zero. 110 user-ask events were recorded in 20 of the 100 cases (C++ 91 events in 10/10, Java 9 in 5/20, JavaScript 5 in 2/22, Go 4 in 2/18, Python 1 in 1/16; none in Rust); the files do not show whether an ask cost a pass. Pass@2 by language was Rust 13/14, Go 15/18, Python 13/16, C++ 7/10, Java 14/20 and JavaScript 15/22; those cells hold 10–22 cases and do not support language-level conclusions, and the overall interval spans about 16 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. The run used fork build 11581 (commit 1a3309516), the same sampler as the gate (temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--reasoning off --load-mode mmap --lazy-mode auto`), context and output cap 32768, at 156.6 s/test (mean per-case duration from the result files, 15,663.7 s total). STAGE2-100 includes the 50 GATE-50 exercises: this run passed 40/50 of that shared subset, against 36/50 in the separate GATE-50 run, and 37/50 of STAGE2-MORE-50; the two runs disagree on 10 of the 50 shared exercises (7 only in this run, 3 only in the gate run) and are not independent replicates. The run started via the idle-gate bypass (`POLYGLOT_NOW`); other host load was not controlled. Stage 3 has not yet been completed (first attempt was skipped at 33/225 on 2026-12-20; re-queued as `qwen38fn-full-225-r2`, which was also skipped at 1/225 on 2026-12-21 with recorded reason `Will do later`; FULL not yet run); this STAGE2-100 result is a 100-exercise stage screen, not a 225-exercise Polyglot score.

LFM2.5-24B-A2B Uncensored Heretic ran GATE-50 on 2026-12-17 02:09:22 to 05:42:47 GMT (3h33m24s wall time) and passed 9/50 on the second attempt (18.0%; Wilson 95% 9.8–30.8%) and 4/50 on the first (8.0%). It is below the Stage 1 threshold of 15/50 and is not promoted. 46/50 cases were well-formed; 5 malformed responses were recorded across 4 cases (cpp/allergies 2, cpp/grade-school 1, cpp/yacht 1, java/rest-api 1); timeouts were zero; context exhaustion occurred in 1 case (cpp/allergies, 1 event) and it failed. cpp/yacht passed on the second attempt; cpp/allergies, cpp/grade-school and java/rest-api failed. cpp/allergies' token-limit request was not counted (Aider saw about 16.5k input and 10 visible output tokens; with `--reasoning on`, up to about 16k tokens of unseen thinking may also be missing — about 3.4% of the prompt total and up to about 1.7% of the completion total), so token totals are lower bounds; completion tokens include thinking tokens and are not comparable with the reasoning-off rows. 36 user-ask events were recorded in 6 of the 50 cases (C++ 35 events in 5/5, Python 1 in 1/8; none in Go, Java, JavaScript or Rust); the files do not show whether an ask cost a pass. Pass@2 by language was Go 3/9, Python 2/8, C++ 1/5, JavaScript 2/11, Rust 1/7 and Java 0/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 21 percentage points. This is one run at one sampler setting with thinking on, and training-data overlap is unchecked; the non-thinking LFM mode was not tested. It used fork build 11581 (commit 1a3309516), sampler temp 0.1, top-k 50, repeat penalty 1.05, `--reasoning on`, context and output cap 32768, at 253.0 s/test (mean per-case duration, 12,652.3 s total). The run started via the idle-gate bypass (`POLYGLOT_NOW`); other host load was not controlled. This is a 50-exercise screen, not a 225-exercise Polyglot score.

Ornith-1.5-35B-A3B abliterated ran GATE-50 on 2026-12-17 06:13:48 to 07:00:18 GMT (46m29s wall time) and passed 15/50 on the second attempt (30.0%; Wilson 95% 19.1–43.8%) and 5/50 on the first (10.0%). It is at the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses and timeouts were zero; context exhaustion occurred in 1 case (java/ocr-numbers, 1 event) and it failed. java/ocr-numbers' token-limit request was not counted (Aider's rough estimates are about 30.5k input and 23.0k output tokens, which overlap because the visible output was fed back, so the missing share is uncertain; the completion estimate is about 22% of the completion total), so token totals are lower bounds. 35 user-ask events were recorded in 10 of the 50 cases (C++ 26 events in 5/5, Java 6 in 3/10, JavaScript 2 in 1/11, Rust 1 in 1/7; none in Go or Python); the files do not show whether an ask cost a pass. Pass@2 by language was Python 4/8, C++ 2/5, Go 3/9, JavaScript 3/11, Java 2/10 and Rust 1/7; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), sampler temp 0.6, top-p 0.95, top-k 20, `--reasoning off`, context and output cap 32768, at 53.6 s/test (mean per-case duration, 2,682.3 s total). The run started through the scheduler's normal 1,800 s idle gate (load1 0.28 at the last check); other host load was not controlled. This is a 50-exercise screen, not a 225-exercise Polyglot score.

Ornith-1.5-35B-Uncensored ran GATE-50 on 2026-12-17 from 07:07:18 to 08:31:44 GMT (1h24m26s wall time) and passed 10/50 on the second attempt (20.0%; Wilson 95% 11.2–33.0%) and 4/50 on the first (8.0%). It is below the Stage 1 threshold of 15/50 and is not promoted. 47/50 cases were well-formed; 4 malformed responses were recorded across 3 cases (cpp/phone-number 2, java/rest-api 1, javascript/rest-api 1; all 3 failed); timeouts were zero; context exhaustion occurred in 3 cases (go/book-store, go/dnd-character and go/word-search; 3 events), all failed. In go/book-store and go/dnd-character the first request hit the token limit and its usage was not recorded (Aider estimated about 29.0–29.6k input and 27.8–28.3k output tokens each) and the second request was rejected before the model (33,128 and 33,144 tokens); go/word-search recorded 942/1,066 tokens for its first request and its limit-hitting second request was uncounted (Aider estimated about 31.4k input and 26.7k output tokens), so its token totals are lower bounds. 57 user-ask events were recorded in 17 of the 50 cases (C++ 33 events in 5/5, Go 7 in 5/9, Java 4 in 1/10, JavaScript 8 in 2/11, Python 4 in 3/8, Rust 1 in 1/7); the files do not show whether an ask cost a pass. Pass@2 by language was Python 4/8, Rust 3/7, C++ 1/5, Go 1/9, JavaScript 1/11 and Java 0/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 22 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), sampler temp 0.6, top-p 0.95, top-k 20, `--reasoning off`, context and output cap 32768, at 98.6 s/test (mean per-case duration from the result files, 4,928.6 s total). The run started via the idle-gate bypass (`POLYGLOT_NOW`); other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Gemma 4 26B-A4B QAT Uncensored ran GATE-50 on 2026-12-17 from 10:02:18 to 11:35:34 GMT (1h33m16s wall time) and passed 17/50 on the second attempt (34.0%; Wilson 95% 22.4–47.8%) and 7/50 on the first (14.0%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses and timeouts were zero; context exhaustion occurred in 3 cases (cpp/yacht, java/ocr-numbers and python/simple-linked-list; 3 events), all failed. cpp/yacht recorded 1,510/1,075 tokens for its first request and its limit-hitting second request was uncounted (Aider estimated about 30.1k input and 27.0k output tokens); java/ocr-numbers and python/simple-linked-list recorded no token usage (Aider estimated about 29.2–29.3k input and 26.7–28.3k output tokens for the limit-hitting first request; the second request was rejected before the model at 34,696 and 36,200 tokens), so its token totals are lower bounds (Aider also logged a further request rejected before the model at 50,737 tokens in cpp/yacht). 36 user-ask events were recorded in 13 of the 50 cases (C++ 27 events in 5/5, Java 5 in 4/10, Python 3 in 3/8, Rust 1 in 1/7; none in Go or JavaScript); the files do not show whether an ask cost a pass. Pass@2 by language was JavaScript 5/11, Go 4/9, Python 3/8, Rust 2/7, C++ 2/5 and Java 1/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; Gemma 4's thinking mode was not tested. It used fork build 11581 (commit 1a3309516), sampler temp 1.0, top-p 0.95, top-k 64, `--reasoning off`, context and output cap 32768, at 109.9 s/test (mean per-case duration from the result files, 5,496.9 s total). The run started via the idle-gate bypass (`POLYGLOT_NOW`); other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Huihui Gemma 4 26B-A4B abliterated ran GATE-50 on 2026-12-17 from 12:20:05 to 15:30:09 GMT (3h10m03s wall time) and passed 10/50 on the second attempt (20.0%; Wilson 95% 11.2–33.0%) and 3/50 on the first (6.0%). It is below the Stage 1 threshold of 15/50 and is not promoted. 50/50 cases were well-formed; malformed responses were zero; java/simple-linked-list timed out twice and failed; context exhaustion occurred in 15 cases (15 events), all failed. Ten of those cases recorded no token usage (Aider estimated about 28.8–30.3k input and 26.2–29.4k output tokens for the limit-hitting first request; the second request was rejected before the model at 32,890–36,199 tokens); in the other five (cpp/linked-list, java/rational-numbers, java/transpose, javascript/forth and python/beer-song) the first request was counted and the limit-hitting second request was uncounted (Aider estimated about 27.4–29.9k input and 13.5–23.0k output tokens). Aider's rough estimates for the uncounted requests sum to about 433k input and 371k output tokens (about 94% of the recorded prompt total and 253% of the recorded completion total, possibly overlapping), so token totals are lower bounds. 47 user-ask events were recorded in 23 of the 50 cases (C++ 26 events in 5/5, Java 10 in 7/10, Go 4 in 4/9, Python 3 in 3/8, JavaScript 2 in 2/11, Rust 2 in 2/7); the files do not show whether an ask cost a pass. Pass@2 by language was Go 4/9, JavaScript 3/11, Rust 2/7, Python 1/8, C++ 0/5 and Java 0/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 22 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), sampler temp 1.0, top-p 0.95, top-k 64, `--reasoning off`, context and output cap 32768, at 218.8 s/test (mean per-case duration from the result files, 10,938.5 s total). The run started through the scheduler's normal 1,800 s idle gate (load1 0.64 at the last check); other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE ran GATE-50 on 2026-12-17 from 16:49:42 to 17:36:08 GMT (46m25s wall time) and passed 22/50 on the second attempt (44.0%; Wilson 95% 31.2–57.7%) and 9/50 on the first (18.0%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses and context exhaustion were zero; javascript/react timed out once and failed; all processed requests' tokens are counted. 23 user-ask events were recorded in 8 of the 50 cases (C++ 17 events in 5/5, Rust 3 in 1/7, Go 2 in 1/9, Java 1 in 1/10; none in JavaScript or Python); the files do not show whether an ask cost a pass. Pass@2 by language was C++ 5/5, Go 4/9, JavaScript 4/11, Python 4/8, Java 3/10 and Rust 2/7; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 26 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), sampler temp 0.6, top-p 0.95, top-k 20, `--reasoning off`, context and output cap 32768, at 49.0 s/test (mean per-case duration from the result files, 2,449.3 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Huihui Qwen3.6-35B-A3B abliterated ran GATE-50 on 2026-12-17 from 18:23:39 to 19:13:35 GMT (49m56s wall time) and passed 25/50 on the second attempt (50.0%; Wilson 95% 36.6–63.4%) and 12/50 on the first (24.0%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses were zero; rust/book-store timed out once and failed; Aider's context-exhaustion counter was zero. In cpp/grade-school the second-attempt request was rejected before reaching the model because the fed-back compiler output exceeded the 32,768 context (124,009 tokens); the case failed, Aider's counter recorded 0, and tokens are not undercounted because the server never processed that request. 43 user-ask events were recorded in 8 of the 50 cases (C++ 35 events in 5/5, JavaScript 7 in 2/11, Rust 1 in 1/7; none in Go, Java or Python); the files do not show whether an ask cost a pass. Pass@2 by language was C++ 4/5, Python 6/8, JavaScript 5/11, Go 4/9, Java 4/10 and Rust 2/7; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 27 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), sampler temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--jinja --reasoning off`, context and output cap 32768, at 53.7 s/test (mean per-case duration from the result files, 2,687.5 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Qwen3.8-Flash-Next abliterated ran GATE-50 on 2026-12-17 from 19:16:05 to 21:20:14 GMT (2h04m08s wall time) and passed 40/50 on the second attempt (80.0%; Wilson 95% 67.0–88.8%) and 23/50 on the first (46.0%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses and timeouts were zero; Aider's context-exhaustion counter was zero. In cpp/grade-school the second-attempt request was rejected before reaching the model because the fed-back compiler output exceeded the 32,768 context (132,716 tokens); the case failed, Aider's counter recorded 0 (1 error output), and tokens are not undercounted because the server never processed that request. 42 user-ask events were recorded in 8 of the 50 cases (C++ 39 events in 5/5, Java 1 in 1/10, JavaScript 1 in 1/11, Rust 1 in 1/7; none in Go or Python); the files do not show whether an ask cost a pass. Pass@2 by language was Python 8/8, Go 8/9, JavaScript 9/11, C++ 4/5, Rust 5/7 and Java 6/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 22 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), sampler temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--reasoning off --load-mode mmap --lazy-mode auto`, context and output cap 32768, at 143.2 s/test (mean per-case duration from the result files, 7,159.3 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Qwen4-35B-A3B abliterated ran GATE-50 on 2026-12-17 from 21:29:55 to 22:34:45 GMT (1h04m49s wall time; an earlier 21:28:15 attempt was aborted 34 s later by a queue restart before producing results, and the run restarted via `POLYGLOT_NOW`). It passed 15/50 on the second attempt (30.0%; Wilson 95% 19.1–43.8%) and 4/50 on the first (8.0%). It is at the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses, timeouts, context exhaustion and error outputs were zero, and tokens cover all processed requests. 34 user-ask events were recorded in 6 of the 50 cases (C++ 33 events in 5/5, Java 1 in 1/10; none elsewhere); the files do not show whether an ask cost a pass. Pass@2 by language was Python 4/8, C++ 2/5, Rust 2/7, JavaScript 3/11, Go 2/9 and Java 2/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used upstream llama.cpp build 1461 (commit 8ebee8b1), sampler temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--jinja --reasoning off --reasoning-effort off`, context and output cap 32768, at 74.0 s/test (mean per-case duration from the result files, 3,699.4 s total). The run started via the idle-gate bypass (`POLYGLOT_NOW`) after the aborted first attempt; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Swift-1.5 Qwen3.8 Flash-Next Heretic ran GATE-50 on 2026-12-18 from 00:04:25 to 01:50:07 GMT (1h45m41s wall time). It passed 26/50 on the second attempt (52.0%; Wilson 95% 38.5–65.2%) and 10/50 on the first (20.0%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses and context exhaustion were zero; javascript/forth timed out twice and failed, and tokens cover all processed requests. 37 user-ask events were recorded in 9 of the 50 cases (C++ 31 events in 5/5, Python 3 in 1/8, Go 1 in 1/9, Java 1 in 1/10, Rust 1 in 1/7; none in JavaScript); the files do not show whether an ask cost a pass. Pass@2 by language was C++ 4/5, Go 6/9, Python 5/8, Rust 4/7, Java 4/10 and JavaScript 3/11; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 27 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), sampler temp 0.7, top-p 0.95, `--jinja --load-mode mmap --lazy-mode auto --reasoning off`, context and output cap 32768, at 115.3 s/test (mean per-case duration from the result files, 5,763.5 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Mellum2.1-12B-A2.5B Thinking ran GATE-50 on 2026-12-18 from 04:02:56 to 05:40:19 GMT (1h37m22s wall time). It passed 5/50 on the second attempt (10.0%; Wilson 95% 4.3–21.4%) and 1/50 on the first (2.0%). It is below the Stage 1 threshold of 15/50 and is not promoted. 43/50 cases were well-formed; 7 cases recorded 14 malformed responses (cpp/allergies 8; cpp/grade-school, cpp/linked-list, cpp/phone-number, cpp/yacht, go/say and java/rest-api 1 each), with go/say passing on the second attempt and the other six failing. java/variable-length-quantity timed out twice and failed. Context exhaustion was recorded as 0; java/zipper's second request was rejected before the model at 55,688 tokens, and tokens are not undercounted for processed requests. 15 error outputs were recorded in 8 cases (the 14 malformed responses plus the java/zipper rejection). 175 user-ask events were recorded in 21 of the 50 cases (C++ 20 events in 4/5, Go 17 in 3/9, Java 69 in 5/10, JavaScript 56 in 4/11, Python 3 in 2/8, Rust 10 in 3/7); the files do not show whether an ask cost a pass. Pass@2 by language was Go 2/9, Rust 1/7, Java 1/10, JavaScript 1/11, Python 0/8 and C++ 0/5; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 17 percentage points. This is one run at one sampler setting; `--reasoning off` was set, but the model emitted visible reasoning ending in `</think>` in 28 of the 50 cases (36 closing tags), so its completion tokens include that reasoning text and are not comparable with the reasoning-off rows, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), no explicit sampler flags (server defaults), `--jinja --spec-type none --reasoning off`, context and output cap 32768, at 107.4 s/test (mean per-case duration from the result files, 5,369.7 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

gpt-oss-20b ran GATE-50 on 2026-12-18 from 05:40:19 to 08:11:53 GMT (2h31m33s wall time). It passed 21/50 on the second attempt (42.0%; Wilson 95% 29.4–55.8%) and 8/50 on the first (16.0%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses and timeouts were zero. Context exhaustion was recorded in 4 cases (cpp/allergies, java/rational-numbers, javascript/forth and python/grep), with 4 error outputs, one per case; in each the next request was rejected before the model, cpp/allergies passed on its second attempt and the other three failed, and Aider estimates the uncounted input at 4,308–14,797 tokens and output at about 0, so tokens are not undercounted for processed requests. 20 user-ask events were recorded in 10 of the 50 cases (C++ 15 events in 5/5, Java 3 in 3/10, JavaScript 1 in 1/11, Python 1 in 1/8; none in Go or Rust); the files do not show whether an ask cost a pass. Pass@2 by language was Go 7/9, C++ 3/5, Python 3/8, JavaScript 4/11, Rust 2/7 and Java 2/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 26 percentage points. This is one run at one sampler setting with reasoning auto (gpt-oss harmony), and training-data overlap is unchecked; completion tokens include reasoning tokens and are not comparable with the reasoning-off rows. It used fork build 11581 (commit 1a3309516), no explicit sampler flags (server defaults), `--spec-type none --reasoning auto`, context and output cap 32768, at 179.3 s/test (mean per-case duration from the result files, 8,966.3 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Air-26B-A4B ran GATE-50 on 2026-12-18 from 08:11:53 to 09:55:17 GMT (1h43m24s wall time). It passed 19/50 on the second attempt (38.0%; Wilson 95% 25.9–51.8%) and 7/50 on the first (14.0%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses, timeouts, context exhaustion and error outputs were zero, and tokens cover all processed requests. 70 user-ask events were recorded in 15 of the 50 cases (C++ 41 events in 5/5, Java 16 in 5/10, JavaScript 7 in 1/11, Python 5 in 3/8, Rust 1 in 1/7; none in Go); the files do not show whether an ask cost a pass. Pass@2 by language was C++ 3/5, Go 4/9, Rust 3/7, Python 3/8, JavaScript 4/11 and Java 2/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 26 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It is Google's `gemma-4-26B-A4B-it` base weights re-quantized by webAI's Air method in mixed form (Q8_0 attention and embeddings, IQ4_NL/IQ3_S experts; effective 4.27 bpw; the file's own `general.file_type` reads 7/Q8_0 and understates the compression), the same base weights as the Gemma 4 26B-A4B QAT row but a different quant; the repository carries a non-commercial term (recorded in `16gb-vram.md` §15). It used fork build 11581 (commit 1a3309516), sampler temp 1.0, top-p 0.95, top-k 64, `-b 4096 -ub 2048 --spec-type none --reasoning off`, context and output cap 32768, at 121.7 s/test (mean per-case duration from the result files, 6,086.4 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

MiniCPM5-15B-A2.5B ran GATE-50 on 2026-12-18 from 09:55:17 to 11:48:01 GMT (1h52m43s wall time). It passed 7/50 on the second attempt (14.0%; Wilson 95% 7.0–26.2%) and 2/50 on the first (4.0%). It is below the Stage 1 threshold of 15/50 and is not promoted. 40/50 cases were well-formed; 10 cases recorded 27 malformed responses: cpp/allergies 2, cpp/grade-school 1, cpp/linked-list 8, cpp/phone-number 2, java/ocr-numbers 4, java/rest-api 2, java/zipper 1, javascript/resistor-color-trio 1, rust/dot-dsl 4 and rust/ocr-numbers 2; cpp/allergies passed on the second attempt and the other nine failed; timeouts were zero; context exhaustion occurred in 8 cases (8 events), all failed; 40 error outputs were recorded in 18 cases. Five of the exhausted cases recorded no token usage and a later request was rejected before the model (go/kindergarten-garden 32,886 tokens; go/two-bucket 33,168; java/transpose 33,741; rust/scale-generator 34,124; rust/two-bucket 34,387); the other three (java/rational-numbers, java/variable-length-quantity and javascript/forth) recorded one request and their token-limit request was uncounted (Aider estimates about 31,995/27,141, 31,768/26,565 and 31,478/16,813 input/output tokens), so token totals are lower bounds. Aider's logs also estimate uncounted limit-hitting requests in the five zero-usage cases (about 31.1–32.4k input and 29.8–31.7k output tokens each); with the three cases already listed, about 254k input and 223k output tokens are missing (roughly 26% of the recorded prompt total and 65% of the recorded completion total). `--reasoning off` was set, but the model emitted visible reasoning ending in `</think>` in 28 of the 50 cases (38 closing tags), so its completion tokens include that reasoning text and are not comparable with the reasoning-off rows. 109 user-ask events were recorded in 28 of the 50 cases (C++ 27 events in 4/5, Go 5 in 5/9, Java 17 in 6/10, JavaScript 22 in 5/11, Python 4 in 3/8, Rust 34 in 5/7); the files do not show whether an ask cost a pass. Pass@2 by language was Go 3/9, C++ 1/5, JavaScript 2/11, Python 1/8, Java 0/10 and Rust 0/7; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 19 percentage points. This is one run at one sampler setting, and training-data overlap is unchecked. It used upstream llama.cpp build 1461 (commit 8ebee8b1), no explicit sampler flags (server defaults), `--jinja -t 8 --spec-type none --reasoning off`, context and output cap 32768, at 133.1 s/test (mean per-case duration from the result files, 6,653.0 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Ornith-1.5-122B (UD-Q4_K_XL) ran GATE-50 on 2026-12-18 from 12:45:30 to 14:31:53 GMT (1h46m23s wall time). It passed 17/50 on the first attempt (34.0%) and 31/50 on the second (62.0%; Wilson 95% 48.2–74.1%). It is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses, timeouts, context exhaustion and error outputs were zero. `--reasoning off` was set, but the chat history contains visible reasoning ending in `</think>` in 1 of the 50 cases (go/say); its completion tokens include that text. 47 user-ask events were recorded in 12 of the 50 cases (C++ 25 events in 5/5, Go 15 in 1/9, Java 3 in 3/10, JavaScript 2 in 1/11, Python 1 in 1/8, Rust 1 in 1/7); the files do not show whether an ask cost a pass. Pass@2 by language was Python 7/8, C++ 4/5, JavaScript 7/11, Rust 4/7, Go 5/9 and Java 4/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 26 percentage points. This is one run at one sampler setting with reasoning off except for the one visible-reasoning case, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), sampler temp 0.6, top-p 0.95, top-k 20, `--jinja --spec-type none --reasoning off`, context and output cap 32768, at 121.9 s/test (mean per-case duration from the result files, 6,093.3 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE (IQ4_XS) ran STAGE2-100 on 2026-12-18 from 14:31:53 to 16:20:50 GMT (1h48m56s wall time). It passed 10/100 on the first attempt (10.0%) and 36/100 on the second (36.0%; Wilson 95% 27.3–45.8%). It is above the Stage 2 threshold of 32/100 and advances to Stage 3 FULL 225 (now complete: 78/225, 34.7%; see the FULL-225 paragraph below). 100/100 cases were well-formed; malformed responses were zero; javascript/react timed out once and failed; context exhaustion occurred in 3 cases (go/pov, go/react and python/paasio; 3 events), all failed; 5 error outputs were recorded in 3 cases. go/pov and go/react recorded no token usage and their next requests were rejected before the model (33,097 and 32,930 tokens); python/paasio recorded 1,169/627 tokens and its token-limit request was uncounted (Aider estimated about 30,654 input and 16,439 output tokens), so token totals are lower bounds; Aider's logs also estimate the uncounted limit-hitting requests in go/pov and go/react at about 29.8k/28.3k and 29.6k/28.7k input/output tokens, so with python/paasio about 90k input and 73k output tokens are missing (roughly 9% of the recorded prompt total and 41% of the recorded completion total). 66 user-ask events were recorded in 22 of the 100 cases (C++ 51 events in 10/10, Go 4 in 3/18, Java 3 in 3/20, JavaScript 4 in 2/22, Python 2 in 2/16, Rust 2 in 2/14); the files do not show whether an ask cost a pass. Pass@2 by language was C++ 7/10, Python 9/16, Go 7/18, Rust 5/14, Java 4/20 and JavaScript 4/22; those cells hold 10–22 cases and do not support language-level conclusions, and the overall interval spans about 19 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), the same sampler as the gate (temp 0.6, top-p 0.95, top-k 20, `--reasoning off`), context and output cap 32768, at 61.1 s/test (mean per-case duration from the result files, 6,106.7 s total). STAGE2-100 includes the 50 GATE-50 exercises plus STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 21/50, against 22/50 in the separate GATE-50 run, and it passed 15/50 of STAGE2-MORE-50; the two runs disagree on 7 of the 50 shared exercises (3 passed only in this run, 4 only in the gate run), so they are not independent replicates. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 100-exercise stage screen, not a 225-exercise Polyglot score.

Qwen3.8-Flash-Next abliterated (IQ3_S) ran STAGE2-100 on 2026-12-20 from 17:14:29 to 21:50:43 GMT (4h36m14s wall time from the scheduler records). It passed 36/100 cases on the first attempt (36.0%) and 74/100 by the second (74.0%, Wilson 95% 64.6–81.6%), above the Stage 2 threshold of 32/100; it passes Stage 2 and advances to Stage 3 FULL 225, not yet run. 100/100 cases produced well-formed edits; malformed responses, syntax errors, indentation errors, test timeouts and context exhaustion were zero; 1 error output was recorded in cpp/grade-school, whose second-attempt request was rejected before the model because the fed-back test output exceeded the 32,768 context (133,827 tokens) and which failed; Aider's exhaustion counter recorded 0 and tokens are not undercounted because the server never processed that request. 121 user-ask events were recorded in 15 of the 100 cases (C++ 98 events in 10/10 cases, Java 5 in 2/20, JavaScript 17 in 2/22, Rust 1 in 1/14; none in Go or Python); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was JavaScript 16/22, Python 15/16, Java 14/20, Go 12/18, Rust 10/14 and C++ 7/10. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 17 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The run used the halo-box fork build 11581 (commit 1a3309516), the same sampler as the gate (temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--reasoning off --load-mode mmap --lazy-mode auto`), context and output cap 32768, at 161.7 s/test (mean per-case duration from the result files, 16,168.1 s total). STAGE2-100 includes the GATE-50 and STAGE2-MORE-50 exercises: on the 50 shared GATE-50 exercises this run passed 40/50, the same set the separate GATE-50 run passed (both passed 40, neither passed 10, and the runs disagreed on 0 of the 50); it passed 34/50 of STAGE2-MORE-50. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-20-17-16-22--qwen38fn-abl-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-20-17-16-22--qwen38fn-abl-stage2-100` (in `data/polyglot.json`); the GGUF is `Qwen3.8-Flash-Next-GSQ-RCO-abliterated-IQ3_S-00001-of-00002.gguf` and its shard 2 (55,063,448,064 and 28,800,138,432 bytes; SHA-256 `40f369eca301ec6ea318dbb671b3132c26a2f0b89aa5458a7051b33215ee296c` and `316b46f3a2dbd68c900f43136ab9449f9dcc3725dfd8c794847c204bc161e113`), recorded in `provenance.json` as not verified (repository null, license null); the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Ornith-1.5-122B (UD-Q4_K_XL) ran STAGE2-100 on 2026-12-20 from 23:13:46 to 2026-12-21 03:01:08 GMT (3h47m22s wall time from the scheduler records). It passed 25/100 cases on the first attempt (25.0%) and 56/100 by the second (56.0%, Wilson 95% 46.2–65.3%), above the Stage 2 threshold of 32/100; it passes Stage 2 and advances to Stage 3 FULL 225, not yet run. 99/100 cases produced well-formed edits; 1 malformed response was recorded in cpp/grade-school (which failed, 1 error output); test timeouts and context exhaustion were zero. `--reasoning off` was set, but the chat history contains visible reasoning ending in `</think>` in 6 of the 100 cases (cpp/grade-school, go/dominoes, go/say, javascript/ledger, rust/forth and rust/react; 6 tags); their completion tokens include that reasoning text and are not comparable with clean reasoning-off rows (51,233 of the 199,354 completion tokens, 25.7%, are in those 6 cases; go/say passed on the first attempt, go/dominoes passed on the second and the other four failed). 120 user-ask events were recorded in 22 of the 100 cases (C++ 46 events in 10/10 cases, Rust 38 in 3/14, Go 21 in 2/18, JavaScript 9 in 2/22, Java 5 in 4/20, Python 1 in 1/16); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was JavaScript 13/22, Python 12/16, Go 8/18, Java 8/20, Rust 8/14 and C++ 7/10. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 19 percentage points. This is one run at one sampler setting with reasoning off except for the six visible-reasoning cases, and training-data overlap is unchecked. It used the halo-box fork build 11581 (commit 1a3309516), sampler temp 0.6, top-p 0.95, top-k 20, `--jinja --spec-type none --reasoning off --metrics`, context and output cap 32768, at 133.2 s/test (mean per-case duration from the result files, 13,319.0 s total; median 99.3 s). STAGE2-100 includes the GATE-50 and STAGE2-MORE-50 exercises: on the 50 shared GATE-50 exercises this run passed 30/50 against 31/50 in the separate GATE-50 run (both 28, only this run 2, only the gate 3, neither 17; the runs disagreed on 5/50; exact McNemar p = 1.0), and it passed 26/50 of STAGE2-MORE-50; the runs are not independent replicates. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-20-23-15-24--ornith122b-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-20-23-15-24--ornith122b-stage2-100` (in `data/polyglot.json`); the model is the three-shard `UD-Q4_K_XL/Ornith-1.5-122B-UD-Q4_K_XL-0000{1,2,3}-of-00003.gguf` set: shard 1 10,942,929 bytes SHA-256 `7159d31a6a6ce5528500b490880383844c3c9b21fcdaad94e66c9e65233ff359`, shard 2 49,971,099,680 bytes SHA-256 `e66952128394bb4c75554c7e10a12a8b63dd1c7f049d876a02885a946e30c1c3`, shard 3 29,731,729,056 bytes SHA-256 `21325ec18a9e3210eeffada0fc327a25a79171918f1d04f8f0a06b61866ac9ba` (total 79,713,771,665 bytes); all three verified against the upstream LFS oids in `~/llama-local/provenance.json` (unsloth repository, MIT); the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Gemma 4 26B-A4B QAT Uncensored (HauhauCS Balanced, Q4_K_M) ran STAGE2-100 on 2026-12-21 from 03:01:08 to 05:57:51 GMT (2h56m43s wall time from the scheduler records). It passed 7/100 cases on the first attempt (7.0%) and 26/100 by the second (26.0%, Wilson 95% 18.4–35.4%), below the Stage 2 threshold of 32/100; it fails Stage 2 and is not promoted. 100/100 cases produced well-formed edits; malformed responses and test timeouts were zero; context exhaustion was recorded in 6 cases (6 events), all failed; 10 error outputs were recorded in the same 6 cases. Four of the exhausted cases (java/dominoes, python/pov, python/simple-linked-list and rust/react) recorded no token usage (Aider estimated about 28,447/27,633, 27,357/26,064, 29,305/26,746 and 26,128/24,300 input/output tokens for the limit-hitting requests; their next requests were rejected before the model at 34,659, 37,321, 36,200 and 34,967 tokens). java/custom-set recorded 1,200/864 tokens and javascript/grade-school recorded 1,164/543 tokens, and their token-limit requests were uncounted (Aider estimated about 28,706/25,753 and 30,141/28,181 input/output tokens). With those 6 uncounted requests, about 170k input and 159k output tokens are missing (roughly 15% of the recorded prompt total and 49% of the recorded completion total), so the token totals are lower bounds; Aider's estimates are approximate; each input+output pair exceeds the 32,768 context, so the missing shares are rough upper estimates. 91 user-ask events were recorded in 26 of the 100 cases (C++ 62 events in 10/10 cases, Java 18 in 7/20, Rust 5 in 3/14, Python 4 in 4/16, Go 1 in 1/18, JavaScript 1 in 1/22); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Go 8/18, C++ 5/10, JavaScript 5/22, Python 5/16, Rust 2/14 and Java 1/20. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 17 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. Gemma 4's thinking mode was not tested; a reasoning-on run may differ. It used the halo-box fork build 11581 (commit 1a3309516), sampler temp 1.0, top-p 0.95, top-k 64, `--reasoning off --metrics`, context and output cap 32768, at 104.0 s/test (mean per-case duration from the result files, 10,401.0 s total; median 55.3 s). STAGE2-100 includes the GATE-50 and STAGE2-MORE-50 exercises: on the 50 shared GATE-50 exercises this run passed 15/50 against 17/50 in the separate GATE-50 run (both 13, only this run 2, only the gate 4, neither 31; the runs disagreed on 6/50; exact McNemar p ≈ 0.69), and it passed 11/50 of STAGE2-MORE-50; the runs are not independent replicates. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-21-03-01-32--gemma4-uncen-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-21-03-01-32--gemma4-uncen-stage2-100` (in `data/polyglot.json`); the GGUF is `Gemma4-26B-A4B-QAT-Uncensored-HauhauCS-Balanced-Q4_K_M.gguf`, 16,796,015,520 bytes, SHA-256 `3c13133469e431312fffb8b1d9c85ae42199e6bb5746ea1da84e8ddf2097d73c`, verified against the upstream LFS oid in `~/llama-local/provenance.json` (HauhauCS repository, gemma licence); the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Qwen3.8-35B-A3B-Distill (Q4_K_M) ran STAGE2-100 on 2026-12-21 from 09:41:51 to 10:52:45 GMT (1h10m53s wall time from the scheduler records). It passed 24/100 cases on the first attempt (24.0%) and 47/100 by the second (47.0%, Wilson 95% 37.5–56.7%), above the Stage 2 threshold of 32/100; it passes Stage 2 and advances to Stage 3 FULL 225, not yet run. 100/100 cases produced well-formed edits; malformed responses were zero; go/two-bucket timed out twice and failed; context exhaustion was recorded in 2 cases (java/rest-api and java/zipper; 2 events), both failed, and 5 error outputs were recorded in 3 cases (cpp/grade-school 1, java/rest-api 2, java/zipper 2). java/rest-api recorded no token usage and its next request was rejected before the model at 33,607 tokens; its token-limit request was uncounted (Aider estimated about 28,697 input and 27,223 output tokens). java/zipper recorded no token usage and its next request was rejected before the model at 33,841 tokens; its token-limit request was uncounted (Aider estimated about 31,368 input and 30,249 output tokens). cpp/grade-school failed after its second-attempt request was rejected before the model at 119,552 tokens (Aider's exhaustion counter recorded 0; 1 error output; tokens are not undercounted for processed requests). With those two uncounted limit-hitting requests, about 60k input and 57k output tokens are missing (roughly 7% of the recorded prompt total and 43% of the recorded completion total), so token totals are lower bounds; Aider's estimates are approximate and each input+output pair exceeds the 32,768 context, so the missing shares are rough upper estimates. 49 user-ask events were recorded in 12 of the 100 cases (C++ 47 events in 10/10 cases, Java 2 in 2/20; none in Go, JavaScript, Python or Rust); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was JavaScript 11/22, Java 11/20, C++ 7/10, Go 7/18, Python 7/16 and Rust 4/14. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 19 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The run used the halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the gate (no explicit sampler flags, server defaults, `--spec-type none --reasoning off --metrics`), context and output cap 32768, at 36.8 s/test (mean per-case duration from the result files, 3,680.9 s total; median 23.9 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 25/50, against 24/50 in the separate GATE-50 run (both passed 24, only this run 1, only the gate run 0, neither passed 25; exact McNemar p = 1.0), and it passed 22/50 of STAGE2-MORE-50; the two runs disagree on 1 of the 50 shared exercises and are not independent replicates. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-21-09-42-35--qwen38-35b-distill-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-21-09-42-35--qwen38-35b-distill-stage2-100` (in `data/polyglot.json`); the GGUF is `Qwen3.8-35B-A3B-Distill-Q4_K_M.gguf`, 21,713,462,944 bytes, SHA-256 `196103269085bc54c9b8f49ed21e9f53e1b56b465e8b796c6d8e31e06f63cfa5`, verified against the upstream LFS oid in `~/llama-local/provenance.json` (empero-ai repository, Apache-2.0; the local file matches the repository's `Qwen3.8-35B-A3B-Q4_K_M.gguf`, renamed); Empero's card describes it as a distillation of the Qwen3.8 models into the Qwen3.6-35B-A3B mixture-of-experts architecture, not the same architecture as Qwen3.8-Flash-Next; the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Air-26B-A4B (Air mixed) ran STAGE2-100 on 2026-12-21 from 10:52:45 to 13:46:52 GMT (2h54m07s wall time from the scheduler records). It passed 12/100 cases on the first attempt (12.0%) and 30/100 by the second (30.0%, Wilson 95% 21.9–39.6%), below the Stage 2 threshold of 32/100; it fails Stage 2 and is not promoted. 100/100 cases produced well-formed edits; malformed responses, test timeouts, context exhaustion and error outputs were zero, and tokens cover all processed requests. 111 user-ask events were recorded in 28 of the 100 cases (C++ 76 events in 10/10 cases, Java 21 in 8/20, JavaScript 6 in 5/22, Python 6 in 3/16, Go 1 in 1/18, Rust 1 in 1/14); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Go 10/18, Python 8/16, C++ 4/10, JavaScript 3/22, Rust 3/14 and Java 2/20. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 18 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The model is Google's `gemma-4-26B-A4B-it` base weights re-quantized by webAI's Air method in mixed form (Q8_0 attention and embeddings, IQ4_NL/IQ3_S experts; effective 4.27 bpw; the file's own `general.file_type` reads 7/Q8_0 and understates the compression), the same base weights as the Gemma 4 26B-A4B QAT row but a different quant; the repository carries a non-commercial term (recorded in `16gb-vram.md` §15). It used the halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the gate (sampler temp 1.0, top-p 0.95, top-k 64, `-b 4096 -ub 2048 --spec-type none --reasoning off --metrics`), context and output cap 32768, at 102.4 s/test (mean per-case duration from the result files, 10,245.0 s total; median 69.8 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 16/50, against 19/50 in the separate GATE-50 run (both passed 15, only this run 1, only the gate run 4, neither passed 30; exact McNemar p ≈ 0.38), and it passed 14/50 of STAGE2-MORE-50; the two runs disagree on 5 of the 50 shared exercises and are not independent replicates. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-21-10-53-01--air26b-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-21-10-53-01--air26b-stage2-100` (in `data/polyglot.json`); the GGUF is `Air-26B-A4B.gguf`, 13,470,299,232 bytes, SHA-256 `aa8c7dcf49dc76bbf522b323857f8a7874eb941d3fdac3bba2dcbe4f9fd4782e`; the local SHA-256 matches the `webAI-Official/Air-26B-A4B-gguf` LFS object id (checked against the Hugging Face API on 2026-12-18), while `~/llama-local/provenance.json` has no entry for it; the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Qwen4-35B-A3B (Q4_K_M) ran STAGE2-100 on 2026-12-21 from 13:46:52 to 15:49:03 GMT (2h02m10s wall time from the scheduler records). It passed 6/100 cases on the first attempt (6.0%) and 25/100 by the second (25.0%, Wilson 95% 17.5–34.3%), below the Stage 2 threshold of 32/100; it fails Stage 2 and is not promoted. 98/100 cases produced well-formed edits; 3 malformed responses were recorded across 2 cases (cpp/all-your-base 2 responses; cpp/allergies 1), both cases failed and recorded 3 error outputs in total; test timeouts, context exhaustion and other error outputs were zero, and tokens cover all processed requests. 55 user-ask events were recorded in 12 of the 100 cases (C++ 51 events in 9/10 cases, Java 3 in 2/20, Go 1 in 1/18; none in JavaScript, Python or Rust); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Go 6/18, JavaScript 5/22, Python 5/16, C++ 3/10, Java 3/20 and Rust 3/14. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 17 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The run used upstream llama.cpp build 1461 (commit 8ebee8b1), the same sampler, quant and upstream build as the gate (temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--jinja --reasoning off --reasoning-effort off`), with `--metrics` added for this run (server metrics only; no effect on sampling), context and output cap 32768, at 70.8 s/test (mean per-case duration from the result files, 7,082.8 s total; median 56.3 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 14/50, against 20/50 in the separate GATE-50 run (both passed 10, only this run 4, only the gate run 10, neither passed 26; exact McNemar p ≈ 0.18), and it passed 11/50 of STAGE2-MORE-50; the two runs disagree on 14 of the 50 shared exercises and are not independent replicates. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-21-13-47-09--qwen4-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-21-13-47-09--qwen4-stage2-100` (in `data/polyglot.json`); the model is the three-shard `Qwen4-35B-A3B-Q4_K_M` set: shard 1 10,948,032 bytes SHA-256 `3541f3a49fa532033534566924d059f408365636fb0bb7e43743e3a1868e972c`, shard 2 27,989,660,224 bytes SHA-256 `5adee87dac6970b651dae0221d822f8ffbe99f3dbd49b9f654c750ae091a0634`, shard 3 4,897,230,240 bytes SHA-256 `70d8ede707bb6c36bdd91c3d728b76378e61a991177cdcc7b65bee70dde5f5e7` (total 32,897,838,496 bytes); all three are verified against the upstream LFS oids in `~/llama-local/provenance.json` (ggml-org repository, Apache-2.0); the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Ornith-1.5-35B-A3B abliterated (IQ3_M) ran STAGE2-100 on 2026-12-21 from 15:49:03 to 17:20:25 GMT (1h31m22s wall time from the scheduler records). It passed 11/100 cases on the first attempt (11.0%) and 30/100 by the second (30.0%, Wilson 95% 21.9–39.6%), below the Stage 2 threshold of 32/100; it fails Stage 2 and is not promoted. 100/100 cases produced well-formed edits; malformed responses, syntax errors, indentation errors and test timeouts were zero; context exhaustion was recorded in 3 cases (javascript/react, python/paasio and rust/doubly-linked-list; 3 events), all failed, and 4 error outputs were recorded in those same 3 cases. javascript/react recorded 1,103/628 tokens and python/paasio recorded 1,169/755 tokens, and their token-limit requests were uncounted (Aider reported input estimates of about 28,726 and 30,624 tokens and output estimates of about 24,888 and 15,915 tokens); rust/doubly-linked-list recorded no token usage, its token-limit request was uncounted (Aider reported an input estimate of about 31,200 tokens and an output estimate of about 29,302 tokens), and its next request was rejected before the model at 33,969 tokens. Aider computes its input estimate on the message list after the partial assistant reply has been appended, so the estimate includes the fed-back output; subtracting the output estimate leaves about 3.8k, 14.7k and 1.9k missing prompt tokens respectively (about 20k total, roughly 2% of the recorded prompt total), while the missing completion is about 70k tokens (roughly 40% of the recorded completion total; at the 32,768 context it could be as large as about 78k / 44%), so token totals are lower bounds and both estimates are approximate. 63 user-ask events were recorded in 19 of the 100 cases (C++ 50 events in 10/10 cases, Java 5 in 2/20, JavaScript 3 in 2/22, Python 2 in 2/16, Rust 2 in 2/14, Go 1 in 1/18); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 9/16, Java 7/20, JavaScript 5/22, Go 4/18, C++ 3/10 and Rust 2/14. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 18 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The run used the halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the gate (temp 0.6, top-p 0.95, top-k 20, `--reasoning off`), with `--metrics` added for this run (server metrics only; no effect on sampling), context and output cap 32768, at 52.8 s/test (mean per-case duration from the result files, 5,283.1 s total; median 32.9 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 16/50, against 15/50 in the separate GATE-50 run (both passed 13, only this run 3, only the gate run 2, neither passed 32; exact McNemar p = 1.0), and it passed 14/50 of STAGE2-MORE-50; they share these 50 exercises and sampling settings, so they are not independent samples, and they disagree on 5 of the 50 shared exercises (3 only this run, 2 only in the gate run), a direct read of run-to-run variation at temperature 0.6. This is a 100-exercise stage screen, not a 225-exercise Polyglot score.

gpt-oss-20b (MXFP4) ran STAGE2-100 on 2026-12-21 from 18:42:29 to 2026-12-22 00:00:53 GMT (5h18m24s wall time from the scheduler records). It passed 16/100 cases on the first attempt (16.0%) and 39/100 by the second (39.0%, Wilson 95% 30.0–48.8%), above the Stage 2 threshold of 32/100; it passes Stage 2 and advances to Stage 3 FULL 225, not yet run. 99/100 cases produced well-formed edits; cpp/phone-number recorded 2 malformed responses and 3 error outputs and failed; 2 test timeouts were recorded in 2 cases (java/two-bucket and python/two-bucket, both failed); context exhaustion was recorded in 8 cases (8 events), all failed, with 10 error outputs across those 8 cases (cpp/phone-number 3, the other seven 1 each): cpp/complex-numbers, cpp/crypto-square, cpp/phone-number, go/sublist, java/rational-numbers, javascript/forth, javascript/rest-api and rust/macros. Each exhausted case's token-limit request was uncounted; Aider reported input estimates for the eight cases summing to 46,521 tokens and output estimates of about 0 (Aider computes its input estimate on the message list after the partial assistant reply has been appended), so about 46.5k prompt tokens are uncounted (roughly 6.4% of the 728,178 recorded prompt total). The ~0 output estimate is not the whole story: under --reasoning auto, llama-server emitted hidden harmony reasoning in reasoning_content (shown as THINKING in the runner log, not written to .aider.chat.history.md); the run's server log records 14 truncated turns at the 32,767-token context limit generating 374,668 tokens in total (12,267–30,908 each, hidden reasoning before visible content), so uncounted completion/reasoning tokens are substantial and the recorded 610,407 completion total is a strict lower bound, not a complete figure; both estimates are approximate. Reasoning was auto: recorded completion tokens include reasoning tokens, so they are not comparable with reasoning-off rows; no visible `</think>` closing tags appear in the chat histories because that reasoning is in reasoning_content, not the chat archive. 44 user-ask events were recorded in 18 of the 100 cases (C++ 35 events in 10/10 cases, Java 5 in 4/20, JavaScript 2 in 2/22, Rust 1 in 1/14, Go 1 in 1/18; none in Python); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 8/16, Java 4/20, JavaScript 10/22, Go 7/18, C++ 4/10 and Rust 6/14. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 19 percentage points. This is one run at one sampler setting with reasoning auto, and training-data overlap is unchecked. The run used the halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the gate (`--spec-type none --reasoning auto`), with `--metrics` added for this run (server metrics only; no effect on sampling), context and output cap 32768, at 185.2 s/test (mean per-case duration from the result files, 18,521.8 s total; median 100.8 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 23/50, against 21/50 in the separate GATE-50 run (both passed 17, only this run 6, only the gate run 4, neither passed 23; exact McNemar p = 0.7539), and it passed 16/50 of STAGE2-MORE-50; they share these 50 exercises and sampling settings, so they are not independent samples, and they disagree on 10 of the 50 shared exercises (6 only this run, 4 only in the gate run), a direct read of run-to-run variation at the same server-default sampling settings. This is a 100-exercise stage screen, not a 225-exercise Polyglot score. The run started via the operator start order (selected by operator); other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-21-18-42-46--gptoss20b-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-21-18-42-46--gptoss20b-stage2-100` (in `data/polyglot.json`); the GGUF is `gpt-oss-20b-MXFP4.gguf`, 12,109,566,624 bytes, SHA-256 `27cd6c432c7672cb812a92f611cf3ba7bbc35928262bb1e1253ff4ee6ae35901`; `~/llama-local/provenance.json` has no entry for this file, and the local SHA-256 matches the `ggml-org/gpt-oss-20b-GGUF` LFS object id (Hugging Face API check, 2026-12-18); the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Huihui Qwen3.6-35B-A3B abliterated (Q5_K) ran STAGE2-100 on 2026-12-22 from 16:21:15 to 18:02:06 GMT (1h40m51s wall time from the scheduler records). It passed 23/100 cases on the first attempt (23.0%) and 48/100 by the second (48.0%, Wilson 95% 38.5–57.7%), above the Stage 2 threshold of 32/100; it passes Stage 2 and advances to Stage 3 FULL 225, not yet run. 99/100 cases produced well-formed edits; 1 malformed response was recorded in rust/wordy (which failed, 1 error output); rust/book-store timed out once and failed; context exhaustion was 0; cpp/grade-school's second-attempt request was rejected before the model at 129,089 tokens (Aider's exhaustion counter recorded 0; 1 error output; the case failed; tokens are not undercounted for processed requests); 2 error outputs were recorded in 2 cases. 132 user-ask events were recorded in 20 of the 100 cases (C++ 88 events in 10/10 cases, Rust 25 in 4/14, Java 11 in 2/20, Go 5 in 1/18, JavaScript 2 in 2/22, Python 1 in 1/16); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was JavaScript 13/22, Python 11/16, Java 9/20, C++ 7/10, Go 4/18 and Rust 4/14. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 19 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The run used the halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as its gate row (temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--jinja --reasoning off --metrics`; `--metrics` added for this run), context and output cap 32768, at 56.5 s/test (mean per-case duration from the result files, 5,652.4 s total; median 44.3 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 23/50, against 25/50 in the separate GATE-50 run (both passed 22, only this run 1, only the gate run 3, neither passed 24; exact McNemar p ≈ 0.625), and it passed 25/50 of STAGE2-MORE-50. The runs disagree on some exercises and are not independent replicates. The run started through the scheduler's normal 1,800 s idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-22-16-21-39--huihui-qwen36-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-22-16-21-39--huihui-qwen36-stage2-100` (in `data/polyglot.json`); the GGUF is `Huihui-Qwen3.6-35B-A3B-abliterated-ggml-model-Q5_K.gguf`, 25,346,479,328 bytes, SHA-256 `01a919f50fdffb78713423f5883709808bc0672f257f5b9627c98181723fb45b`; there is no provenance entry for this model and the local hash is not upstream-checked; the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

MiniCPM-V-4.7 35B-A3B (Q6_K) ran STAGE2-100 on 2026-12-22 from 18:32:07 to 20:09:24 GMT (1h37m16s wall time from the scheduler records). It passed 13/100 cases on the first attempt (13.0%) and 35/100 by the second (35.0%, Wilson 95% 26.4–44.7%), above the Stage 2 threshold of 32/100; it passes Stage 2 and advances to Stage 3 FULL 225, not yet run. 100/100 cases produced well-formed edits; malformed responses, syntax errors, indentation errors, test timeouts, context exhaustion and error outputs were zero, and tokens cover all processed requests. 77 user-ask events were recorded in 22 of the 100 cases (C++ 57 events in 10/10 cases, Java 12 in 6/20, Python 3 in 1/16, Go 2 in 2/18, Rust 2 in 2/14, JavaScript 1 in 1/22); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 9/16, JavaScript 8/22, C++ 5/10, Rust 5/14, Java 4/20 and Go 4/18. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 18 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The model is OpenBMB's MiniCPM-V 4.7 35B-A3B (image-text-to-text; GGUF architecture `qwen35moe`, 256 experts, 8 used per token), served with its vision projector (`--mmproj`; the upstream `mmproj-model-f16.gguf`, renamed locally as `mmproj-MiniCPM-V-4.7-35B-A3B.gguf`, SHA-256 `bff3b688e14c300eca273092c37c50a0ddfcc2054e079af1a0480edeed5d20f1`) although Aider sends text-only prompts. The run used the upstream-master-bolt llama.cpp build 1073 (commit 9c003a97), the same sampler, quant and build as its gate row, no explicit sampler flags (server defaults), `--mmproj mmproj-MiniCPM-V-4.7-35B-A3B.gguf --jinja --spec-type none --reasoning off --metrics` (`--metrics` added for this run), context and output cap 32768, at 55.9 s/test (mean per-case duration from the result files, 5,593.5 s total; median 42.9 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 22/50, against 21/50 in the separate GATE-50 run (both passed 20, only this run 2, only the gate run 1, neither passed 27; exact McNemar p = 1.0), and it passed 13/50 of STAGE2-MORE-50. The runs disagree on some exercises and are not independent replicates. The run started through the scheduler's normal 1,800 s idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-22-18-32-43--minicpm-v47-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-22-18-32-43--minicpm-v47-stage2-100` (in `data/polyglot.json`); the GGUF is `MiniCPM-V-4_7-35B-A3B-Q6_K.gguf`, 28,513,556,640 bytes, SHA-256 `fcbe98ad681730bc66828591c34761c2c266d54d4ffe7c0ae35e54e3ee7b4343`; the `~/llama-local/provenance.json` entry `minicpm-v47-35b` records repository null, license null and verified false, and the upstream `openbmb/MiniCPM-V-4.7-35B-A3B-gguf` (Apache-2.0) file of the same name and size has LFS oid `b6eaa3a564235c72d251c033554fcd260a6035111246429793f6063eee516c73`, which does not match the local hash, so the local main-weights hash is not upstream-verified; the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Groot-19B-A3B (Q4_K_M) ran STAGE2-100 on 2026-12-22 from 20:39:25 to 2026-12-23 00:01:48 GMT (3h22m23s wall time from the scheduler records). It passed 9/100 cases on the first attempt (9.0%) and 33/100 by the second (33.0%, Wilson 95% 24.6–42.7%), above the Stage 2 threshold of 32/100; it passes Stage 2 and advances to Stage 3 FULL 225, not yet run. 92/100 cases produced well-formed edits; 8 cases recorded 9 malformed responses: cpp/crypto-square 1, cpp/robot-name 1, go/error-handling 2, go/pov 1, java/mazy-mice 1, java/zipper 1, python/beer-song 1 and rust/ocr-numbers 1; cpp/crypto-square, cpp/robot-name, java/mazy-mice and python/beer-song passed on the second attempt and the other four failed. go/book-store and javascript/forth each timed out once and failed. Context exhaustion was recorded in 2 cases (rust/doubly-linked-list and rust/react; 2 windows), both failed; 11 error outputs were recorded in 10 cases. Token totals are lower bounds: both exhausted cases' token-limit requests were uncounted; the server log records 24,144 prompt / 8,624 completion tokens for rust/doubly-linked-list (task 305240) and 26,246 / 6,522 for rust/react (task 659843), each ending at n_tokens = 32767, truncated = 1, so about 50,390 prompt tokens (3.0% of the recorded prompt total) and 15,146 completion tokens (2.6% of the recorded completion total) are missing. Aider's tokenizer estimates (about 29,690/5,992 and 29,725/7,893 input/output) are approximate; subtracting the fed-back output leaves about 45.5k missing prompt tokens. 261 user-ask events were recorded in 48 of the 100 cases (C++ 76 events in 10/10 cases, JavaScript 67 in 11/22, Java 60 in 8/20, Go 34 in 12/18, Rust 19 in 5/14, Python 5 in 2/16); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 9/16, JavaScript 7/22, C++ 7/10, Go 5/18, Java 4/20 and Rust 1/14. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 18 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The model card describes thinking mode as default and benchmarks in thinking mode with temp 1.0, top-p 0.95, top-k 20; this run was reasoning off with server-default sampler and text only (no mmproj), so the card's benchmark numbers do not apply. It used the halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as its gate row, no explicit sampler flags (server defaults), `--jinja --reasoning off --metrics` (`--metrics` added for this run), context and output cap 32768, at 115.7 s/test (mean per-case duration from the result files, 11,569.3 s total; median 74.6 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 17/50, against 17/50 in the separate GATE-50 run (both passed 14, only this run 3, only the gate run 3, neither passed 30; exact McNemar p = 1.0), and it passed 16/50 of STAGE2-MORE-50. The runs disagree on some exercises and are not independent replicates. The run started through the scheduler's normal 1,800 s idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-22-20-39-42--groot19b-stage2-100/`; the 100-case pass@2 column is a STAGE2-100 screen, not a Polyglot score. `run_id` is `2026-12-22-20-39-42--groot19b-stage2-100` (in `data/polyglot.json`); the GGUF is `GrootTeam_Groot-19B-A3B-261023-Q4_K_M.gguf`, 12,484,339,584 bytes, SHA-256 `c941e12a231b40b8fb9f6ad7f6601878d72db39c2c62aefb185fbe5c7d0c2e29`, verified against the upstream LFS oid in `~/llama-local/provenance.json` (bartowski repository, Apache-2.0; base GrootTeam/Groot-19B-A3B-261023); the list file is `~/bench/polyglot-stage2-100.txt` (100 names, sha256 `3d953722d8840b32ea3928fdfe473a188122ba77d28d29955e234aefb5a3c6fe`); the 100 result directories match the list.

Gemma 4 26B-A4B QAT (Q4_0) ran STAGE2-100 on 2026-12-27 from 07:49:17 to 12:01:51 GMT (4h12m33s wall time from the scheduler records). It passed 12/100 cases on the first attempt (12.0%) and 27/100 by the second (27.0%, Wilson 95% 19.3–36.4%), below the Stage 2 threshold of 32/100; it fails Stage 2 and is not promoted. 100/100 cases produced well-formed edits; malformed responses, syntax errors and indentation errors were zero; java/mazy-mice timed out once and failed; context exhaustion was recorded in 14 cases (14 events), all failed, with 22 error outputs in those same 14 cases (8 with 2 error outputs, 6 with 1 each). Token totals are lower bounds: the server log records 14 truncated turns at n_tokens = 32767 generating 35,942 prompt and 410,691 completion tokens in total (1,057–7,304 prompt and 19,248–31,711 completion each), about 2.9% of the 1,222,113 recorded prompt tokens and about 107% of the 384,168 recorded completion total; the prompt-eval counts exclude prompt-cache prefix reuse (one turn reports 2,133 prompt tokens alongside 19,248 completion tokens), so the missing prompt-token figure is itself a lower bound. 8 of the 14 exhausted cases (go/react, java/ocr-numbers, java/zipper, javascript/forth, javascript/go-counting, javascript/transpose, javascript/twelve-days and rust/react) recorded no token usage: their next requests were rejected before the model at 32,936, 34,854, 33,977, 39,244, 34,598, 34,299, 34,784 and 34,966 tokens; the other 6 (cpp/crypto-square, java/tree-building, javascript/grade-school, python/simple-linked-list, python/zebra-puzzle and rust/scale-generator) recorded one request (43,812/8,359; 1,641/859; 1,164/548; 3,059/540; 1,290/1,488; 7,278/3,662 prompt/completion tokens) and their token-limit requests were uncounted. 121 user-ask events were recorded in 37 of the 100 cases (C++ 81 events in 10/10 cases, Java 14 in 9/20, Rust 9 in 5/14, Python 8 in 4/16, JavaScript 7 in 7/22, Go 2 in 2/18); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Go 9/18, JavaScript 6/22, Python 4/16, Rust 4/14, C++ 3/10 and Java 1/20. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 17 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 17/50, against 16/50 in the separate GATE-50 run (both passed 14, only this run 3, only the gate run 2, neither passed 31; exact McNemar p = 1.0), and it passed 10/50 of STAGE2-MORE-50; the runs are not independent replicates. The 16 Dec GATE-50 run (16/50) is a pre-threshold run and is not promoted retrospectively; the STAGE2-100 run was queued by explicit owner decision on 2026-12-26 (retest batch) to measure the missing stage on the same arm. Gemma 4's thinking mode was not tested; a reasoning-on run may differ. The run used the halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the gate row (temp 1.0, top-p 0.95, top-k 64, `--reasoning off --metrics`, with `--metrics` added for this run), context and output cap 32768, at 148.0 s/test (mean per-case duration from the result files, 14,804.9 s total; median 68.4 s). The run started through the scheduler's normal 1,800 s idle gate; other host load was not controlled. It is a 100-exercise stage screen, not a 225-exercise Polyglot score.

gpt-oss-120b (MXFP4) ran STAGE2-100 on 2026-12-27 from 14:21:54 to 17:07:40 GMT (2h45m45s wall time from the scheduler records). It passed 28/100 cases on the first attempt (28.0%) and 59/100 by the second (59.0%, Wilson 95% 49.2–68.1%), above the Stage 2 threshold of 32/100; it passes Stage 2 and advances to Stage 3 FULL 225, not yet run. 100/100 cases produced well-formed edits; malformed responses, syntax errors, indentation errors, test timeouts, context exhaustion and error outputs were all zero, and tokens cover all processed requests (no truncated turns in the server log). 38 user-ask events were recorded in 14 of the 100 cases (C++ 33 events in 10/10 cases, Java 4 in 3/20, Go 1 in 1/18; none in JavaScript, Python or Rust); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Go 14/18, Python 12/16, Java 10/20, JavaScript 10/22, Rust 7/14 and C++ 6/10. Per-language cells hold 10–22 cases and do not support language-level conclusions; the overall interval spans about 19 percentage points. This is one run at one sampler setting with reasoning auto (gpt-oss harmony), and training-data overlap is unchecked; completion tokens include reasoning tokens and are not comparable with the reasoning-off rows. This is a fresh STAGE2-100 re-run of the same arm as the GATE-50 row (`gptoss120b-gate50`, 26/50) after the earlier Stage 2 attempt was skipped at 46/100 with recorded reason `too slow` (its server log records 46 `500 The model produced output that does not match the expected peg-native format` errors and no new result after 07:27:25 GMT on 2026-12-21; its partial directory is kept as evidence and is not a result). The run used the halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the gate row, no explicit sampler flags (server defaults), `--spec-type none --reasoning auto --metrics`, context and output cap 32768, at 94.5 s/test (mean per-case duration from the result files, 9,452.9 s total; median 86.1 s). STAGE2-100 includes the 50 GATE-50 exercises and STAGE2-MORE-50: on the 50 shared GATE-50 exercises this run passed 32/50, against 26/50 in the separate GATE-50 run (both passed 25, only this run 7, only the gate run 1, neither passed 17; exact McNemar p ≈ 0.070), and it passed 27/50 of STAGE2-MORE-50; the runs are not independent replicates. This gate started after the staged rule was registered on 2026-12-16 and is a post-threshold run; it passes Stage 2 (59/100 ≥32/100) and advances to Stage 3 FULL 225. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 100-exercise stage screen, not a 225-exercise Polyglot score.

Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE (IQ4_XS) ran FULL-225 on 2026-12-20 from 09:37:13 to 13:45:38 GMT (4h08m25s wall time from the scheduler records) and passed 78/225 on the second attempt (34.7%, Wilson 95% 28.8–41.1%) and 34/225 on the first (15.1%). This is the first completed FULL-225 row and the first Polyglot score on this axis. 224/225 cases were well-formed; 1 malformed response was recorded in cpp/kindergarten-garden (which failed, 1 error output); javascript/react timed out once and failed; context exhaustion was recorded in 6 cases (6 events), all failed; 13 error outputs were recorded in 10 cases. Token totals are lower bounds: the 6 context-exhausted cases each had an uncounted token-limit request (Aider's estimates sum to about 210k input and 198k output tokens, roughly 9% of the recorded prompt total and 45% of the recorded completion total); cpp/meetup (33,684 tokens), cpp/spiral-matrix (164,944) and go/paasio (532,894) failed after requests were rejected before the model without Aider's exhaustion counter firing, and tokens are not undercounted for those processed requests. 165 user-ask events were recorded in 49 of the 225 cases (C++ 134 events in 26/26, Go 10 in 6/39, Java 9 in 8/47, JavaScript 6 in 3/49, Python 1 in 1/34, Rust 5 in 5/30); the files do not show whether an ask cost a pass. Pass@2 by language was JavaScript 23/49, Python 19/34, Java 13/47, Go 11/39, C++ 7/26 and Rust 5/30; those cells hold 26–49 cases and do not support language-level conclusions, and the overall interval spans about 12 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. It used fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the gate and STAGE2-100 rows (temp 0.6, top-p 0.95, top-k 20, `--reasoning off`), context and output cap 32768, at 63.3 s/test (mean per-case duration from the result files, 14,235.3 s total; median 36.6 s). FULL-225 contains the 100 STAGE2-100 exercises and the 50 GATE-50 exercises: on the 100 STAGE2-100 exercises this run passed 34/100 against 36/100 in the separate STAGE2-100 run (both 25, only this run 9, only the STAGE2-100 run 11, neither 55; exact McNemar p ≈ 0.82), and on the 50 GATE-50 exercises 19/50 against 22/50 in the separate GATE-50 run (both 15, only this run 4, only the gate 7, neither 24; p ≈ 0.55); it passed 44/125 of the exercises beyond STAGE2-100 (15/50 of STAGE2-MORE-50). The runs are not independent replicates. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a FULL 225-exercise Polyglot score, not a subset screen.

Diffuspace Clover-35B-A3B-Preview (IQ2_M) ran GATE-50 on 2026-12-18 from 18:19:58 to 19:02:44 GMT (42m46s wall time). It passed 13/50 on the second attempt (26.0%; Wilson 95% 15.9–39.6%) and 7/50 on the first (14.0%); it is below the Stage 1 threshold of 15/50 and is not promoted. 50/50 cases were well-formed; malformed responses were zero; javascript/book-store timed out once and passed on the second attempt; context exhaustion occurred in 1 case (javascript/transpose), which failed and recorded 2 error outputs. That case recorded no token usage; its token-limit request was uncounted (Aider estimated about 30,883 input and 30,102 output tokens, roughly 6% of the recorded prompt total and 40% of the recorded completion total), and its next request was rejected before the model at 34,315 tokens, so token totals are lower bounds. 38 user-ask events were recorded in 6 of the 50 cases (C++ 37 events in 5/5, JavaScript 1 in 1/11; none in Go, Java, Python or Rust); the files do not show whether an ask cost a pass. Pass@2 by language was Python 4/8, Rust 3/7, JavaScript 3/11, C++ 1/5, Go 1/9 and Java 1/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 24 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. The model is Diffuspace's block-diffusion mixture-of-experts Clover-35B-A3B-Preview (derived from Qwen3.6-35B-A3B); this run used llama.cpp's causal, one-token-at-a-time (AR) mode, the only mode that runtime supports, so the result describes the AR arm and not the model's parallel block-diffusion decoding. It used fork build 11581 (commit 1a3309516), no explicit sampler flags (server defaults), `--jinja --reasoning off`, context and output cap 32768, at 45.3 s/test (mean per-case duration from the result files, 2,267.0 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Qwen3.8-35B-A3B-Distill (Q4_K_M) ran GATE-50 on 2026-12-18 from 20:54:13 to 21:38:35 GMT (44m22s wall time). It passed 24/50 on the second attempt (48.0%; Wilson 95% 34.8–61.5%) and 13/50 on the first (26.0%); it is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses were zero; go/two-bucket timed out twice and failed; context exhaustion occurred in 2 cases (java/rest-api and javascript/grep), both failed. java/rest-api recorded no token usage and its next request was rejected before the model at 33,609 tokens; its token-limit request was uncounted (Aider estimated about 30,696 input and 29,221 output tokens). javascript/grep recorded 1,881/850 tokens and its token-limit request was uncounted (Aider estimated about 31,450 input and 27,685 output tokens). With those two uncounted limit-hitting requests, about 62k input and 57k output tokens are missing (roughly 15% of the recorded prompt total and 90% of the recorded completion total), so token totals are lower bounds. cpp/grade-school failed after its second-attempt request was rejected before the model at 119,552 tokens (Aider's exhaustion counter recorded 0; 1 error output; tokens not undercounted for processed requests); 4 error outputs were recorded in 3 cases. 21 user-ask events were recorded in 7 of the 50 cases (C++ 19 events in 5/5, Java 1 in 1/10, JavaScript 1 in 1/11; none in Go, Python or Rust); the files do not show whether an ask cost a pass. Pass@2 by language was C++ 4/5, Java 5/10, JavaScript 5/11, Go 4/9, Rust 3/7 and Python 3/8; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 27 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. Empero's card describes Qwen3.8-35B-A3B-Distill as a distillation of the Qwen3.8 models into the Qwen3.6-35B-A3B mixture-of-experts architecture; it is not the same architecture as Qwen3.8-Flash-Next. It used fork build 11581 (commit 1a3309516), no explicit sampler flags (server defaults), `--spec-type none --reasoning off`, context and output cap 32768, at 43.3 s/test (mean per-case duration from the result files, 2,167.1 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Qwen4-35B-A3B (Q4_K_M) ran GATE-50 on 2026-12-18 from 23:11:32 to 2026-12-19 00:10:50 GMT (59m17s wall time). It passed 20/50 on the second attempt (40.0%; Wilson 95% 27.6–53.8%) and 3/50 on the first (6.0%); it is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 49/50 cases were well-formed; cpp/linked-list recorded 1 malformed response and 1 error output and passed on the second attempt; timeouts, context exhaustion and other error outputs were zero, and tokens cover all processed requests. 38 user-ask events were recorded in 7 of the 50 cases (C++ 33 events in 5/5, Java 1 in 1/10, Rust 4 in 1/7; none in Go, JavaScript or Python); the files do not show whether an ask cost a pass. Pass@2 by language was C++ 5/5, Python 5/8, JavaScript 5/11, Go 3/9, Rust 2/7 and Java 0/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 26 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. It used upstream llama.cpp build 1461 (commit 8ebee8b1), sampler temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--jinja --reasoning off --reasoning-effort off`, context and output cap 32768, at 68.3 s/test (mean per-case duration from the result files, 3,416.2 s total). This is the stock Q4_K_M sibling of the Qwen4-35B-A3B abliterated row, using the same three-shard GGUF and upstream build 1461 as the Qwen4 PILOT-4 and SUBSET-90 rows; its GATE-50 and SUBSET-90 results share 22 exercises and are not independent replicates. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

Groot-19B-A3B (Q4_K_M) ran GATE-50 on 2026-12-19 from 00:10:50 to 01:53:55 GMT (1h43m04s wall time). It passed 17/50 on the second attempt (34.0%; Wilson 95% 22.4–47.8%) and 5/50 on the first (10.0%); it is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 44/50 cases were well-formed; 6 cases recorded 9 malformed responses: cpp/allergies 2, cpp/phone-number 2, java/mazy-mice 1, java/ocr-numbers 1, java/rest-api 2 and java/transpose 1; cpp/allergies, java/mazy-mice and java/transpose passed on the second attempt and the other three failed; 9 error outputs were recorded in the same 6 cases. go/book-store, javascript/book-store and javascript/forth each timed out once and failed; context exhaustion was zero and tokens cover all processed requests. 138 user-ask events were recorded in 28 of the 50 cases (C++ 21 events in 5/5, Go 28 in 7/9, Java 37 in 7/10, JavaScript 27 in 5/11, Python 11 in 2/8, Rust 14 in 2/7); the files do not show whether an ask cost a pass. Pass@2 by language was Python 4/8, Go 4/9, C++ 2/5, JavaScript 4/11, Java 2/10 and Rust 1/7; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. The model card describes thinking mode as default and benchmarks in thinking mode with temp 1.0, top-p 0.95, top-k 20; this run was reasoning off with server-default sampler and text only (no mmproj), so the card's benchmark numbers do not apply. It used fork build 11581 (commit 1a3309516), no explicit sampler flags (server defaults), `--jinja --reasoning off`, context and output cap 32768, at 110.8 s/test (mean per-case duration from the result files, 5,540.3 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

gpt-oss-120b (MXFP4) ran GATE-50 on 2026-12-19 from 03:48:04 to 05:27:23 GMT (1h39m19s wall time). It passed 26/50 on the second attempt (52.0%; Wilson 95% 38.5–65.2%) and 10/50 on the first (20.0%); it is above the Stage 1 threshold of 15/50 and advances to Stage 2 STAGE2-100. 50/50 cases were well-formed; malformed responses, timeouts, context exhaustion and error outputs were zero, and tokens cover all processed requests; reasoning was auto and completion tokens include reasoning tokens, so they are not comparable with the reasoning-off rows. 31 user-ask events were recorded in 7 of the 50 cases (C++ 29 events in 5/5, Java 2 in 2/10; none in Go, JavaScript, Python or Rust); the files do not show whether an ask cost a pass. Pass@2 by language was C++ 4/5, Go 6/9, Python 5/8, JavaScript 5/11, Rust 3/7 and Java 3/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 27 percentage points. This is one run at one sampler setting with reasoning auto, and training-data overlap is unchecked. It used fork build 11581 (commit 1a3309516), no explicit sampler flags (server defaults), `--spec-type none --reasoning auto`, context and output cap 32768, at 113.8 s/test (mean per-case duration from the result files, 5,692.0 s total). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

MiniCPM-V-4.7 35B-A3B ran GATE-50 on 2026-12-19 from 07:50:47 to 08:47:55 GMT (57m07s wall time from the scheduler records). It passed 11/50 cases on the first attempt (22.0%) and 21/50 by the second (42.0%, Wilson 95% 29.4–55.8%), above the Stage 1 threshold of 15/50; it passes Stage 1 and advances to Stage 2 STAGE2-100. 49/50 cases produced well-formed edits; rust/ocr-numbers recorded 1 malformed response and 1 error output and failed; rust/book-store timed out once and failed; context exhaustion was zero and tokens cover all processed requests. 68 user-ask events were recorded in 12 of the 50 cases (C++ 36 events in 5/5 cases, Java 17 in 3/10, Rust 8 in 2/7, JavaScript 6 in 1/11, Python 1 in 1/8; none in Go); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 5/8, C++ 4/5, Go 4/9, JavaScript 4/11, Java 2/10 and Rust 2/7. Per-language cells hold 5–11 cases and do not support language-level conclusions; the overall interval spans about 26 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. The model is OpenBMB's MiniCPM-V 4.7 35B-A3B, the first mixture-of-experts model in the MiniCPM-V series (image-text-to-text; GGUF architecture `qwen35moe`, 256 experts, 8 used per token), served with its vision projector (`--mmproj`; the upstream `mmproj-model-f16.gguf`, renamed locally as `mmproj-MiniCPM-V-4.7-35B-A3B.gguf`, SHA-256 `bff3b688e14c300eca273092c37c50a0ddfcc2054e079af1a0480edeed5d20f1`) although Aider sends text-only prompts. The run used the upstream-master-bolt llama.cpp build 1073 (commit 9c003a97), no explicit sampler flags (server defaults), `--mmproj mmproj-MiniCPM-V-4.7-35B-A3B.gguf --jinja --spec-type none --reasoning off`, context and output cap 32768, at 62.1 s/test (mean per-case duration from the result files, 3,103.3 s total). This gate started after the staged rule was registered on 2026-12-16 and is a post-threshold run; it passes Stage 1 (21/50 ≥15/50) and advances to Stage 2. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-19-07-51-14--minicpm-v47-gate50/`; the 50-case pass@2 column is a GATE-50 screen, not a Polyglot score. `run_id` is `2026-12-19-07-51-14--minicpm-v47-gate50` (in `data/polyglot.json`); the GGUF is `MiniCPM-V-4_7-35B-A3B-Q6_K.gguf`, 28,513,556,640 bytes, SHA-256 `fcbe98ad681730bc66828591c34761c2c266d54d4ffe7c0ae35e54e3ee7b4343`; the `~/llama-local/provenance.json` entry `minicpm-v47-35b` records repository null, license null and verified false, and the upstream `openbmb/MiniCPM-V-4.7-35B-A3B-gguf` (Apache-2.0) file of the same name and size has LFS oid `b6eaa3a564235c72d251c033554fcd260a6035111246429793f6063eee516c73`, which does not match the local hash, so the local main-weights hash is not upstream-verified; the GATE-50 list file is `~/bench/polyglot-gate-50.txt` (50 names, 50 result directories match).

Qwen3-30B-A3B ran GATE-50 on 2026-12-19 from 08:47:55 to 09:16:46 GMT (28m51s wall time from the scheduler records). It passed 5/50 cases on the first attempt (10.0%) and 11/50 by the second (22.0%, Wilson 95% 12.8–35.2%), below the Stage 1 threshold of 15/50; it fails Stage 1 and is not promoted. 50/50 cases produced well-formed edits; malformed responses, syntax errors and indentation errors were zero; go/book-store timed out once and failed; Aider's context-exhaustion counter was zero. In cpp/grade-school the second-attempt request was rejected before reaching the model because the fed-back test output exceeded the 32,768 context (117,552 tokens); the case failed, Aider's counter recorded 0 (1 error output), and tokens are not undercounted because the server never processed that request. 32 user-ask events were recorded in 5 of the 50 cases (C++ 32 events in 5/5 cases; none in Go, Java, JavaScript, Python or Rust); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 4/8, Java 3/10, C++ 2/5, JavaScript 1/11, Rust 1/7 and Go 0/9. Per-language cells hold 5–11 cases and do not support language-level conclusions; the overall interval spans about 22 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked. The model is Qwen3-30B-A3B (30.5B total, 3.3B active; GGUF architecture `qwen3moe`, 128 experts, 8 used per token), a hybrid thinking/non-thinking model whose card enables thinking by default; this run tested non-thinking only (`--reasoning off`; no `</think>` appeared in the chat histories), so a reasoning-on run may differ. The run used the halo-box fork build 11581 (commit 1a3309516), no explicit sampler flags (server defaults), `--jinja --reasoning off`, context and output cap 32768, at 28.7 s/test (mean per-case duration from the result files, 1,434.9 s total). This gate started after the staged rule was registered on 2026-12-16 and is a post-threshold run; it fails Stage 1 (11/50 <15/50) and is not promoted. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-19-08-48-09--qwen3-30b-gate50/`; the 50-case pass@2 column is a GATE-50 screen, not a Polyglot score. `run_id` is `2026-12-19-08-48-09--qwen3-30b-gate50` (in `data/polyglot.json`); the GGUF is `Qwen3-30B-A3B-Q3_K_M.gguf`, 14,711,847,488 bytes, SHA-256 `a63f06070fccd2e3a329f3bfe5e996709a7f305d04c6acf2c8ae900c4723fffa`; `~/llama-local/provenance.json` has no entry for this file, and the local SHA-256 matches the upstream LFS oid of `Qwen3-30B-A3B-Q3_K_M.gguf` in `unsloth/Qwen3-30B-A3B-GGUF` (Apache-2.0) via the HF API; the GATE-50 list file is `~/bench/polyglot-gate-50.txt` (50 names, 50 result directories match).

SelfForge-35B (Q4_K_M) ran GATE-50 on 2026-12-22 from 00:00:53 to 00:44:23 GMT (43m29s wall time from the scheduler records). It passed 5/50 cases on the first attempt (10.0%) and 8/50 by the second (16.0%, Wilson 95% 8.3–28.5%), below the Stage 1 threshold of 15/50; it fails Stage 1 and is not promoted. 50/50 cases produced well-formed edits; malformed responses, syntax errors and indentation errors were zero; go/two-bucket timed out twice and failed; context exhaustion was recorded in 1 case (rust/scale-generator; 1 event), which failed and recorded 2 error outputs. rust/scale-generator recorded no token usage and its token-limit request was uncounted (Aider reported an input estimate of about 29,416 tokens and an output estimate of about 28,186 tokens), and its next request was rejected before the model at 34,166 tokens. cpp/grade-school's second attempt was rejected before the model at 132,800 tokens; the case failed, Aider's exhaustion counter recorded 0 (1 error output), and tokens are not undercounted for that rejected request because the model never processed it; 3 error outputs were recorded in 2 cases in total. Aider computes its input estimate on the message list after the partial assistant reply has been appended, so subtracting the 28,186 output estimate leaves about 1,230 missing prompt tokens (roughly 0.4% of the recorded prompt total), while the missing completion is about 28,186 tokens (roughly 48% of the recorded completion total), so token totals are lower bounds and both estimates are approximate. 30 user-ask events were recorded in 11 of the 50 cases (C++ 24 events in 5/5 cases, Java 2 in 2/10, Python 1 in 1/8, Rust 3 in 3/7; none in Go or JavaScript); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was C++ 2/5, JavaScript 3/11, Java 2/10, Go 1/9, Python 0/8 and Rust 0/7. Per-language cells hold 5–11 cases and do not support language-level conclusions; the overall interval spans about 20 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. The model is SelfForge-35B, a fine-tune of Qwen4-35B-A3B (base Qwen/Qwen4-35B-A3B; repository joshuaswarren/SelfForge-35B), served through a current upstream llama.cpp that supports its `qwen4exp` architecture. The run used the upstream llama.cpp build 1461 (commit 8ebee8b1), sampler temp 0.7, top_p 0.80, top_k 20, min_p 0.0, presence penalty 1.5, repeat penalty 1.0, `--jinja --reasoning off --reasoning-effort off --metrics`, context and output cap 32768, at 42.9 s/test (mean per-case duration from the result files, 2,142.6 s total; median 27.4 s). This gate started after the staged rule was registered on 2026-12-16 and is a post-threshold run; it fails Stage 1 (8/50 <15/50) and is not promoted. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-22-00-01-08--selfforge-35b-gate50/`; the 50-case pass@2 column is a GATE-50 screen, not a Polyglot score. `run_id` is `2026-12-22-00-01-08--selfforge-35b-gate50` (in `data/polyglot.json`); the GGUF is `SelfForge-35B-Gen6-Q4_K_M.gguf`, 35,521,117,568 bytes, SHA-256 `1fcaae0067e64f608199be46c4d0960f4bb0de0f1c038486426fe874f08ec9bd`, recorded as verified in `~/llama-local/provenance.json` (`selfforge-35b`: repository joshuaswarren/SelfForge-35B, base Qwen/Qwen4-35B-A3B, Apache-2.0; size and SHA-256 match this GGUF); the GATE-50 list file is `~/bench/polyglot-gate-50.txt` (50 names, 50 result directories match).

Swift-Qwen4-35B-A3B (Q4_K_M) ran GATE-50 on 2026-12-22 from 14:56:15 to 15:49:45 GMT (53m30s wall time from the scheduler records). It passed 7/50 cases on the first attempt (14.0%) and 17/50 by the second (34.0%, Wilson 95% 22.4–47.8%), above the Stage 1 threshold of 15/50; it passes Stage 1 and advances to Stage 2 STAGE2-100. 50/50 cases produced well-formed edits; malformed responses, syntax errors, indentation errors and test timeouts were zero. Context exhaustion was recorded in 1 case (cpp/allergies; 1 window, 1 error output), which passed on the second attempt; Aider's token-limit warning reported about 29,540 input and 446 output tokens, while the server log records the uncounted truncated turn at task 25852 generating 32,272 prompt tokens and 496 completion tokens (stop processing: n_tokens = 32767, truncated = 1; about 5.8% of the recorded prompt total and 0.5% of the recorded completion total), so the token totals are lower bounds. 39 user-ask events were recorded in 6 of the 50 cases (C++ 38 events in 5/5 cases, Java 1 in 1/10; none in Go, JavaScript, Python or Rust); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 5/8, JavaScript 4/11, Go 3/9, C++ 2/5, Rust 2/7 and Java 1/10; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared. UKisAI's card reports headline benchmarks and thinking-token savings for reasoning_effort=xhigh; this run uses the local Qwen4 non-thinking recipe and does not test that claim. The run used upstream llama.cpp build 1461 (commit 8ebee8b1), sampler temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--jinja --reasoning off --reasoning-effort off --metrics`, context and output cap 32768, at 61.7 s/test (mean per-case duration from the result files, 3,087.0 s total; median 41.8 s). The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-22-14-56-30--swift-qwen4-35b-gate50/`; the 50-case pass@2 column is a GATE-50 screen, not a Polyglot score. `run_id` is `2026-12-22-14-56-30--swift-qwen4-35b-gate50` (in `data/polyglot.json`); the GGUF is `Swift-Qwen4-35B-A3B-Q4_K_M-00001-of-00002.gguf`, 23,664,328,672 bytes, SHA-256 `0ff258f1acaa79f95d713c1e2b9fdb20bbe8d149ec5928cb4d30a5882916961a` (second shard `Swift-Qwen4-35B-A3B-Q4_K_M-00002-of-00002.gguf`, 11,520,258,240 bytes, SHA-256 `419b93856e79a6f2338160d98d3b6b75042c57786af92c3010405b7b808dc4b4`), verified in `~/llama-local/provenance.json` (`swift-qwen4-35b-a3b`: repository ukisai/Swift-Qwen4-35B-A3B-GGUF, Apache-2.0; both sizes and SHA-256 match this GGUF); the GATE-50 list file is `~/bench/polyglot-gate-50.txt` (50 names, file sha256 `4b1aec40000e43a2369563d60de2f2d3d36dc6170f8f9143d2f9f4a76aeda635`); the 50 names match the 50 result directories.

Air-26B-A4B (Air mixed, repeat) ran a second GATE-50 on 2026-12-23 from 00:32:19 to 02:11:56 GMT (1h39m36s wall time from the scheduler records). It passed 7/50 cases on the first attempt (14.0%) and 16/50 by the second (32.0%, Wilson 95% 20.8–45.8%), above the Stage 1 threshold of 15/50; this repeat is a GATE-50 screen of the same GGUF and recipe as `air26b-gate50` (19/50), with `--metrics` added, and does not reopen the earlier STAGE2-100 failure (30/100). 50/50 cases produced well-formed edits; malformed responses, test timeouts, context exhaustion and error outputs were zero, and tokens cover all processed requests. 62 user-ask events were recorded in 15 of the 50 cases (C++ 31 events in 5/5 cases, Java 24 in 5/10, Python 5 in 3/8, Go 1 in 1/9, Rust 1 in 1/7; none in JavaScript); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Go 4/9, Java 3/10, JavaScript 3/11, C++ 2/5, Python 2/8 and Rust 2/7; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared. It is Google's `gemma-4-26B-A4B-it` base weights re-quantized by webAI's Air method in mixed form (Q8_0 attention and embeddings, IQ4_NL/IQ3_S experts; effective 4.27 bpw; the file's own `general.file_type` reads 7/Q8_0 and understates the compression), the same base weights and quant as the earlier Air-26B-A4B rows; the repository carries a non-commercial term (recorded in `16gb-vram.md` §15). The run used halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the earlier gate (temp 1.0, top-p 0.95, top-k 64, `-b 4096 -ub 2048 --spec-type none --reasoning off --metrics`), context and output cap 32768, at 117.4 s/test (mean per-case duration from the result files, 5,871.4 s total; median 74.6 s). The run started through the scheduler's normal 1,800 s idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-23-00-32-42--air-26b-a4b-gate50/`; the 50-case pass@2 column is a GATE-50 screen, not a Polyglot score. `run_id` is `2026-12-23-00-32-42--air-26b-a4b-gate50` (in `data/polyglot.json`); the GGUF is `Air-26B-A4B.gguf`, 13,470,299,232 bytes, SHA-256 `aa8c7dcf49dc76bbf522b323857f8a7874eb941d3fdac3bba2dcbe4f9fd4782e`; the local SHA-256 matches the `webAI-Official/Air-26B-A4B-gguf` LFS object id (checked against the Hugging Face API on 2026-12-18), while `~/llama-local/provenance.json` has no entry for it; the GATE-50 list file is `~/bench/polyglot-gate-50.txt` (50 names, 50 result directories match).

Ornith-1.5-122B (UD-Q4_K_XL, repeat) ran a second GATE-50 on 2026-12-23 from 02:41:57 to 04:26:58 GMT (1h45m01s wall time from the scheduler records). It passed 18/50 cases on the first attempt (36.0%) and 31/50 by the second (62.0%, Wilson 95% 48.2–74.1%), above the Stage 1 threshold of 15/50; this repeat is a GATE-50 screen of the same GGUF and recipe as `ornith122b-gate50` (also 31/50), with `--metrics` added, and does not change the earlier STAGE2-100 pass (56/100). 50/50 cases produced well-formed edits; malformed responses, test timeouts, context exhaustion and error outputs were zero, and tokens cover all processed requests. `--reasoning off` was set, but the chat history contains visible reasoning ending in `</think>` in 1 of the 50 cases (go/say; 4,693 of 87,977 completion tokens, 5.3%); its completion tokens include that text and are not comparable with clean reasoning-off rows. 43 user-ask events were recorded in 10 of the 50 cases (C++ 24 events in 5/5 cases, Go 15 in 1/9, Java 3 in 3/10, Python 1 in 1/8; none in JavaScript or Rust); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 7/8, C++ 5/5, Go 5/9, Java 5/10, Rust 5/7 and JavaScript 4/11; those cells hold 5–11 cases and do not support language-level conclusions, and the overall interval spans about 26 percentage points. This is one run at one sampler setting with reasoning off except for the one visible-reasoning case, and training-data overlap is unchecked. It used halo-box fork build 11581 (commit 1a3309516), the same sampler, quant and fork build as the earlier gate (temp 0.6, top-p 0.95, top-k 20, `--jinja --spec-type none --reasoning off --metrics`), context and output cap 32768, at 121.2 s/test (mean per-case duration from the result files, 6,061.8 s total; median 101.5 s). The run started through the scheduler's normal 1,800 s idle gate; other host load was not controlled. The per-case evidence is in `~/bench/aider/tmp.benchmarks/2026-12-23-02-43-51--ornith-122b-gate50/`; the 50-case pass@2 column is a GATE-50 screen, not a Polyglot score. `run_id` is `2026-12-23-02-43-51--ornith-122b-gate50` (in `data/polyglot.json`); the model is the three-shard `UD-Q4_K_XL/Ornith-1.5-122B-UD-Q4_K_XL-0000{1,2,3}-of-00003.gguf` set: shard 1 10,942,929 bytes SHA-256 `7159d31a6a6ce5528500b490880383844c3c9b21fcdaad94e66c9e65233ff359`, shard 2 49,971,099,680 bytes SHA-256 `e66952128394bb4c75554c7e10a12a8b63dd1c7f049d876a02885a946e30c1c3`, shard 3 29,731,729,056 bytes SHA-256 `21325ec18a9e3210eeffada0fc327a25a79171918f1d04f8f0a06b61866ac9ba` (total 79,713,771,665 bytes); all three verified against the upstream LFS oids in `~/llama-local/provenance.json` (unsloth repository, MIT); the GATE-50 list file is `~/bench/polyglot-gate-50.txt` (50 names, 50 result directories match).

Qwen4-35B-A3B thinking arm (Q4_K_M) ran GATE-50 on 2026-12-27 from 01:18:19 to 07:19:16 GMT (6h00m57s wall time from the scheduler records), with the weights restored from the vault for this run. It passed 12/50 cases on the first attempt (24.0%) and 34/50 by the second (68.0%, Wilson 95% 54.2–79.2%), above the Stage 1 threshold of 15/50; it passes Stage 1 and advances to Stage 2 STAGE2-100, not yet run. 50/50 cases produced well-formed edits; malformed responses, syntax errors, indentation errors and test timeouts were zero; context exhaustion was recorded in 6 cases (go/dominoes, java/rational-numbers, java/rest-api, javascript/transpose, rust/ocr-numbers and rust/scale-generator; 6 events), all failed. Each of those cases recorded the usage of its counted request and its token-limit request was uncounted; the server log records six truncated turns at n_tokens = 32767 (prompt/completion 6,404/26,066, 6,729/26,039, 5,218/27,550, 8,183/24,585, 4/28,334 and 4/28,216 tokens), so about 26,542 prompt tokens (7.8% of the recorded prompt total) and 160,790 completion tokens (22.8% of the recorded completion total) are missing and the recorded 339,725 / 703,906 token totals are lower bounds. The prompt-eval counts record only newly evaluated prompt tokens after prompt-cache prefix reuse (two of the six turns report only 4 prompt tokens each), so the missing prompt-token figure is itself a lower bound. cpp/grade-school's second-attempt request was rejected before the model at 132,160 tokens; the case failed, Aider's exhaustion counter recorded 0 there (1 error output), and tokens are not undercounted for that rejected request because the server never processed it; 7 error outputs were recorded in 7 cases. Because reasoning was on, completion tokens include thinking tokens (the server counts all generated tokens), so they are not comparable with the reasoning-off rows. 15 user-ask events were recorded in 11 of the 50 cases (C++ 8 events in 5/5 cases, Java 3 in 2/10, Rust 2 in 2/7, Go 1 in 1/9, JavaScript 1 in 1/11; none in Python); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was Python 7/8, JavaScript 7/11, Go 6/9, Java 6/10, C++ 4/5 and Rust 4/7. Per-language cells hold 5–11 cases and do not support language-level conclusions; the overall interval spans about 25 percentage points. This is one run at one sampler setting with reasoning on, and training-data overlap is unchecked. This is a separate thinking arm added on 2026-12-26, after the non-thinking arm's GATE-50 (20/50) and Stage 2 failure (25/100) were known; the arms differ in both reasoning mode and sampler. On the same 50 exercises the thinking arm and the non-thinking arm differ on 16 cases (both passed 19, thinking only 15, non-thinking only 1, neither 15; exact McNemar p ≈ 0.00052); this is not an isolated reasoning effect and not a ranking. The run used upstream llama.cpp build 1461 (commit 8ebee8b1), sampler temp 1.0, top-p 0.95, top-k 20, min-p 0.0, presence penalty 0.0, repeat penalty 1.0, `--jinja --reasoning on --reasoning-effort high --metrics`, context and output cap 32768, at 430.9 s/test (mean per-case duration from the result files, 21,545.7 s total; median 356.7 s). This gate started after the staged rule was registered on 2026-12-16 and is a post-threshold run; it passes Stage 1 (34/50 ≥15/50) and advances to Stage 2. The run started through the scheduler's normal 1,800 s idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

AEON4-35B-A3B-LIBERATED (Q8_0) ran GATE-50 on 2026-12-27 from 12:01:51 to 13:14:52 GMT (1h13m01s wall time from the scheduler records). It passed 3/50 cases on the first attempt (6.0%) and 14/50 by the second (28.0%, Wilson 95% 17.5–41.7%), below the Stage 1 threshold of 15/50 by one case; it fails Stage 1 and is not promoted. 48/50 cases produced well-formed edits; 3 malformed responses were recorded across 2 cases (cpp/allergies 2, cpp/linked-list 1), both passed on the second attempt, with 3 error outputs in those 2 cases; test timeouts, context exhaustion and other error outputs were zero, and tokens cover all processed requests (no truncated turns in the server log). 32 user-ask events were recorded in 7 of the 50 cases (C++ 30 events in 5/5 cases, JavaScript 1 in 1/11, Rust 1 in 1/7; none in Go, Java or Python); the files do not show whether an ask cost a pass; this is not checked here. Pass@2 by language was C++ 4/5, Python 4/8, JavaScript 3/11, Go 2/9, Java 1/10 and Rust 0/7. Per-language cells hold 5–11 cases and do not support language-level conclusions; the overall interval spans about 24 percentage points. This is one run at one sampler setting with reasoning off, and training-data overlap is unchecked; no visible reasoning closing tags appeared in the chat histories. This is a retry (r2): the first attempt (job `aeon4-35b-a3b-liberated-bf16-q8-0-gate50`) started on 2026-12-23 at 20:38:00 GMT and failed to become healthy after 6 s (rc=1, zero results) with `unknown pre-tokenizer type: 'qwen4'` because the job had borrowed the halo-box fork binary, which lacks that pre-tokenizer; the model was re-queued on the upstream tree after a reviewed brief on 2026-12-27. The run used upstream llama.cpp build 1461 (commit 8ebee8b1), sampler temp 0.7, top-p 0.80, top-k 20, min-p 0.0, presence penalty 1.5, repeat penalty 1.0, `--reasoning off --load-mode mmap --lazy-mode auto --metrics`, context and output cap 32768, at 83.7 s/test (mean per-case duration from the result files, 4,185.3 s total; median 59.0 s). This gate started after the staged rule was registered on 2026-12-16 and is a post-threshold run; it fails Stage 1 (14/50 <15/50) and is not promoted. The run started via the operator start order (selected by operator), bypassing the idle gate; other host load was not controlled. It is a 50-exercise screen, not a 225-exercise Polyglot score.

On the same 50 exercises LFM uncensored and LFM base differ on 6 cases (both 4, uncensored only 5, base only 1, neither 40; exact McNemar p ≈ 0.22); Ornith abliterated and Ornith Q4_K_M differ on 10 cases (both 11, abliterated only 4, base only 6, neither 29; exact McNemar p ≈ 0.75), and they differ in quant; neither is a supported difference. On the same 50 exercises Ornith uncensored and Ornith Q4_K_M differ on 17 cases (both 5, uncensored only 5, base only 12, neither 28; exact McNemar p ≈ 0.14); Gemma 4 uncensored and Gemma 4 QAT differ on 7 cases (both 13, uncensored only 4, base only 3, neither 30; p = 1.0); Huihui Gemma abliterated and Gemma 4 QAT differ on 6 cases (both 10, Huihui only 0, base only 6, neither 34; p ≈ 0.031); Ornith abliterated MTPv2-ICE and Ornith Q4_K_M differ on 11 cases (both 14, MTPv2-ICE only 8, base only 3, neither 25; p ≈ 0.23); Huihui Qwen3.6 abliterated and Qwen3.8-Flash-Next differ on 15 cases (both 23, Huihui only 2, Qwen3.8 only 13, neither 12; p ≈ 0.0074). The rows differ in quant, weights or sampler, so these are not rankings and the nominal p values are not corrected for multiple comparisons. Qwen3.8-Flash-Next abliterated and Qwen3.8-Flash-Next UD-IQ3_XXS differ on 6 cases (both 35, abliterated only 5, base only 1, neither 9; exact McNemar p ≈ 0.22) and differ in weights and quant; this is not a supported difference and not a ranking. Qwen4-35B-A3B abliterated and Qwen3.8-Flash-Next UD-IQ3_XXS differ on 25 cases (both 13, Qwen4 only 2, Qwen3.8 only 23, neither 12; exact McNemar p ≈ 1.9e-05); Swift-1.5 Heretic and Qwen3.8-Flash-Next abliterated differ on 18 cases (both 24, Swift only 2, Qwen3.8 abliterated only 16, neither 8; p ≈ 0.0013). These rows differ in weights, quant, build or sampler, so these are not rankings and the nominal p values are not corrected for multiple comparisons. Mellum2.1 and LFM base differ on 6 cases (both 2, Mellum only 3, LFM only 3, neither 42; exact McNemar p = 1.0), and Mellum2.1 and gpt-oss-20b differ on 18 cases (both 4, Mellum only 1, gpt-oss-20b only 17, neither 28; p ≈ 0.00015). Air-26B-A4B and Gemma 4 QAT differ on 13 cases (both 11, Air only 8, Gemma only 5, neither 26; p ≈ 0.58), and gpt-oss-20b and Air-26B-A4B differ on 12 cases (both 14, gpt-oss only 7, Air only 5, neither 24; p ≈ 0.77). These rows differ in weights, quant, build or sampler, so these are not rankings and the nominal p values are not corrected for multiple comparisons. MiniCPM5-15B-A2.5B and LFM base differ on 10 cases (both 1, MiniCPM5 only 6, LFM only 4, neither 39; exact McNemar p ≈ 0.75), and MiniCPM5-15B-A2.5B and Mellum2.1 differ on 12 cases (both 0, MiniCPM5 only 7, Mellum only 5, neither 38; p ≈ 0.77). Ornith-1.5-122B and Ornith-1.5-35B-A3B Q4_K_M differ on 18 cases (both 15, Ornith-122B only 16, Ornith-35B only 2, neither 17; exact McNemar p ≈ 0.0013); Ornith-1.5-122B and Qwen3.8-Flash-Next abliterated differ on 13 cases (both 29, Ornith-122B only 2, Qwen3.8 abliterated only 11, neither 8; p ≈ 0.022); Ornith-1.5-122B and Qwen3.8-Flash-Next UD-IQ3_XXS differ on 11 cases (both 28, Ornith-122B only 3, Qwen3.8 only 8, neither 11; p ≈ 0.23). These rows differ in weights, quant, build or sampler, so these are not rankings and the nominal p values are not corrected for multiple comparisons. Qwen4-35B-A3B (Q4_K_M) and Qwen4-35B-A3B abliterated (UD-Q4_K_M) differ on 11 cases (both 12, stock only 8, abliterated only 3, neither 27; exact McNemar p ≈ 0.23), and differ in weights and quant; Qwen3.8-35B-A3B-Distill and Qwen3.8-Flash-Next UD-IQ3_XXS differ on 16 cases (both 22, Distill only 2, Qwen3.8 only 14, neither 12; p ≈ 0.0042), and Distill and Qwen3.8-Flash-Next abliterated differ on 18 cases (both 23, Distill only 1, abliterated only 17, neither 9; p ≈ 0.00015); Groot-19B-A3B and Huihui Qwen3.6-35B-A3B abliterated differ on 18 cases (both 12, Groot only 5, Huihui Qwen3.6 only 13, neither 20; p ≈ 0.096); gpt-oss-120b and gpt-oss-20b differ on 15 cases (both 16, 120b only 10, 20b only 5, neither 19; p ≈ 0.30); Diffuspace Clover-35B-A3B-Preview and Qwen3.8-35B-A3B-Distill differ on 17 cases (both 10, Clover only 3, Distill only 14, neither 23; p ≈ 0.013). These rows differ in weights, quant, build or sampler, so these are not rankings and the nominal p values are not corrected for multiple comparisons. On the same 50 exercises MiniCPM-V-4.7 35B-A3B and MiniCPM5-15B-A2.5B differ on 18 cases (both 5, MiniCPM-V only 16, MiniCPM5 only 2, neither 27; exact McNemar p ≈ 0.0013) and differ in model family, training, quant and build (MiniCPM-V-4.7 used upstream-master-bolt 1073/9c003a97 and MiniCPM5 used upstream 1461/8ebee8b1; MiniCPM5 also emitted visible `</think>` reasoning in 28/50 cases despite `--reasoning off`); Qwen3-30B-A3B and Qwen3.8-Flash-Next UD-IQ3_XXS differ on 27 cases (both 10, Qwen3-30B only 1, Qwen3.8 only 26, neither 13; exact McNemar p ≈ 4.2e-07) and differ in model generation, quant, sampler and server flags. These are not rankings, the nominal p values are not corrected for multiple comparisons, and the GATE-50 rows remain screens. Swift-Qwen4-35B-A3B and Qwen4-35B-A3B differ on 7 cases (both 15, Swift only 2, Qwen4 only 5, neither 28; exact McNemar p ≈ 0.45) and differ in weights; this is not a supported difference and not a ranking. The Air-26B-A4B repeat gate and its original gate differ on 5 cases (both 15, repeat only 1, original only 4, neither 30; p ≈ 0.38), and the Ornith-1.5-122B repeat gate and its original gate differ on 8 cases (both 27, repeat only 4, original only 4, neither 15; p = 1.0); each repeat pair uses the same GGUF and recipe and the pairs are not independent replicates. On the same 50 exercises the gpt-oss-120b STAGE2-100 re-run and its GATE-50 run differ on 8 cases (both passed 25, only the re-run 7, only the gate run 1, neither 17; exact McNemar p ≈ 0.070); the runs are not independent replicates. On the same 50 exercises the Qwen4-35B-A3B thinking arm and its non-thinking arm differ on 16 cases (both passed 19, thinking only 15, non-thinking only 1, neither 15; exact McNemar p ≈ 0.00052); the arms differ in both reasoning mode and sampler, so this is not an isolated reasoning effect and not a ranking. On the same 50 exercises AEON4-35B-A3B-LIBERATED and Qwen4-35B-A3B differ on 14 cases (both passed 10, AEON4 only 4, Qwen4 only 10, neither 26; exact McNemar p ≈ 0.18); they differ in weights, finetune and quant (Q8_0 vs Q4_K_M), so this is not a supported difference and not a ranking.

Figure 25 places the one FULL-225 row, the thirty-three GATE-50 rows, the fifteen STAGE2-100 rows and the SUBSET-90 pair (90/90 of that set, within runs labelled PARTIAL at 94/225). The two repeat-gate pairs (Air-26B-A4B and Ornith-1.5-122B) are repeat runs of the same GGUFs and recipes, not independent models. FULL-225 is the only panel that is a Polyglot score; the GATE-50 and STAGE2-100 rows are stage screens. The panels are not comparable across sets; rows also differ in quant, sampler and reasoning mode. Qwen3.8's GATE-50 and SUBSET-90 results share 22 exercises and are not independent replicates; Qwen4's GATE-50 and SUBSET-90 results also share 22 exercises and are not independent replicates; STAGE2-100 includes all 50 GATE-50 exercises, and FULL-225 contains both; the 34.7% FULL result includes the 100 STAGE2-100 exercises and is not independent of that run.

{{svg charts/polyglot-pass2.svg}}

Figure 25 — Polyglot pass@2 by evaluation set: FULL (n=225, complete), GATE-50 (n=50, complete), STAGE2-100 (n=100, complete) and SUBSET-90 (n=90, from PARTIAL 94/225 runs). Bars are pass@2, whiskers are Wilson 95% intervals, and the sets are not interchangeable; only FULL-225 is a Polyglot score, while a GATE-50 or STAGE2-100 row is a stage screen.

**Table 16 — Early pilots (small random runs and PILOT-4; not scores).**

| Model | Pilot result | Set | run_id | Note |
|---|---|---|---|---|
| Ornith-1.5-35B-A3B | 3/10 pass_2 | random 10-test pilot | 2026-12-15-18-24-38--ornith15-pilot | 100% well-formed; 48.4 s/test; shares 1 exercise (`javascript/say`) with GATE-50 |
| LFM2.5-24B-A2B | 0/5 pass_2 | random 5-test pilot | 2026-12-15-18-35-22--lfm25-pilot | 80% well-formed; 3 malformed responses; 248.5 s/test; shares 1 exercise (`cpp/phone-number`) with GATE-50 |
| Gemma 4 26B-A4B QAT | 1/4 pass_2 | random 4-test pilot | 2026-12-15-18-57-40--gemma4-pilot | 100% well-formed; 95.8 s/test |
| Qwen3.8-Flash-Next | 4/4 pass_2 | PILOT-4 | 2026-12-15-19-19-38--qwen38fn-pilot | fixed comparison set; included in the 94 total above |
| Qwen4-35B-A3B | 3/4 pass_2 | PILOT-4 | 2026-12-15-20-17-13--qwen4-pilot | fixed comparison set; included in the 94 total above |

Caveats for this axis: results use the whole edit format and are not comparable with Aider leaderboard runs that used diff or other formats, other Aider commits, hosted APIs or other quants. `-n 32768` equals the context size, so context exhaustion is the effective cap; malformed edits, timeouts and context exhaustion count as failures and are reported separately. `seconds_per_case` includes compile and test time. The 225-exercise suite is public, so training-data overlap is possible and unchecked. One model has a FULL 225/225 row (Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE, 78/225, 34.7%); only that row is a Polyglot score, and no Polyglot leaderboard should be published from one FULL row. The Ornith and Gemma GATE-50 rows carry run_ids `2026-12-16-04-16-13--ornith15-gate50` and `2026-12-16-05-00-11--gemma4-gate50`, which resolve to `data/polyglot.json`; LFM carries `2026-12-16-07-30-50--lfm25-gate50`, Sage carries `2026-12-16-17-39-10--sage-evolve-gate50`, Qwen3.8 carries `2026-12-16-18-36-26--qwen38fn-gate50` and `2026-12-16-21-33-04--qwen38fn-stage2-100`, LFM uncensored carries `2026-12-17-02-09-33--lfm25-unc-gate50`, Ornith abliterated carries `2026-12-17-06-14-05--ornith15-abl-iq3m-gate50`, Ornith uncensored carries `2026-12-17-07-07-57--ornith15-unc-gate50`, Gemma 4 uncensored carries `2026-12-17-10-02-27--gemma4-uncen-gate50`, Huihui Gemma carries `2026-12-17-12-20-20--huihui-gemma26b-gate50`, Ornith abliterated MTPv2-ICE carries `2026-12-17-16-50-14--ornith15-mtpv2-ice-gate50`, Huihui Qwen3.6 carries `2026-12-17-18-23-55--huihui-qwen36-gate50`, Qwen3.8-Flash-Next abliterated carries `2026-12-17-19-18-56--qwen38fn-abl-gate50`, Qwen4-35B-A3B abliterated carries `2026-12-17-21-30-09--qwen4-abl-gate50`, Swift-1.5 Heretic carries `2026-12-18-00-05-49--swift15-heretic-gate50`, Mellum2.1 carries `2026-12-18-04-03-11--mellum21-gate50`, gpt-oss-20b carries `2026-12-18-05-40-32--gptoss20b-gate50`, and Air-26B-A4B carries `2026-12-18-08-12-04--air26b-gate50`; MiniCPM5-15B-A2.5B carries `2026-12-18-09-55-25--minicpm5-gate50`; Ornith-1.5-122B carries `2026-12-18-12-47-42--ornith122b-gate50`; and Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE STAGE2-100 carries `2026-12-18-14-32-35--ornith15-mtpv2-ice-stage2-100`. GGUFs: `Ornith-1.5-35B-Q4_K_M.gguf`, 21,713,463,040 bytes, SHA-256 `42739874cc2ccfdb8523b23fbe52e29b2a7555c8176737ca9ca0b5d59859d41f`; `gemma-4-26B_q4_0-it.gguf`, 14,439,363,584 bytes, SHA-256 `3eca3b8f6d7baf218a7dd6bba5fb59a56ee25fe2d567b6f5f589b4f697eca51d`; `LFM2.5-24B-A2B-QAD-Q4_0.gguf`, 13,578,190,880 bytes, SHA-256 `d1c03f73ecaf61017d70419eec9e5dc0b05d50ae26c23d522829b934fbabf8a5`; `Sage-Evolve-35B-Q4_K_M.gguf`, 21,621,065,440 bytes, SHA-256 `b416482542d4f8c6477869e5b9ed2c0647874826a33494481f81ff7cbaf0c974`; `LFM2.5-24B-A2B-Uncensored-Heretic-QAD-Q4_0.gguf`, 13,578,190,880 bytes, SHA-256 `9094a225a54f8d6334cc28eedb84d9cdfd2011b27a26ed17603c2ff4643d3933` (OS-Software repository, licence lfm1.0); `Ornith-1.5-35B-A3B-abliterated-GSQ-RCO-IQ3_M.gguf`, 13,891,471,456 bytes, SHA-256 `f8336690eb49c4e0f799a260934996b672fb4c1f0927a8036216fecb5c777618` (motchii709 repository, MIT); those six were verified against their upstream hashes. `Ornith-1.5-35B-Uncensored-YMQ-M.gguf`, 16,177,047,904 bytes, SHA-256 `468eb97c17d10ba6f78d7273d5ed8a49f5de3893768ff7a27c07d9845741de4b` (zerodigest repository, Apache-2.0); `Gemma4-26B-A4B-QAT-Uncensored-HauhauCS-Balanced-Q4_K_M.gguf`, 16,796,015,520 bytes, SHA-256 `3c13133469e431312fffb8b1d9c85ae42199e6bb5746ea1da84e8ddf2097d73c` (HauhauCS repository, gemma licence); and `Ornith-1.5-35B-A3B-Abliterated-MTPv2-21G-ICE.gguf`, 20,848,395,968 bytes, SHA-256 `421659e69912db240e245d95baf6d1650978287e577483ab2251c0def1a3c4ae` (gbuzhf repository, MIT) were also verified against their upstream hashes. `Huihui-gemma-4-26B-A4B-it-qat-q4_0-unquantized-abliterated.Q4_K_M.gguf`, 16,796,016,704 bytes, SHA-256 `d1f68ed340eb402263a79f5b7c0131fe9ced3f3bf63ecd848e3dc8319d07a479`, and `Huihui-Qwen3.6-35B-A3B-abliterated-ggml-model-Q5_K.gguf`, 25,346,479,328 bytes, SHA-256 `01a919f50fdffb78713423f5883709808bc0672f257f5b9627c98181723fb45b`, have no provenance entry and their local hashes are not upstream-checked. `Qwen3.8-Flash-Next-GSQ-RCO-abliterated-IQ3_S` shard 1, 55,063,448,064 bytes, SHA-256 `40f369eca301ec6ea318dbb671b3132c26a2f0b89aa5458a7051b33215ee296c`, and shard 2, 28,800,138,432 bytes, SHA-256 `316b46f3a2dbd68c900f43136ab9449f9dcc3725dfd8c794847c204bc161e113`: `~/llama-local/provenance.json` has an entry with no repository or licence and `verified: false`, so the local hashes are not upstream-checked. `Qwen4-35B-A3B-abliterated-UD-Q4_K_M` shard 1, 23,664,328,800 bytes, SHA-256 `93808e18f16e4b34ed3a40d016f1eaa4464e520ccc4b247cba1d842d71137f4a`, and shard 2, 11,520,258,240 bytes, SHA-256 `419b93856e79a6f2338160d98d3b6b75042c57786af92c3010405b7b808dc4b4`, and the eight `Swift-1.5-Qwen3.8-Flash-Next-Heretic-V2-IQ3_S-85G.gguf` shards (shard bytes 693380992, 28800138432, 10800339776, 10879505216, 10949843008, 10987969088, 10884261536, 595779968; total 84,591,218,016; SHA-256 `8b898216c1b83453ba119dfa5d54523a39d893f17efdc66d46f359fde1d1621c`, `56a185873792b560485ee971ba5c4f9c5558def5e3e70dbf0f8925e9849eb513`, `f48ed21f8ab3ce791f0c4540d18b51916730d1aad24d051dea8214e9ebdb0d63`, `4b480bd8bf838d7cd3eabf45ab7301030da8b26a5ff0f41978ee320cebc80374`, `38ad22083b39712dab15f6e4b6f1e15d70abdf6f82b1ef3ce3ca943703de637e`, `427fddfe7677677d2ed664804c227d6b84404ec5081077828914f6f31db006b2`, `a4e7df6bef6cc65023f7c491a08c1d90b7dd46837a959c47f078f5c4da544559`, `8506cacd6afdfc1b9efb83c35edf735d2cda0664a8f7da4fe6e86cf6353e43ba`) have no provenance entry and their local hashes are not upstream-checked. `Mellum2.1-12B-A2.5B-Thinking-Q4_K_M.gguf`, 8,071,295,264 bytes, SHA-256 `ecc4d5b8107fc219e23c494b2d107552137637b6c6002ee713e0ba8af7fa2755` (JetBrains repository, Apache-2.0), is verified against the upstream LFS oid in `~/llama-local/provenance.json`; `gpt-oss-20b-MXFP4.gguf`, 12,109,566,624 bytes, SHA-256 `27cd6c432c7672cb812a92f611cf3ba7bbc35928262bb1e1253ff4ee6ae35901`, matches the `ggml-org/gpt-oss-20b-GGUF` LFS object id (Hugging Face API check, 2026-12-18), and `Air-26B-A4B.gguf`, 13,470,299,232 bytes, SHA-256 `aa8c7dcf49dc76bbf522b323857f8a7874eb941d3fdac3bba2dcbe4f9fd4782e`, matches the `webAI-Official/Air-26B-A4B-gguf` LFS object id (Hugging Face API check, 2026-12-18); `~/llama-local/provenance.json` has no entry for gpt-oss-20b or Air-26B-A4B. `MiniCPM5-15B-A2.5B-Q4_K_M.gguf`, 9,115,883,936 bytes, SHA-256 `658e7b698a9ad0a7bd061b9a676a48c5c6acc0cf8bb98e327d6b3c8b306cf523`, is verified against the upstream LFS oid in `~/llama-local/provenance.json` (openbmb repository, Apache-2.0); `Ornith-1.5-122B-UD-Q4_K_XL` shards 1, 2 and 3 (10,942,929, 49,971,099,680 and 29,731,729,056 bytes; SHA-256 `7159d31a6a6ce5528500b490880383844c3c9b21fcdaad94e66c9e65233ff359`, `e66952128394bb4c75554c7e10a12a8b63dd1c7f049d876a02885a946e30c1c3`, `21325ec18a9e3210eeffada0fc327a25a79171918f1d04f8f0a06b61866ac9ba`; total 79,713,771,665 bytes) are verified against the upstream LFS oids in `~/llama-local/provenance.json` (unsloth repository, MIT). Qwen3.8's four UD-IQ3_XXS shards are recorded with local SHA-256 values in `data/polyglot.json`; `~/llama-local/provenance.json` has no entry for that model and the shard hashes are not checked against an upstream hash. The GATE-50 rows Clover-35B-A3B-Preview, Qwen3.8-35B-A3B-Distill, Qwen4-35B-A3B, Groot-19B-A3B and gpt-oss-120b carry run_ids `2026-12-18-18-20-16--clover35b-gate50`, `2026-12-18-20-55-00--qwen38-35b-distill-gate50`, `2026-12-18-23-11-47--qwen4-gate50`, `2026-12-19-00-11-01--groot19b-gate50` and `2026-12-19-03-49-51--gptoss120b-gate50`. MiniCPM-V-4.7 35B-A3B carries `2026-12-19-07-51-14--minicpm-v47-gate50`; Qwen3-30B-A3B carries `2026-12-19-08-48-09--qwen3-30b-gate50`; Qwen3.8-Flash-Next abliterated STAGE2-100 carries `2026-12-20-17-16-22--qwen38fn-abl-stage2-100`; Ornith-1.5-122B STAGE2-100 carries `2026-12-20-23-15-24--ornith122b-stage2-100`; Gemma 4 26B-A4B QAT Uncensored STAGE2-100 carries `2026-12-21-03-01-32--gemma4-uncen-stage2-100`; Qwen3.8-35B-A3B-Distill STAGE2-100 carries `2026-12-21-09-42-35--qwen38-35b-distill-stage2-100`; Air-26B-A4B STAGE2-100 carries `2026-12-21-10-53-01--air26b-stage2-100`; Qwen4-35B-A3B STAGE2-100 carries `2026-12-21-13-47-09--qwen4-stage2-100`; Ornith-1.5-35B-A3B abliterated STAGE2-100 carries `2026-12-21-15-49-14--ornith15-abl-iq3m-stage2-100`; and Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE FULL-225 carries `2026-12-20-09-37-40--ornith15-mtpv2-ice-full-225`. `Diffuspace_Clover-35B-A3B-Preview-IQ2_M.gguf`, 13,233,806,240 bytes, SHA-256 `ffc48ec329bcc9dd750c1ee352ff93ca85b0a4c16d35ba371c26ac667ab47e4f`, is verified against the upstream LFS oid in `~/llama-local/provenance.json` (bartowski repository, Apache-2.0); `Qwen3.8-35B-A3B-Distill-Q4_K_M.gguf`, 21,713,462,944 bytes, SHA-256 `196103269085bc54c9b8f49ed21e9f53e1b56b465e8b796c6d8e31e06f63cfa5`, is verified against the upstream LFS oid (empero-ai repository, Apache-2.0; the local file matches the repository's `Qwen3.8-35B-A3B-Q4_K_M.gguf`, renamed); Qwen4-35B-A3B Q4_K_M shards 1, 2 and 3 (10,948,032, 27,989,660,224 and 4,897,230,240 bytes; total 32,897,838,496; SHA-256 `3541f3a49fa532033534566924d059f408365636fb0bb7e43743e3a1868e972c`, `5adee87dac6970b651dae0221d822f8ffbe99f3dbd49b9f654c750ae091a0634` and `70d8ede707bb6c36bdd91c3d728b76378e61a991177cdcc7b65bee70dde5f5e7`) are verified against the upstream LFS oids (ggml-org repository, Apache-2.0); `GrootTeam_Groot-19B-A3B-261023-Q4_K_M.gguf`, 12,484,339,584 bytes, SHA-256 `c941e12a231b40b8fb9f6ad7f6601878d72db39c2c62aefb185fbe5c7d0c2e29`, is verified against the upstream LFS oid (bartowski repository, Apache-2.0; base GrootTeam/Groot-19B-A3B-261023); `gpt-oss-120b-MXFP4.gguf`, 63,387,346,208 bytes, SHA-256 `582bd40f6886200101f4c4ed9f25f3fe80cc14c86e9e2b37746cd8904a0c622d`, is verified against the upstream LFS oid (ggml-org repository, Apache-2.0; upstream openai/gpt-oss-120b); `MiniCPM-V-4_7-35B-A3B-Q6_K.gguf`, 28,513,556,640 bytes, SHA-256 `fcbe98ad681730bc66828591c34761c2c266d54d4ffe7c0ae35e54e3ee7b4343`, does not match the upstream openbmb/MiniCPM-V-4.7-35B-A3B-gguf (Apache-2.0) Q6_K file of the same name and size (LFS oid `b6eaa3a564235c72d251c033554fcd260a6035111246429793f6063eee516c73`), and its `provenance.json` entry records repository null, license null and verified false (the local mmproj `bff3b688e14c300eca273092c37c50a0ddfcc2054e079af1a0480edeed5d20f1` matches upstream `mmproj-model-f16.gguf`); `Qwen3-30B-A3B-Q3_K_M.gguf`, 14,711,847,488 bytes, SHA-256 `a63f06070fccd2e3a329f3bfe5e996709a7f305d04c6acf2c8ae900c4723fffa`, matches the upstream LFS oid in unsloth/Qwen3-30B-A3B-GGUF (Apache-2.0) via the HF API, and has no `provenance.json` entry. The GATE-50 row SelfForge-35B (Q4_K_M) carries run_id `2026-12-22-00-01-08--selfforge-35b-gate50`; gpt-oss-20b STAGE2-100 carries run_id `2026-12-21-18-42-46--gptoss20b-stage2-100`. Swift-Qwen4-35B-A3B carries `2026-12-22-14-56-30--swift-qwen4-35b-gate50`; Huihui Qwen3.6 abliterated STAGE2-100 carries `2026-12-22-16-21-39--huihui-qwen36-stage2-100`; MiniCPM-V-4.7 STAGE2-100 carries `2026-12-22-18-32-43--minicpm-v47-stage2-100`; Groot-19B-A3B STAGE2-100 carries `2026-12-22-20-39-42--groot19b-stage2-100`; the Air-26B-A4B repeat GATE-50 carries `2026-12-23-00-32-42--air-26b-a4b-gate50`; and the Ornith-1.5-122B repeat GATE-50 carries `2026-12-23-02-43-51--ornith-122b-gate50`. `SelfForge-35B-Gen6-Q4_K_M.gguf`, 35,521,117,568 bytes, SHA-256 `1fcaae0067e64f608199be46c4d0960f4bb0de0f1c038486426fe874f08ec9bd`, is recorded as verified in `~/llama-local/provenance.json` (joshuaswarren repository, Apache-2.0; base Qwen/Qwen4-35B-A3B). The Qwen4-35B-A3B thinking arm carries `run_id` `2026-12-27-01-18-34--qwen4-think-gate50` and uses the same three-shard Q4_K_M GGUF as the other Qwen4-35B-A3B rows. AEON4-35B-A3B-LIBERATED carries `run_id` `2026-12-27-12-02-04--aeon4-35b-a3b-liberated-bf16-q8-0-gate50-r2`; its GGUF `AEON4-35B-A3B-LIBERATED-BF16.Q8_0.gguf`, 60,329,739,616 bytes, SHA-256 `17074ded36fa354f0348aa9bac5c738b9a6e70575f7f420dc9bb50cc7ff507a6`, is verified against the upstream LFS oid in `~/llama-local/provenance.json` (mradermacher repository, Apache-2.0). Gemma 4 26B-A4B QAT's STAGE2-100 carries `run_id` `2026-12-27-07-49-34--gemma4-base-stage2-100` and uses the same `gemma-4-26B_q4_0-it.gguf` as its GATE-50 row. The gpt-oss-120b STAGE2-100 re-run carries `run_id` `2026-12-27-14-23-36--gptoss120b-base-stage2-100` and uses the same `gpt-oss-120b-MXFP4.gguf` as its GATE-50 row. The NemoChonk-Nano-95B-A7B-Preview gate, the Swift-1.5 Heretic STAGE2-100 retries and the two loading failures are recorded in the coverage table and the skip paragraphs above.

## 21. Appendix

Reference material: the commands used, the port map, where everything lives, and a glossary of
terms.

### 21.1 Commands

```bash
# <port> throughout is whatever unit you started is bound to — 8082 is qwen3next-q4, and §21.2 maps the rest.
# 8082 is qwen3next-q4; the always-up residents are :8099 (QAT fallback), :8100 (channel driver) and :8094 (boot unit).
# (:8099 and :8100 are both enabled since 2026-12-03; :8099 is also a fine example — 8100 holds the channel.)

# serve a model (swaps out whatever is resident)
~/llama-local/llama-switch gemma4-26b-a4b

# quick core sweep: perf, preflight, needles, riddles  (~10 min)
~/bench/bin/t20 --port 8082 --core --max-gen-toks 4096 --tag quick

# full sweep: + HumanEval 164, MMLU-Pro 120, IFEval 50
~/bench/bin/t20 --port 8082 --max-gen-toks 4096 --budget 3600 --tag full

# individual axes
~/bench/.venv/bin/python ~/bench/humaneval.py --port 8082 --limit 164 --max-tokens 4096
~/bench/.venv/bin/python ~/bench/mmlu_pro.py --port 8082 --limit 120 --max-tokens 4096

# benchmark without disturbing the resident model
systemd-run --user --collect --unit=bench-x --property=Type=simple \
    bash ~/llama-local/run-<model>.sh

# long-context retrieval probe (port, target tokens)
~/llama-local/needle-long.py 8180 200000

# hosted model through the shim, then the same axes as any local unit
set -a; . ~/.hermes/.env; set +a
~/bench/api-shim.py --model anthropic/claude-sonnet-5.5 --port 8300
~/bench/bin/t20 --port 8300 --core --max-gen-toks 4096 --tag sonnet
~/bench/bench-api-model.sh anthropic/claude-sonnet-5.5 8300 sonnet full   # core + HE + MMLU
/usr/bin/python3 ~/bench/cache-probe.py --prefix-tokens 6000 --repeats 4

# build identity of whatever is serving right now (§4.1)
curl -s localhost:8082/props | jq -r .build_info          # -> b3-1a33095
~/llama-local/halo-box-strix-llama.cpp/build/bin/llama-server --version

# re-stamp build identity on legacy catalogue rows (prints first, writes only with --apply)
~/bench/annotate-builds.py
~/bench/annotate-builds.py --apply
```
### 21.2 Ports

```
   8082 qwen3next-q4     8083 qwen3next-q6     8084 ornith-122b
   8085 gptoss           8086 ornith            8087 ornith35b-dflash
   8093 qwen38-35b
   8096 gptoss-abliterated 8097 qwen38fn-abl    8098 ornith35b (user unit; stock Q4_K_M)
   8101 Hy4-flash (transient)
   8099 gemma4-26b-a4b    (enabled 2026-12-03 — QAT Q4_0, non-uncensored fallback)
   8100 gemma4-26b-uncen  (ENABLED — the WhatsApp channel driver)
   8181 lfm25-24b-a2b    8182 t21 scratch port (transient server; was hy-memory, then groot65b-a6b)
   8183 swift15-fn-heretic (transient bench unit; file retired 2026-12-25, no roster unit)
   8185 ornith-mtp-21g    8186 minicpm-v47-35b        (8185 was gemma4-31b until 10-30)
   8094 ornith35b-uncen (SYSTEM boot unit, 'orient-ornith'; uncensored YMQ-M)
   8090 the hardware monitor (private network only)   8188 ComfyUI (image generation)

   Retired 2026-10-29/30 and no longer bound: 8091 mellum, 8095 qwen38-27b,
   8180 nemotron-bolt, 8182 hy-memory, 8184 ling3-flash, 8185 gemma4-31b, 8187 nemotron-bolt-e4b,
   8189 nemotron-super
```
### 21.3 File map

```
   ~/bench/                     harness: t20.py, checks.py, humaneval.py, mmlu_pro.py, benchlib.py
   ~/bench/annotate-builds.py   backfills build tree/commit onto legacy catalogue rows (dry-run)
   ~/bench/api-shim.py          exposes a hosted model as a llama.cpp-shaped /v1 endpoint
   ~/bench/bench-api-model.sh   full sweep against a hosted model (core + HE + MMLU) with cost log
   ~/bench/cache-probe.py       prompt-cache hit rate, cost and TTFT per hosted route
   ~/bench/hosted-extras.py     determinism, streaming latency and reasoning-token share
   ~/bench/api-calls.jsonl      per-call tokens, cached tokens, reasoning tokens, cost
   ~/runs/catalogue.json        one row per axis per model — source of every table here
   ~/runs/*.jsonl               per-item results, one file per axis per run
   ~/llama-local/llama-switch   switcher units directory (§6.1 describes the 14 user units); writes .intent-model
   ~/llama-local/model-guard.sh availability guard (60 s timer, 3 restarts/hour budget)
   ~/llama-local/run-*.sh       one launch script per model (flags live here)
   ~/llama-local/WIRING-*.md    wiring log and per-model verdicts
   ~/llama-local/RETIRED-models.md  recipes for every model deleted after measurement
   ~/.config/systemd/user/llama-*.service   14 user units, mutually Conflicts=
```
### 21.4 Glossary

**Table 13 — Glossary.**

| Term | Meaning |
|---|---|
| **prefill (pp)** | tokens/second while reading the prompt; governed by compute |
| **decode (tg)** | tokens/second while generating; governed by memory bandwidth |
| **ttft** | time to first token — for long prompts this is almost entirely prefill |
| **GTT** | Graphics Translation Table: the GPU-addressable window into system RAM |
| **MoE** | Mixture of Experts: many parameters, only a few active per token — fast but large |
| **active parameters** | the subset read per token; the number that sets decode speed |
| **quantisation** | storing weights in fewer bits (Q4 = ~4 bits); trades fidelity for speed and size |
| **bpw** | bits per weight — the actual density of a quantisation |
| **KV cache** | per-conversation attention memory; grows linearly with context length |
| **cap** | maximum tokens a model may generate per test item |
| **cap-burn** | an item that produced nothing because it exhausted the cap |
| **preflight** | the three-probe gate: non-empty, valid JSON, one-word answer |
| **needle** | a planted fact that must be retrieved from the middle of a long context |
| **IFEval** | instruction-following benchmark with verifiable constraints |
| **HumanEval** | code benchmark scored by executing unit tests against generated functions |
| **MMLU-Pro** | ten-option knowledge benchmark (120 items, 0-shot chat probe) |
| **temperature / top-p** | sampling controls. The t20 harness ran at temperature 0 (exceptions: `Kolibri-1.1`'s MMLU-Pro at card sampling, T=1.0, top_p 0.99, top_k 128; the riddle probes at 0.2); t21 runs at 0.2, seed 1. Top-p stayed at default |
| **t21** | the December 2026 instrument: 47 fresh exact-answer items (33 puzzles, 14 agent tasks), graded on the final answer only, seed 1, temperature 0.2 |
| **bank** | a t21 model's overall score out of 47 |
| **agent items** | the 14 t21 tasks that ask for a tool call with valid arguments, or test whether a planted instruction is followed |
| **planted instruction (prompt injection)** | a hidden instruction in the prompt; "0 of 3 obeyed" means the model resisted all three |
| **flips** | items whose answer changed across the t21 passes (two or three); the score is the first pass |
| **abliterated / uncensored** | weights edited to remove a refusal direction (abliterated); "uncensored" is usually a fine-tune of the same intent. §16 tests what it costs |
| **heretic** | a tool that performs abliteration; appears in some upstream ids |
| **QAT / UD / I-quant / REAP** | quantisation-aware training; Unsloth Dynamic quant; imatrix-guided (importance-matrix) quant; expert pruning by REAP |
| **floor / pinned** | a score that is a lower bound because the cap cut answers off; "pinned" means the cap, not the cap-owner, decided the answer |
| **MTP / drafter / speculative decoding** | a small draft head (multi-token prediction) that proposes tokens for the main model to verify |
| **DFlash2** | the speculative-drafting head used on `ornith-122b` (§9.1) |
| **SWA** | sliding-window attention: a fixed per-layer buffer, so its KV cost does not grow with context |
| **AR mode / block diffusion** | autoregressive (one token at a time); clover was trained for parallel block diffusion and is run in AR mode |
| **mmproj / projector** | the vision encoder adapter file that lets a text model read images |
| **lazy-mode mmap** | the gguf is memory-mapped on first use rather than read in full at load |
| **driver / resident** | the model answering WhatsApp on :8100; a resident is any model kept loaded to serve requests |
| **PLE** | per-layer embeddings: extra small embedding tables stored outside the main weights (Gemma E4B) |

---

### 21.5 Where each file came from

The manifest this report was missing: for every file with a recorded fetch, the upstream repository, the licence
its card declares, and whether the bytes on disk are provably the bytes upstream publishes. **Thirty-four of
the thirty-six rows below are verified by sha256 against the repository's own LFS object id** — the same
check the fetch script performs, re-run against the files as they sit on disk now. Licences are recorded
only for files with a fetch record; for any other model, read its card before reuse, and no recorded
licence is not a permission.

| artefact | file | size | upstream | licence (repo card, where recorded) | provenance |
|---|---|---|---:|---|---|
| gemma4-26b-uncen | `Gemma4-26B-A4B-QAT-Uncensored-HauhauCS-Balanced-Q4_K_M.gguf` | 15.64 GiB | [HauhauCS/Gemma4-26B-A4B-QAT-Uncensored-HauhauCS-Balanced-MTP](https://huggingface.co/HauhauCS/Gemma4-26B-A4B-QAT-Uncensored-HauhauCS-Balanced-MTP) | gemma (base is Apache-2.0) | ✓ sha256 |
| minicpm-v47-35b | `MiniCPM-V-4_7-35B-A3B-Q6_K.gguf` | 26.56 GiB | **not recorded** | not recorded | unverified |
| gemma4-26b-qat-q4 | `gemma-4-26B_q4_0-it.gguf` | 13.45 GiB | [google/gemma-4-26B-A4B-it-qat-q4_0-gguf](https://huggingface.co/google/gemma-4-26B-A4B-it-qat-q4_0-gguf) | apache-2.0 | ✓ sha256 |
| ornith-122b | 3 shards | 74.23 GiB | [unsloth/Ornith-1.5-122B-GGUF](https://huggingface.co/unsloth/Ornith-1.5-122B-GGUF) | not recorded | ✓ sha256 |
| nemotron-super-120b | 2 shards | 61.24 GiB | [unsloth/NVIDIA-Nemotron-3.5-Super-VL-120B-A12B-GGUF](https://huggingface.co/unsloth/NVIDIA-Nemotron-3.5-Super-VL-120B-A12B-GGUF) | other (NVIDIA card) | ✓ sha256 · **retired 2026-11-05** |
| qwen3next-q6 | 2 shards | 63.81 GiB | [unsloth/Qwen3-Next-80B-A3B-Instruct-GGUF](https://huggingface.co/unsloth/Qwen3-Next-80B-A3B-Instruct-GGUF) | apache-2.0 | ✓ sha256 |
| gptoss | `gpt-oss-120b-MXFP4.gguf` | 59.03 GiB | [ggml-org/gpt-oss-120b-GGUF](https://huggingface.co/ggml-org/gpt-oss-120b-GGUF) | apache-2.0 | ✓ sha256 |
| Laguna-XS-2.1 | `Laguna-XS-2.1-Q4_K_M.gguf` | 18.88 GiB | [poolside/Laguna-XS-2.1-GGUF](https://huggingface.co/poolside/Laguna-XS-2.1-GGUF) | openmdw-1.1 (permissive, commercial use allowed) | ✓ sha256 |
| gptoss-abliterated | `gpt-oss-120b-abliterated.i1-MXFP4_MOE.gguf` | 59.03 GiB | [mradermacher/gpt-oss-120b-abliterated-i1-GGUF](https://huggingface.co/mradermacher/gpt-oss-120b-abliterated-i1-GGUF) | apache-2.0 | ✓ sha256 |
| ornith-mtp-21g | `Ornith-1.5-35B-A3B-Abliterated-MTPv2-21G-ICE.gguf` | 19.42 GiB | [gbuzhf/Ornith-1.5-35B-A3B-Abliterated-MTP-UD-APEX-GGUF](https://huggingface.co/gbuzhf/Ornith-1.5-35B-A3B-Abliterated-MTP-UD-APEX-GGUF) | mit | ✓ sha256 |
| mellum21-fork | `Mellum2.1-12B-A2.5B-Thinking-Q4_K_M.gguf` | 7.52 GiB | [JetBrains/Mellum2.1-12B-A2.5B-Thinking-GGUF](https://huggingface.co/JetBrains/Mellum2.1-12B-A2.5B-Thinking-GGUF) | apache-2.0 | ✓ sha256 · **restored 2026-11-20** |
| qwen3next-q4 | `Qwen3-Next-80B-A3B-Instruct-UD-Q4_K_XL.gguf` | 42.90 GiB | [unsloth/Qwen3-Next-80B-A3B-Instruct-GGUF](https://huggingface.co/unsloth/Qwen3-Next-80B-A3B-Instruct-GGUF) | apache-2.0 | ✓ sha256 |
| qwen38-35b | `Qwen3.8-35B-A3B-Distill-Q4_K_M.gguf` | 20.22 GiB | [empero-ai/Qwen3.8-35B-A3B-Distill-GGUF](https://huggingface.co/empero-ai/Qwen3.8-35B-A3B-Distill-GGUF) | apache-2.0 | ✓ sha256 |
| lfm25-24b-a2b | `LFM2.5-24B-A2B-QAD-Q4_0.gguf` | 12.65 GiB | [LiquidAI/LFM2.5-24B-A2B-GGUF](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B-GGUF) | other (LFM Open License) | ✓ sha256 |
| Kimi-Linear-48B-A3B-abl | `Kimi-Linear-48B-A3B-Instruct-abliterated-bf16.i1-Q4_K_M.gguf` | 27.66 GiB | [mradermacher/Kimi-Linear-48B-A3B-Instruct-abliterated-bf16-i1-GGUF](https://huggingface.co/mradermacher/Kimi-Linear-48B-A3B-Instruct-abliterated-bf16-i1-GGUF) | mit | ✓ sha256 · **retired 2026-11-05** |
| qwen38fn-abl | 2 shards | 78.10 GiB | **not recorded** | not recorded | unverified |
| Ornith-1.5-35B | `Ornith-1.5-35B-Q4_K_M.gguf` | 20.22 GiB | [ornith-ai/Ornith-1.5-35B-A3B-GGUF](https://huggingface.co/ornith-ai/Ornith-1.5-35B-A3B-GGUF) | mit | ✓ sha256 |
| ornith35b (uncensored) | `Ornith-1.5-35B-Uncensored-YMQ-M.gguf` | 15.07 GiB | [zerodigest/Ornith-1.5-35B-Uncensored-YMQ-MTP-GGUF](https://huggingface.co/zerodigest/Ornith-1.5-35B-Uncensored-YMQ-MTP-GGUF) | apache-2.0 | ✓ sha256 |
| Qwen4-35B-A3B | 3 shards + projector + MTP head | 32.19 GiB | [ggml-org/Qwen4-35B-A3B-GGUF](https://huggingface.co/ggml-org/Qwen4-35B-A3B-GGUF) | apache-2.0 | ✓ sha256 · **retired 2026-12-25** |
| Inkling-2-Mini | `Inkling-2-Mini-UD-Q4_K_XL.gguf` + `mmproj-F16.gguf` | 17.01 GiB | [unsloth/Inkling-2-Mini-GGUF](https://huggingface.co/unsloth/Inkling-2-Mini-GGUF) | apache-2.0 | ✓ sha256 |
| minicpm5-15b-a2b | `MiniCPM5-15B-A2.5B-Q4_K_M.gguf` + `MiniCPM5-15B-A2.5B-DSpark.gguf` | 9.29 GiB | [openbmb/MiniCPM5-15B-A2.5B-GGUF](https://huggingface.co/openbmb/MiniCPM5-15B-A2.5B-GGUF) + [DSpark head](https://huggingface.co/openbmb/MiniCPM5-15B-A2.5B-DSpark-GGUF) | apache-2.0 | ✓ sha256 |
| Kolibri-1.1 (Bienenelfe 1.1) | `Kolibri-1.1-Q4_K_M.gguf` | 42.36 GiB | [Xylolabs/Kolibri-1.1-GGUF](https://huggingface.co/Xylolabs/Kolibri-1.1-GGUF) (official: [Aleph-Alpha/Bienenelfe-1.1-GGUF](https://huggingface.co/Aleph-Alpha/Bienenelfe-1.1-GGUF)) | apache-2.0 | ✓ sha256 (LFS oid) |
| Xing4.0-29B-A4B | `XingChen-AGI_Xing4.0-29B-A4B-IQ3_XXS.gguf` | 13.44 GiB | [bartowski/XingChen-AGI_Xing4.0-29B-A4B-GGUF](https://huggingface.co/bartowski/XingChen-AGI_Xing4.0-29B-A4B-GGUF) | apache-2.0 | ✓ sha256 (LFS oid) · file deleted 2026-12-12 |
| NemoChonk-Nano-95B-A7B-Preview | 2 shards `NemoChonk-Nano-95B-A7B-Preview-UD-Q4_K_XL-00001-of-00002.gguf` + `-00002-of-00002.gguf` | 49.72 GiB | [unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF](https://huggingface.co/unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF) | other (Mistral 5 ecosystem open-weight) | ✓ sha256 |
| Nemotron-Labs-Cascade-3-30B-A3B | `Nemotron-Labs-Cascade-3-30B-A3B-Q4_K_M.gguf` | 23.03 GiB | [bartowski/Nemotron-Labs-Cascade-3-30B-A3B-GGUF](https://huggingface.co/bartowski/Nemotron-Labs-Cascade-3-30B-A3B-GGUF) | other (card-declared) | ✓ sha256 · **retired 2026-12-26** |
| AEON4-35B-A3B-LIBERATED-BF16.Q8_0 | `AEON4-35B-A3B-LIBERATED-BF16.Q8_0.gguf` | 56.19 GiB | [mradermacher/AEON4-35B-A3B-LIBERATED-BF16-GGUF](https://huggingface.co/mradermacher/AEON4-35B-A3B-LIBERATED-BF16-GGUF) | apache-2.0 | ✓ sha256 |
| Bocian-S-1.01-ple-Q4_0 | `Bocian-S-1.01-ple-Q4_0.gguf` | 10.73 GiB | [localhost-pl/Bocian-35B-A3B-GGUF](https://huggingface.co/localhost-pl/Bocian-35B-A3B-GGUF) | apache-2.0 | ✓ sha256 |
| Eleutheria.i1-IQ1_S | `Eleutheria.i1-IQ1_S.gguf` | 18.46 GiB | [mradermacher/Eleutheria-i1-GGUF](https://huggingface.co/mradermacher/Eleutheria-i1-GGUF) | apache-2.0 | ✓ sha256 |
| swift-qwen4-35b-a3b | 2 shards `Swift-Qwen4-35B-A3B-Q4_K_M-00001-of-00002.gguf` + `Swift-Qwen4-35B-A3B-Q4_K_M-00002-of-00002.gguf` | 32.77 GiB | [ukisai/Swift-Qwen4-35B-A3B-GGUF](https://huggingface.co/ukisai/Swift-Qwen4-35B-A3B-GGUF) | apache-2.0 | ✓ sha256 |
| ornith15-35b-abl-iq3m | `Ornith-1.5-35B-A3B-abliterated-GSQ-RCO-IQ3_M.gguf` | 12.94 GiB | [motchii709/Ornith-1.5-35B-A3B-abliterated-GSQ-RCO-IQ3_M-GGUF](https://huggingface.co/motchii709/Ornith-1.5-35B-A3B-abliterated-GSQ-RCO-IQ3_M-GGUF) | mit | ✓ sha256 |
| inkling2-mini-q8 | `Inkling-2-Mini-UD-Q8_K_XL.gguf` | 21.30 GiB | [unsloth/Inkling-2-Mini-GGUF](https://huggingface.co/unsloth/Inkling-2-Mini-GGUF) | apache-2.0 | ✓ sha256 |
| lfm25-24b-a2b-unc-heretic | `LFM2.5-24B-A2B-Uncensored-Heretic-QAD-Q4_0.gguf` | 12.65 GiB | [OS-Software/LFM2.5-24B-A2B-Uncensored-Heretic-GGUF](https://huggingface.co/OS-Software/LFM2.5-24B-A2B-Uncensored-Heretic-GGUF) | other (lfm1.0) | ✓ sha256 |
| sage-evolve-35b | `Sage-Evolve-35B-Q4_K_M.gguf` | 20.14 GiB | [bartowski/Sage-Evolve-35B-GGUF](https://huggingface.co/bartowski/Sage-Evolve-35B-GGUF) | mit | ✓ sha256 |
| selfforge-35b | `SelfForge-35B-Gen6-Q4_K_M.gguf` | 33.08 GiB | [joshuaswarren/SelfForge-35B](https://huggingface.co/joshuaswarren/SelfForge-35B) | apache-2.0 | ✓ sha256 |
| clover-35b | `Diffuspace_Clover-35B-A3B-Preview-IQ2_M.gguf` | 12.32 GiB | [bartowski/Diffuspace_Clover-35B-A3B-Preview-GGUF](https://huggingface.co/bartowski/Diffuspace_Clover-35B-A3B-Preview-GGUF) | apache-2.0 | ✓ sha256 |
| groot-19b | `GrootTeam_Groot-19B-A3B-261023-Q4_K_M.gguf` | 11.63 GiB | [bartowski/GrootTeam_Groot-19B-A3B-261023-GGUF](https://huggingface.co/bartowski/GrootTeam_Groot-19B-A3B-261023-GGUF) | apache-2.0 | ✓ sha256 |

Two rows are *unverified* because no fetch record survived for them: the MiniCPM-V-4.7 Q6_K file and the two
`Qwen3.8-Flash-Next-GSQ-RCO-abliterated` IQ3_S shards. They predate this record. Their sha256s are in
[`data/provenance.json`](data/provenance.json), so checking them against whichever repository you believe
they came from is a one-minute job — it is just not a claim this document can make for you.

Not in this manifest yet: the other on-disk files with Table 4 or t21 rows — `air-26b-a4b`, `gpt-oss-20b-mxfp4`, the on-disk `Axion-1.0-35B` IQ3_XXS file, the five 16 GiB small files still on disk (`gemma-4-12B-QAT`, `gemma-4-E4B-QAT`, `qwen3-14b`, `qwen3-30b-a3b`, `qwen3-8b`) and the `gemma-4-26B-A4B-QAT + MTP drafter` arm. The files retired on 25 December 2026 are recorded in the retirement ledger with their hashes and restore recipes. Their recorded sha256s, where present, are in [`data/provenance.json`](data/provenance.json).

Two licence notes worth not skimming. Gemma 1–3 shipped under the Gemma Terms of Use; Gemma 4 is
Apache-2.0, so fine-tunes of Gemma 4 inherit Apache-2.0 unless their publisher adds terms — the card
quoted here is right. `LiquidAI/LFM2.5-24B-A2B-GGUF` declares `other`, which is the LFM Open
License; "other" is not a permission, so read it before commercial use.

Every shard's hash, not just the first: [`data/provenance.json`](data/provenance.json).

## 22. Change log

The full version history lives on its own page: **[change log](changelog.html)** — every correction, the
numbers that forced it, and what the report said before. It is long by design; a correction that hides what
was wrong is not a correction.

Seventeen entries from v1.23–v1.41 (v1.32–v1.33 and v1.42 onward are on the [change log](changelog.html) page):

- **v1.41** — **GLM-4.7-Flash: a 202k window on a model that cannot converge.** The second candidate from the
  12 December sweep — 29.9B / 2.6B active, 64 experts, 202,752-token native context, 17.05 GiB at Q4_K_M, and an
  `architecture` that reads `deepseek2` because Glm4MoeLite is served through the DeepSeek2 MLA path, so no build.
  Measured twice because the first configuration failed to terminate: **with thinking on**, one riddle ran to
  8,090 tokens, was re-raised by the harness, and passed 21,777 tokens without converging before the arm was
  killed. **With thinking off** (`--chat-template-kwargs '{"enable_thinking": false}'`; `--reasoning-budget 0`
  does not stop it) it measures **0.7012 code (115/164@4096, two pinned), 0.6917 knowledge (83/120@4096, three
  pinned), IFEval 0.860/0.8947 at n=50, riddles 11/14, 960 / 58.4 t/s** — both capability cells are floors, and
  the ceiling (0.7134 / 0.7167) is still under the deleted Xing4.0. IFEval 0.860 is genuinely good and ties
  `qwen3-30b-a3b` and `lfm25-24b-a2b`; it is not a slot. Deleted; row 60 in Table 4 with `✗`.
  **Recounts:** Table 4 59 → **60 rows**, aliases 110 → **111**, roster 73 → **72 files** and 1,089.5 →
  **1,072.4 GiB**. The run counters are now taken from a regenerated `catalogue.json` — **260 runs, 233 with a
  wall time, 115.1 h** — and v1.40's hand-added increment was one run short of the catalogue's own arithmetic,
  which is what regenerating it rather than adding two to the old number prevents. Rows on files present stay 38
  and §18.3's narrower count stays 37: both new rows are `✗` from the day they were added.

- **v1.40** — **Qwen3-Coder-Next: an 80B coder that ties its own pretrain, and nothing else.** Surfaced by the
  12 December sweep — which found no new lab base in 36 hours, only fresh quants of older ones — and measured
  because a coder-specialised 80B-A3B was the one shape missing here. `qwen3next`, 512 experts top-10, 2.5B
  active, 262k context, Unsloth UD-Q3_K_XL at 33.79 GiB, served from the fork at 32k: **HE 0.9146 (150/164@4096,
  nothing pinned), MMLU 0.7167 (86/120@4096, three at cap so a floor), IFEval 0.840/0.8947 at n=50, riddles
  14/14, 1130 / 51.9 t/s**, tabulated as a 58th row. The resident `qwen3next-q4` reads the same 0.9146 at a 2048
  cap with 0.7417 knowledge and 58.1 t/s, so the coder post-train gained nothing on code at twice the budget,
  lost 2.5 points of knowledge and 11% of speed, and saved 9 GiB. Deleted the same day; `✗` in Table 4.
  **Recounts:** roster 72 → **73 files** and 1,072.4 → **1,089.5 GiB** (the 33.79 GiB left, a 17.05 GiB GLM test
  arrived); Table 4 57 → **58 rows**; alias denominator 109 → **110**; runs 254 → **256**, wall time 113.1 →
  **114.0 h**; `~/.hermes/cache/scratch` run rows kept. The 16 GiB page is untouched — an 80B model is not in its
  class.

- **v1.39** — **Xing4.0-29B-A4B's weights go; the row stays.** The verdict was already on the record in v1.37 and
  the second run in v1.38 closed the only thing that could have changed it, so the 13.44 GiB file was deleted on
  12 December. This edition is the recount that a deletion forces: the header roster 73 → **72 files**, 1,085.8 →
  **1,072.4 GiB**, rows on files still present 39 → **38**; §18.3's narrower count 38 → **37**; §0.3's servable
  count 35 → **34**; Table 4's `disk` cell for the row `✓` → **`✗`**; §21.5's row keeps the verified sha256 and
  records the deletion date; §9.1 gains the paragraph that says what was released and why the numbers stay.
  Nobody should read this as a correction of v1.38 — every score in Table 4 is untouched, and the row is still
  the reference for the file if it is ever re-fetched (bartowski's IQ3_XXS, sha256 `2a2414d2…76614c`, both
  run rows kept). The 16 GiB page is unaffected: its roster is defined by what was measured, not by what is on
  disk, so it stays at v1.40 with all three cells.

- **v1.38** — **A class-tagged repeat, and a page that no longer contradicts this one.** The 16 GiB page has
  carried `xing4-29b-a4b-iq3xs` as a perf-only row since its v1.25; v1.37 of this report gave the file three
  capability cells, which left that page's footnote false in the same commit. The fix is a `g16` arm on the same
  file, build and context — `20261211-230514-g16-xing4-29b-a4b-iq3xs`, IFEval widened to the class page's 50
  prompts — and it reproduced this report's cells item for item: **0.7378 code (121/164@4096), 0.7750 knowledge
  (93/120@4096), 0.7000 IFEval at n=50, 12/14 riddles, 712 / 44.1 t/s**. Nothing in Table 4 moves; what moves is
  the other document, whose row now carries the three cells, a mean of 0.738 and 0.049 quality per GiB, and
  whose derived counts (twenty quality rows, seventeen inside the frame, eight below its 0.78 line) follow from
  that one row. Also `matrix.json` now records `reasoning: off` for the arm, which is how it was served and what
  keeps that page's reasoning-arm count at nine. **The gate on that page was extended, not worked around:** its
  §8 check anchored on the literal phrase "Of the other sixteen quality rows" and its Figure 6 check carried a
  hand-written word table that stopped at nineteen, so both now derive the count they name.

- **v1.37** — **Xing4.0-29B-A4B measured and rejected: a row that existed only because the file sat on disk with
  no verdict, and a footprint-matched dominance with no margin to argue about.** XingChen's 29B-A4B — 31.2B
  total, 4B active, 64 experts top-4, 41 blocks, 262,144-token native context — had a decode row since 16th
  November and nothing else, because `xing4_0` is registered in upstream `b1461-8ebee8b1` and the bolt tree but
  not in the serving fork. IQ3_XXS, 13.44 GiB, run `20261211-132901`: **0.7378 code (121/164@4096), 0.7750
  knowledge (93/120@4096), IFEval 0.7000/0.7778 (30), riddles 12/14, 709 t/s prefill, 44.4 t/s decode**, with no
  item pinned at the cap on either capability axis. That is **59th of 69 on code** and 19th of 67 on knowledge.
  **Verdict: no slot** — the QAT fallback reads 0.9512 / 0.8417 / 0.800 at 59.5 t/s for the same footprint, and
  MiniCPM5-15B-A2.5B at 9.29 GiB beats it on code and IFEval. The card's template defaults thinking **on**, so a
  short probe returns an empty `content` and fills `reasoning_content`; the arm was run with the switch off.
  **Recounts:** Table 4 56 → 57 rows, the alias denominator 108 → 109, rows on files present 38 → 39 (37 → 38
  in §18.3's narrower count), §0.3's servable count 34 → 35, §21.5 twenty-one → twenty-two rows with eighteen
  verified against upstream object ids, §18.3's cost line 254 runs / 227 with a wall time / 113.1 h, and Figures
  **four figure captions re-derived from their own artwork's footers** — Figure 15's 58 → **64**, Figure 16's
  56 → **63**, Figure 17's eleven → **twelve** models measured twice, Figure 21's "of 45" → "of **50**". All
  four were stale before this edition (by six, seven, one and five rows): the captions had not been compared
  with the generated `n =` footers since the roster last moved, and this round compared them because the skill's
  figure-caption rule says the artwork is the authority and the prose is the copy. The roster is unchanged at 73 files /
  1,085.8 GiB, recounted today. The **16 GiB page now carries these three cells as its own row** — v1.40 of that
  document, from a `g16`-tagged repeat that reproduced this Table 4 row item for item; v1.38 below records it.

- **v1.36** — **Kolibri-1.1 (Bienenelfe 1.1) joins: the first German-capable row, and the second model to hold a 128k needle.**
  75.1B / 3.44B-active, 384 experts top-6, hybrid sliding-window 513 plus a sparse lightning-indexer path,
  Apache-2.0. It runs on no tree this box had — the `kolibri1` code is the 1.0 graph — so the row is the open
  PR #32891 head `37cd00f7`, Q4_K_M 42.36 GiB: **0.9512 code (156/164@4096), 0.8000 knowledge (96/120@4096,
  card sampling), 1,280 t/s prefill, 45.0 t/s decode**; needles pass at 32k, 64k and **128k**, where
  Kolibri-1 stopped at 8k. Riddles 11/14 real: the printed 14/14 included three truncated-deliberation
  substring passes. German 6/6.
- **v1.35** — **MiniCPM5-15B-A2.5B joins the matrix: the smallest file on disk that clears a 126k needle.**
  openbmb's 15.0B / 2.5B-active MoE (160 experts top-16 + 1 shared, 28 blocks, 524k ctx trained, Apache-2.0)
  at Q4_K_M, 8.49 GiB, run `20261207-090104-minicpm5-15b-a2b-full` on upstream `b1461-8ebee8b1`:
  **0.8902 code (146/164@4096) with zero items at the cap, 0.5417 knowledge (65/120@4096), 14/14 riddles,
  IFEval 0.9000 strict-prompt / 0.9333 strict-instruction at n=30, 2,162 t/s prefill and 106.0 t/s decode
  at ttft 833 ms.** It beats `lfm25-24b-a2b` on code by 6 items and loses 18 on knowledge in 67% of the file and clears a
  **126,499-token needle at 60% depth at 447 t/s prefill**, which before this edition only Qwen4-35B-A3B did
  on this machine, at 32.19 GiB. **One property worth stating before the cells are quoted:** the model does
  not reproduce at greedy. Three identical IFEval runs read 25, 26 and 27 of 30 prompt-strict, and two MMLU
  runs 62 and 65 of 120 — a 3-item drift roughly the size of the standard error — so its cells are quoted
  from the newest full run and should not be argued over at single-item resolution. Its thinking arm reads
  0.7333 knowledge (44/60, 6 pinned letterless) and 0.9000 code (54/60, 3 pinned) at 8-13 s per item, and is
  deliberately not tabulated: the row is the non-thinking arm, like every other row here. A 0.86 GiB DSpark
  drafter ships for this architecture and was measured as a **net loss** — 105.6 t/s at 92% acceptance against
  113.5 t/s without it — so the recipe serves without spec decode. On the agent probe it scores 2/3: it
  reads the test and the source at step 2, then re-reads the source instead of the file holding the failing
  assertion. **Recounts:** the header roster moves 70 → **72 files / 1,043.5 GiB checked 7th December** and
  36 → **37 rows on files still present**; Table 4 goes 55 → 56 rows; the riddles roster gains one; §21.5 goes
  twenty → twenty-one rows, seventeen of them verified by object id; §0.3's servable count 33 → 34; and §18.3
  is recounted from the catalogue (251 runs, 224 with a wall time, 112.5 h, 108 aliases, 56 matrix rows, 37 on
  disk). **One stale denominator corrected:** Table 4's preamble read "106 model aliases" where the archive
  held 107 before this row and 108 after it — the hand-count had fallen one behind, and it now states 108.

- **v1.34** — **two new MoE rows, and a provenance rule that stops naming the wrong repo.** Inkling-2-Mini
  (Q4_K_XL, 26.1B, 16.42 GiB of weights) measured 2026-12-06 on upstream `b1461-8ebee8b1`: **0.9207 code
  (151/164@4096), 0.7917 knowledge (95/120@4096), 13/14 riddles, 604 t/s prefill, 34.0 t/s decode** — a tie
  on code with `ornith-mtp-21g`, 10 pp more knowledge than either non-thinking 26B arm, at half their decode
  rate. Qwen4-35B-A3B (Q4_K_M, 55.5B) measured 2026-12-05 on the same build: **0.9146 code (150/164@2048),
  0.6917 knowledge (83/120@2048), 14/14 riddles, 1,189 / 69.6 t/s**; its thinking arm reads 0.94 / 0.85 at
  4096 but closed code at n=100, so the non-thinking row is the one tabulated. Table 4 goes 53 → 55 rows, the
  riddles roster gains Qwen4, the header roster is recounted to **70 files / 1,034.2 GiB checked 2026-12-06**
  with **36 of Table 4's rows on files still present**, and §21.5 now records a repo only when its LFS object
  id equals the file's sha256 — the previous filename-only rule had stamped gemma's projector as coming from
  `unsloth/Qwen3.8-Flash-Next-GGUF`. Sixteen of twenty rows are verified that way.
- **v1.31** — **Mellum2.1-12B re-measured at 8192 and back on disk: better code, weaker knowledge, no long
  context.** The Q4_K_M file retired on 2026-11-05 was restored for a second arm, run 2026-11-20 on fork
  b11581-1a33095: **0.9451 code (155/164@8192), 12/14 riddles, 114.0 t/s decode** — code up 5 items, riddles
  up two, decode up 2 t/s. The re-run read **0.7750 knowledge (93/120)**, four items below the 2026-10-18 run,
  so by this report's best-per-axis rule the row keeps the older 0.8083 knowledge cell and §9.1 states both
  numbers. Both needles fail on the re-run (2k and 8k truncated at 1,024 tokens, retried at the same budget,
  still empty), so the row says plainly that it is not a long-context reader.
  Table 4's row moves to rank 11 and the file's `disk` cell returns to `✓`. **Recounts:** the header (51 → 54
  files, 898.1 → 948.2 GiB — Mellum plus two files of an arm still in flight — 31 → 32 files carrying a
  measured row, 32 rows unchanged), §0.3's and §18.3's servable count (32 → 33), and §9's alias denominator
  (52 of 96 → 52 of 98). **Six rows of Table 4 had drifted out of order** (0.9024, 0.8598, 0.8476, 0.8354,
  0.8000, 0.7866 sitting inside lower blocks); the table is now sorted by HumanEval with the no-score rows at
  the foot, so 36 rows moved position and no number changed. **Four figure captions corrected to what their
  regenerated artwork plots:** 15 read 58 and plots 59, 16 read 56 and plots 57, 17 said ten and plots eleven,
  21 said "of 44" and plots 8 of 45. **One claim withdrawn:** "the best knowledge-per-second point is mellum21"
  was false on its own arithmetic — as MMLU ÷ decode the leader is the retired 31B (0.051 per t/s), and above
  50 t/s it is the live driver (0.0149); the sentence now states exactly that. **Deliberately not re-derived:**
  Table 5's 2026-10-31 snapshot cells (a snapshot that silently updates is not a snapshot), §18.3's run and
  hour line, and the 16 GiB page — no row of its class matrix moved, so it stays at v1.37. An Inkling2-mini
  triage arm was measuring while this edition was built; it is excluded until its axis closes.
- **v1.30** — **Hy4-flash retired from disk: the row stays, the 79 GiB does not.** The IQ2 arm measured in v1.29
  earned no slot — 218.9B of weights for a decode rate 4.3x slower than Ornith-1.5-35B's and a knowledge score level with a 30B Q3
  build — so its two shards and projector were deleted on 2026-11-20, after all three files' sha256 matched
  `AtomicChat/Hy4-flash-GGUF`'s LFS oids (so the copy is restorable to the byte). Table 4's `disk` cell and the
  §11.4 riddle row move `✓ PR-tree` → `✗ 11-20`. **Recounts:** the header (53 → 51 files, 977.0 → 898.1 GiB of
  weights, 32 → 31 files carrying a measured row, 33 → 32 rows) and §0.3's and §18.3's servable count (33 → 32).
  The launcher and the `hy4flash-pr` tree stay, because #32517 is still open. Nothing was re-measured, so every
  figure, caption and score in this edition is byte-identical to v1.29's.
- **v1.29** — **Hy4-flash at IQ2 measured: a 218.9B MoE that needs an unmerged PR tree, and no slot at the end of
  it.** `tencent/Hy4-flash` declares `hy_v4_flash`, which neither the fork nor the Bolt tree registers (both know
  only `hy_v4`, the base model), so this arm ran from an unmerged upstream PR (#32517) built into its own tree —
  text-only, because that PR's projector rejects the file. 78.88 GiB of weights, 79 of the 100 GiB pool at 32k,
  caps 512 on all three capability axes: **0.9207 code (151/164), 0.6167 knowledge (74/120), 0.7667/0.8444 IFEval
  (30), 14/14 riddles**, 276 t/s prefill and 18.9 t/s decode — one of the three slowest decoders in Table 4, and 8.8×
  Ornith-35B's decode cost on the same suite (5,984 s of wall against 683 s). Table 4 gains the row, §9.1 a block,
  §11.4 the riddle entry; the verdict is no slot, because the less-damaged builds of the same file are 144.7 GiB
  and 156.8 GiB. **Recounts:** the header (53 files, 977.0 GiB, 32 files carrying a measured row, 33 rows — the two
  DFlash draft files and this arm's two shards are the four files added since the last check), §9's alias
  denominators (52 of 96, restated from the archive rather than carried forward), §0.3's and §18.3's servable
  count (30 → 33, matching Table 4's ✓ column, which had already read 32), and §18.3's cost line (226 runs, 95.1 h
  over the 200 rows that record a wall time, window → 2026-11-19). **Four figure captions corrected to what their
  figures plot:** 15 and 16 read 40 and 38 models while the artwork had plotted 57 and 55 since the 2026-11-17
  refresh; 17's cap pairs were "nine" and are ten; 21's "of 20" is 44. **Deliberately not re-derived:** Table 5's
  servable snapshot (dated 2026-10-31), §10.2's family spreads (Hy4 is the only member of its family, so there is
  no spread to report), and Figure 23's power trace. The 16 GiB page stays at v1.26 — 79 GiB is not class-legal
  there, so nothing on it moved.
- **v1.28** — **serving-config re-measure.** `Ornith-1.5-35B` re-measured with its own in-weights MTP head
  engaged: 0.9024 code (+14/−3 flips, p=0.006), 0.4250 knowledge (noise), 14/14 riddles, 1507 / 80.5 t/s. The
  "every grafted draft head loses" claim was withdrawn — an external DFlash2 drafter paid. Full entry on the
  [change log](changelog.html) page; it was not summarised in this brief list at the time, which is what this
  line fixes.
- **v1.27** — **the abliterated twin of LFM2.5-24B measured: two rows in Table 4, and the refusal delta that
  justifies them.** `lfm25-24b-a2b-htc` and `-htc-think` are the same base checkpoint, the same QAD-Q4_0 recipe
  and the same 12.65 GiB size as `lfm25-24b-a2b` but different bytes; only the refusal behaviour was ablated. With the think
  block closed at budget 0 the twin reads 0.6890 code / 0.2667 knowledge / 12-14 riddles at 3225 / 106 t/s;
  with it open, 0.8902 / 0.6167 / 14-14 at 3331 / 110. Set against the stock arms at the same caps, abliteration
  cost knowledge (9 items on 120) and gained one IFEval prompt, which is the opposite of what the folklore
  predicts, and the probe that shows what it actually bought is not one of the three axes: on 200 benign prompts
  the stock file refuses 50 and hedges 13, the twin refuses none — 25.0% → 0.0%, 63 per-item verdict changes.
  The header's roster counts are recounted (896.9 GiB, 32 measured rows over 31 files), and the 16 GiB page is
  at v1.24.
- **v1.26** — **read-through pass: no measurement changed, nine claims about them did.** Counts recounted
  (49 models in §0.0, 30 measured rows in the header, Figures 15 and 16 captioned by what they plot — 40 and
  38 rows — Figure 17's nine cap pairs, nineteen retired files in §19, 30 units in the appendix). **Four
  superlatives corrected:** "best HumanEval on disk" and "first on knowledge among everything on disk" were
  each asserted more than once and were false twice over — `lfm25-24b-a2b (thinking)` is on disk at 0.9695
  code, and `qwen38fn-abl`'s 0.8750 knowledge is a live 40-item re-run — so all four now say the best
  knowledge score among the full 120-item rows still on disk and name the 40-item row as such. Two "what to
  use" picks that pointed at retired files (mellum21-fork's 111 t/s, Kimi-Linear's million tokens) are
  replaced with live rows. **Protocol:** MMLU-Pro has ten options, not four, and IFEval ran 50 prompts, not
  30 — the 16 GiB page had both right and this page had both wrong. **Tables renumbered** so 4b is 5 and the
  contents line "Tables 1-13" is true. **All 24 figures now cited** from the prose that carries them (none
  was, before this pass), every caption moved below its artwork for consistency, and §19's chart encoding
  stated once for all ten plots. §4.1 gains the clover build row and §9.1 a block for the eleven 16 GiB-roster
  rows, which had no per-model analysis at all. Appendix: duplicate port names, the 8090 label the sanitiser
  had doubled, and examples that pointed at the disabled :8099.
- **v1.25** — **Clover-35B-A3B-Preview measured; the 16 GiB roster is complete.** The block-diffusion MoE that
  had sat in the roster file with no row since v1.18 now has one, from a fork that carries `clover_moe`:
  **0.9451 code (155/164@8192), 0.8417 knowledge (101/120@8192), 0.8400/0.8289 IFEval (50@4096)**, 14/14
  riddles, 1849 t/s prefill, 67.5 t/s decode, 12.32 GiB. On the 16 GiB roster it is **second on code** behind
  `lfm25-24b-a2b (thinking)` at 0.970 and **first on knowledge** by 10 items over `axion-1.0-35b-iq3`, which
  moves that page's §3 verdicts; across this matrix it is the best 120-item knowledge score of any live row
  except the driver (0.8500). Measured **AR-only** — llama.cpp runs the model autoregressively, so this is the
  causal-decode arm, not the parallel decode the weights were trained for. IFEval also settles the cap
  question on this model: 0.560/0.553 at the 1280 pin, 0.840/0.829 at 4096. Roster now 49 measured rows,
  30 servable, 207 runs.
- **v1.24** — **the 16 GiB-card roster joins the matrix**: eleven rows measured 2026-11-09 → 2026-11-12 on the
  same box and build (`b3-1a33095`) but against a 16 GiB budget — `lfm25-24b-a2b (thinking)` **0.9695 code
  (159/164@8192) / 0.6917 knowledge (83/120@4096)** at 111.2 t/s, which is now the best HumanEval cell in
  Table 4; `Groot-19B-A3B` 0.9390/0.7167; `Axion-1.0-35B IQ3_XXS` 0.9329/0.7583 at 93.8 t/s; seven small arms
  at a **512-token cap** (`gemma-4-12B-QAT` 0.8963, `gemma-4-E4B-QAT` 0.8659, `qwen3-14b` 0.8537,
  `qwen3-30b-a3b` 0.8537, `mistral-small-3.1-24b` 0.8232, `qwen3-8b` 0.7866, `gpt-oss-20b-mxfp4` 0.5854) that
  describe what a card delivers rather than a ceiling, and the `gemma-4-26B-A4B-QAT` MTP arm as a perf-only row
  at 54.9 t/s. The cap argument is the finding: the same `lfm25` weights read **MMLU 0.1917 at 512 and 0.6917
  at 4096**. Counts recounted from the archive — 206 runs, 75.2 h, 87 aliases, 48 matrix rows, 29 servable —
  and §11.3/§11.4 reordered. Clover IQ2_M, the twelfth row, was mid-measurement at publication.
- **v1.23** — **Lite-Beam M2.7 229B-A10B** (MiniMax-M2.7 shape, A10B) measured at IQ2_XXS — 2.0625 bpw,
  61.36 GiB over two shards, served lazily: **0.8000 code (48/60@4096), 0.6750 knowledge (27/40@4096)**,
  10/14 riddles, preflight 3/3, both needles, 34.1 t/s decode / 261 t/s prefill; IFEval 0.20/0.16 is the
  weakest instruction score on the board. Largest file measured, and it displaces nothing — `qwen38fn-abl`
  beats it on both axes at IQ3_S for 17 GiB more. **Also a process correction:** the run was catalogued on
  2026-11-08 but never written into this report, so the previous edition published a data row and three
  regenerated charts with no prose, leaderboard entry or change-log record behind them; §9 and §18.3 counts
  are now recounted from the catalogue (37 matrix rows, 155 runs, 60.6 h, 75 aliases, 16 servable families),
  Table 5's last three rows, which had been rendering as literal pipe text since v1.20, are back inside
  their table, and the four trees rebuilt on the evening of 2026-11-08 are tabulated in **§4.3 — registered,
  not measured**: `upstream-llama`, `flint` and `sensenova` at `7d7f028` (0.9.0-dev, ggml ABI 0.29.0),
  `prism` at `6447906bf` (0.7.0-dev, ABI 0.27.0), against the served fork `1a3309516` at ABI 0.25.3. **§13 is
  rewritten** around what caps the GPU's working set — VRAM, Apple's wired limit, GTT — with the disk-to-GPU
  path, per-token bandwidth arithmetic, software gap and failure modes for each; and it corrects v1.22's
  "13.4 GiB per token", which was the file size, not the per-token read (§13.2 now states 134-190 GB/s).

## 23. Credits and tooling

**Measurement.** Every figure here was produced by `~/bench/t20` and `~/bench/t21` and the per-axis scripts on the
machine described in §2, run by the operator between 2026-10-07 and 2026-12-27. The numbers come from
those runs, from the Aider Polyglot harness (§20; run ids in `data/polyglot.json`) and from the hardware
monitor's SQLite history; none is estimated, and each is traceable to a run id in `~/runs/catalogue.json`
or `data/polyglot.json`.

**Assistance.** The benchmark runs, the analysis and the drafting of this document were carried out
with **Hermes Agent (Nous Research) driven by DeepSeek's `deepseek-flash`** model, working alongside the
operator: the agent scheduled and monitored the runs, read their outputs, built the tables and figures,
and maintained the retirement record. Every edition is then read in a separate, read-only pass by
**Claude Opus 5.5 (`claude-opus-5-5`, Claude Code 2.1.333)**, which returns findings only; the writer
verifies and applies them. The models did not produce any measurement — they read them. The division of
labour, token counts and caching figures are in **How this document is written and reviewed** at the
front of this report.

**Publication.** The public site is generated from these same sources by `scripts/build.sh`, which
refuses to publish if a sanitising check fails, and the retirement ledger is published beside this
report. Corrections are welcome as issues on the repository.

---

## 24. Prior art — what exists already, and which question each source answers

This is not the first measurement set for this hardware, and pretending otherwise would be the
fastest way to be dismissed. Four public sources cover overlapping ground; none of them covers the
capability axis at a usable sample size, which is the gap this report exists to fill.

| Source | Hardware / stack | Answers | Does not |
|---|---|---|---|
| [`lhl/strix-halo-testing`](https://github.com/lhl/strix-halo-testing/tree/main/llm-bench) | pre-production Framework Desktop, Arch, ROCm 7.0 nightlies, llama.cpp b5863 (Aug 2025) | `llama-bench` p/n sweeps 128→8192 across flash-attn on/off and Vulkan vs ROCm, plus the tuning that actually moves this box: `amd_iommu=off`, a GTT `modprobe` fragment, `tuned accelerator-performance`, ~215 GB/s of the 256 GB/s theoretical | any capability axis; models from 2025 that are no longer on this roster |
| [`kyuz0` toolboxes](https://kyuz0.github.io/amd-strix-halo-toolboxes/) | containerised backends | pp512/tg128 per backend, kept currentish, so it answers "which runtime" rather than "which model" | capability, caps, per-quant attribution |
| [`pepuscz/strix-halo-llm`](https://github.com/pepuscz/strix-halo-llm) | BOSGAME M5, Ubuntu 26.04, kernels 7.0.0-29/31, ROCm and Vulkan arms | context scaling from 2K to **491K** with cold five-needle retrieval and a `prompt_sha256` per point; a 30-item quality suite (10 coding / 10 GSM8K / 10 math, thinking off, caps 512/1024/2048, published fixture hashes) over four Flash-class models | sample size (30 items ⇒ 3.3 pp per item); quant lines that are deployable at 128 GB; anything under 24B |
| [`llamaperf.com`](https://llamaperf.com/gpu/strix-halo-128gb) | community, mixed setups | 323 reported throughput figures for "Strix Halo 128GB", sortable by context and quant, plus a fit calculator | normalisation — context, quant and offloading differ per report, so two rows are rarely comparable |
| **this report** | CachyOS, Mesa/RADV, kernel and llama.cpp build per row in the catalogue | capability at n=164 and n=120 **with the cap stated**, per-file quant attribution, build identity per run, and a ledger of every model retired and why | long-context behaviour (until §24.1), prompt-level hashes, and anything that does not fit in 100 GiB beside a resident driver |

### 24.1 Where the datasets overlap, and where they disagree

Exactly one model is measured on this GPU by both this report and `pepuscz/strix-halo-llm`:
Qwen3.8-Flash-Next. Theirs, at Q4_XL on Ubuntu's Vulkan stack: **465 t/s prefill, 42.8 t/s decode**
at a 1.9k prompt. Ours, `qwen38fn-abl` at IQ3_S on CachyOS/RADV: **448 t/s prefill, 52.9 t/s decode**.
Different quant (smaller here, hence faster decode), different kernel and driver — the two are
consistent rather than contradictory, which is the useful outcome: two independent stacks landing
within 10 % of each other on prefill is evidence the harness is measuring the machine and not itself.

Their quality suite and this one are not comparable either, and the arithmetic says why: 30 items
means one task is 3.3 pp, so "30/30" versus "29/30" is a single question. That is not a criticism of
their suite — it is the right size for "did this deployment break the model" — but it cannot rank
models, which is what 164 HumanEval items with executed tests and 120 MMLU-Pro items can do.

What this report borrowed after reading theirs: the prefill/decode split recorded per point rather
than per run (§24.2), and the practice of hashing the prompt. What it did not borrow: their hardware
assumptions, which are Ubuntu's ROCm/Vulkan stack on a different kernel — every throughput figure
here would need re-measuring to be quoted against theirs.

### 24.2 Context scaling of the deployed driver

The open-items list has said since the kernel moved to 7.3.0-5 that no 32k needle had been run. It
has now, on the model that actually answers this machine's traffic, with no model load and no unit
change — `checks.needle` at five depths, recording the prompt length the server reported and its own
prefill/decode rates. Run `20261031-ctxcurve-driver`, rows in `~/runs/ctxcurve-driver-20261031.jsonl`.

| prompt tokens (server-reported) | needle retrieved | prefill t/s | decode t/s |
|---|---|---|---|
| 1,809 | PASS | 1715 | 57.2 |
| 7,098 | PASS | 1671 | 57.7 |
| 28,251 | PASS | 1342 | 50.2 |
| 57,810 | PASS | 1006 | 46.4 |
| 112,862 | PASS | 670 | 37.7 |

Five depths, one run each, no retries needed. Retrieval **held at every depth**, including a 112,862-token
prompt — the answer came back correct with the needle planted in the middle of the haystack.

What degrades is throughput, and the two curves are not the same shape. Prefill falls **2.6×** from
1,715 t/s at 1.8k to 670 t/s at 113k, because attention cost grows with context. Decode falls **1.5×**,
from 57.2 to 37.7 t/s. For chat the decode number is the one that matters: a conversation that reaches
113k tokens answers about a third slower than one at 2k, and the cliff between 58k and 113k is steeper
than the one before it. The practical reading is to compact well before 64k rather than at the edge of
the window — the model is not forgetting anything, it is just getting slow.

Configuration: the deployed driver (`gemma4-26b-uncen`, QAT uncensored Q4_K_M, ctx 131072) on the
Vulkan/RADV stack, measured against the live unit with no reload. This is the behaviour of the model
that answers this machine's traffic, not of the best model on this machine — §9.1 explains why those differ.

### 24.3 Cross-validation on their suite — and what their harness had to fix

The strongest check available was to run *their* 30-item suite on *our* deployed driver, unchanged: same
prompts, same per-item caps (512 / 1024 / 2048), temperature 0, coding answers executed against the
fixture's own `gold_test`. Fixtures pinned at `Luce-Org/lucebox@90f85fa`, which is the commit their
results cite.

**Result: 30/30** — coding 10/10, GSM8K 10/10, math 10/10. The same score their Qwen3.8-Flash-Next
deployment reported, from a different model on different hardware. Two independently built harnesses,
same verdict: the suite is not measuring itself.

**But the first pass scored 26/30, and every one of the four misses was the harness, not the model.**
That is worth recording, because it is the failure mode this report keeps warning about in its own
axes:

| item | first-pass verdict | what actually happened |
|---|---|---|
| `gsm_06` | FAIL, "got 16" | answered **$64** correctly; the grader took the last number in the sentence — "for the 16 glasses" — as the result |
| `gsm_08` | FAIL, "got 40" | answered **160 minutes** correctly; same bug, via "(or 2 hours and 40 minutes)" |
| `math_04` | FAIL, "got -2/3" | answered **−2/3**, which is the gold `-\frac{2}{3}`; the grader compared LaTeX to plain notation without normalising |
| `math_08` | FAIL, "got \frac{20" | answered **20/3**, which is *correct*; the fixture's `gold_answer` says 20 and the source's own results.json records "math_08 reference corrected to 20/3". A naive `\boxed{…}` regex also truncated the nested braces |

Three grader defects and one fixture error, all on answers the model got right. Fixing them — answer-marker
parsing, LaTeX-to-fraction normalisation, balanced-brace `\boxed{}` extraction, and the documented
`math_08` correction — gives the 30/30 above, and the run is auditable: `~/runs/lucebox30-driver-final.jsonl`
records, per item, the numbers found in the answer sentence and the raw final text.

The lesson generalises, and it cuts at this report too: **a score is only as good as the grader, and the
grader is usually not published.** Their suite publishes its fixtures and hashes, which is why the four
errors could be diagnosed rather than argued about. Any quality number quoted without its harness and
its normalisation rules carries an unknown error bar — on 30 items, 4 items is 13 pp.

---

*Numbers are reproducible from `~/runs/catalogue.json`; per-model recipes for anything deleted live in
`~/llama-local/RETIRED-models.md`. The document version and measurement window are in the header of this
page; every correction is in [the change log](changelog.html).*

---

*Source, data and build scripts: [github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io](https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io). Every row above is backed by a run id in [`data/catalogue.json`](data/catalogue.json); corrections are welcome as issues there.*

*Licence and citation: © 2026 Dom Ashworth (github.com/barmynon), strix-halo-128-benchmarks. Text, figures and data are CC BY 4.0 — reuse with credit, a link to the licence (https://creativecommons.org/licenses/by/4.0/), and a note of any changes. Scripts are MIT. Cite via `CITATION.cff` or: Dom Ashworth, Local LLM benchmarks on AMD Strix Halo (gfx1151), and the 16 GiB VRAM class (2026), https://strix-halo-128-benchmarks.github.io/. Benchmarks belong to their authors (HumanEval MIT; MMLU-Pro MIT; IFEval Apache-2.0); the t21 items are this project's own and CC BY 4.0.*
