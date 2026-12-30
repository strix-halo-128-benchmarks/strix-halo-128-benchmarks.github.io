# Change log — every version, and why it changed

This document's history, kept separate from the report so the report can stay about the measurement. Each
entry states what changed and the numbers that forced the change; a correction is only worth anything if it
records what was wrong before it.

Versions before 1.3 are summarised compactly: they predate the build register (§4.1), the cap discipline
(§7.2) and the provenance manifest (§20.5), and their numbers should be read with those absences in mind.

---

### Version 1.65 (2026-12-30)

**FULL-225: Qwen3.8-Flash-Next at UD-Q3_K_XL completes the 225.** Qwen3.8-Flash-Next
(UD-Q3_K_XL, four shards, 83.3 GiB) ran straight to FULL-225 on 2026-12-29 19:51:19 → 2026-12-30
05:06:34 GMT (9h15m15s), passing 81/225 on the first attempt (36.0%) and 164/225 by the second
(72.9%, Wilson 95% 66.7–78.3%) — seventh of seven completed FULL-225 rows and the top pass@2
score. Against the same model's UD-IQ3_XXS arm (159/225) it is +5 but paired discordants are 20 vs
15 (exact McNemar p = 0.50); against the abliterated IQ3_S arm (161/225) it is +3 (22 vs 19, p =
0.76); all three Wilson intervals overlap, so the quant step buys no measurable gain at n = 225.
221/225 cases well-formed; 4 malformed responses (4 cases: cpp/binary-search-tree failed,
cpp/gigasecond passed on second attempt, cpp/phone-number passed, java/hangman failed); 0 test
timeouts; 1 context-exhausted case (cpp/meetup, failed); 9 error outputs in 9 cases; 4 requests
rejected before the model on context (169,709; 123,111; 40,934; 33,588 tokens); 1 uncounted
truncated turn at n_tokens = 32767 (31,003 prompt / 1,481 completion tokens missed, lower-bound
token totals 2,087,647 / 630,941); 274 user asks in 55 cases; 144.8 s/test.

- Polyglot page (instrument v1.8 → **1.9**): Table 1 gains the top row (Qwen3.8-Flash-Next
  UD-Q3_K_XL, 164/225, 72.9%); §1 seven runs and seven audit notes; Figure 1 plots seven FULL-225
  rows; §3.5 lists seven FULL rows; coverage ledger 80 → 81 data rows (7 FULL); new §6.1 audit
  paragraph; Qwen3.8-Flash-Next UD-IQ3_XXS paragraph updated from second to third with the three-arm
  comparison; ledger FULL row and Scheduler records appended; `data/polyglot.json` 61 → 62 runs
  (new model block qwen38q3kx: UD-Q3_K_XL shards, bytes and SHA-256; run 2026-12-29-19-52-01--qwen38fn-q3kx-full-225);
  `charts/polyglot-pass2.svg` regenerated with seven FULL bars.
- Report §20: Table 14 gains the top row; the intro's coverage-ledger count 80 → 81; the stage
  funnel reads FULL-225: 7 completed (date 30 December 2026); the "Reading the FULL-225 rows"
  bullets rewritten for the three Qwen3.8-Flash-Next arms and the new ranks; the UD-Q3_K_XL vs
  UD-IQ3_XXS quant note added; Measurements range extended to 2026-12-30; header line 1.64 → 1.65.
  `CITATION.cff` 1.64 → 1.65.

### Version 1.64 (2026-12-29)

**FULL-225: gpt-oss-20b at reasoning effort low completes the 225.** gpt-oss-20b (MXFP4) ran FULL-225
on 2026-12-29 from 16:39:35 to 19:51:19 GMT (3h11m44s), passing 10/225 on the first attempt (4.4%) and
47/225 by the second (20.9%, Wilson 95% 16.1–26.7%) — sixth of six completed FULL-225 rows on the axis.
This arm used `--reasoning-effort low` where the same GGUF's GATE-50 (21/50) and STAGE2-100 (39/100)
runs used `--reasoning auto` (the chat-template default, medium); on the shared exercises the FULL
run scored 22/100 against 39/100 on STAGE2-100 and 12/50 against 21/50 on GATE-50 (exact McNemar
p ≈ 0.0023 and p ≈ 0.012). 224/225 cases were well-formed; 1 malformed response was recorded in
cpp/parallel-letter-frequency (failed); 5 test timeouts in 5 cases (two passed on the second attempt);
2 context-exhausted cases (cpp/meetup, cpp/yacht) both failed and the server log records 2 truncated
turns at n_tokens = 32767 whose 41,502 newly evaluated prompt tokens and 24,034 generated completion
tokens are not in the recorded 2,095,832 / 466,968 totals (lower bounds: about 2.0% of prompt and
5.1% of completion); one case failed after a request was rejected before the model on context
(python/forth 49,920 tokens); 120 user-ask events in 32 cases; 44.5 s/test.

- Polyglot page (instrument v1.7 → **1.8**): Table 1 gains the gpt-oss-20b (reasoning low) row
  (sorted by pass@2, after Ornith-1.5-35B-A3B); Figure 1 now plots six FULL-225 rows; coverage ledger
  79 → 80 rows (6 FULL, 23 SKIPPED); new §6.1 audit paragraph; the §6.2 paragraph and the GATE-50 /
  STAGE2-100 ledger rows for gpt-oss-20b changed from "not yet run" to the recorded outcome;
  `charts/polyglot-pass2.svg` regenerated; `data/polyglot.json` 60 → 61 runs (new record: pass_1 10,
  pass_2 47, well-formed 224, s/test 44.5, wall 11,504.1 s, context_note and token_note added).
- Figures: every rendered figure now carries a visible credit line under the SVG
  (© 2026 Dom Ashworth · CC BY 4.0, licence linked) and every chart SVG embeds the same credit
  as `<metadata>`; `md2html.py` and the three chart generators updated (both renderer copies).
- Report §20: Table 14 gains the gpt-oss-20b row; the intro's coverage-ledger count 79 → 80; the stage
  funnel reads FULL-225: 6 completed; the "Reading the FULL-225 rows" bullet adds the sixth result;
  the Measurements range extends to 2026-12-29; header line 1.63 → 1.64. `CITATION.cff` 1.63 → 1.64.

### Version 1.63 (2026-12-29)

**FULL-225: Qwen3.8-35B-A3B-Distill completes the 225; Ornith-1.5-122B FULL run skipped.** The Stage-3
batch continues. Qwen3.8-35B-A3B-Distill (Q4_K_M) completed FULL-225 on 2026-12-29 from 13:32:15 to
16:39:35 GMT (3h07m20s), passing 47/225 on the first attempt (20.9%) and 99/225 by the second (44.0%,
Wilson 95% 37.7–50.5%) — fourth of five completed FULL-225 rows on the axis. 225/225 cases were
well-formed; 4 test timeouts in 2 cases (go/bowling, go/two-bucket) failed; 10 cases ran out of
context (all failed): Aider printed its token-limit warning in each of the 10 and the server log
records 12 turns stopped at n_tokens = 32767 whose 97,556 newly evaluated prompt tokens and 292,230
generated completion tokens are not in the recorded 1,765,757 / 278,551 totals (lower bounds — the
recorded completion total is less than half the true figure). Seven cases failed after a request was
rejected before the model on context (go/paasio 503,268; cpp/grade-school 119,535; java/pov 87,396;
javascript/forth 39,498; cpp/circular-buffer 106,865; java/satellite 33,762; cpp/spiral-matrix
164,124 tokens). It had passed both screens earlier (GATE-50 24/50; STAGE2-100 47/100) and the FULL
run matched both stage counts: 47/100 on the STAGE2-100 exercises and 24/50 on the GATE-50 exercises
(exact McNemar p = 1.0 both).

Ornith-1.5-122B's top-level FULL-225 started 2026-12-29 10:59:44 GMT and was skipped by the queue
watchdog at 13:31:57 GMT after 45 minutes without a new result at 54/225 (recorded reason `watchdog:
no new results for 45 minutes (54 done)`), rc 130; a new SKIPPED ledger row records it (partial run
kept, not a result).

- Polyglot page (instrument v1.6 → **1.7**): Table 1 gains the Qwen3.8-35B-A3B-Distill row (sorted by
  pass@2, between gpt-oss-120b and Ornith-1.5-35B-A3B); Figure 1 now plots five FULL-225 rows;
  coverage ledger 77 → 79 rows (5 FULL, 23 SKIPPED); new §6.1 audit paragraph; the §6.2 paragraphs
  and the GATE-50/STAGE2-100 ledger rows for Qwen3.8-35B-A3B-Distill and Ornith-1.5-122B changed
  from "not yet run" to their recorded outcomes; `charts/polyglot-pass2.svg` regenerated;
  `data/polyglot.json` 59 → 60 runs (new record: pass_1 47, pass_2 99, well-formed 225, s/test 45.0,
  wall 11,240.3 s, context_note and token_note added).
- Report §20: Table 14 gains the Distill row; the intro's coverage-ledger count 77 → 79; the stage
  funnel reads FULL-225: 5 completed and 23 SKIPPED; the "Reading the FULL-225 rows" bullet adds the
  fourth-placed Distill result; header line 1.62 → 1.63. `CITATION.cff` 1.62 → 1.63.

### Version 1.62 (2026-12-29)

**Polyglot restructured: results first.** After the owner could not find the completed FULL-225
scores in the published page — the v1.4 page was still unpublished, and even in draft the scores
sat at line 362 of 411 behind method, a 77-row ledger and 48 flat run paragraphs — a Gemini design
consult (`docs/consultations/2026-12-29-polyglot-rewrite-consult-DESIGN.md`, verdict
`docs/consultations/2026-12-29-polyglot-rewrite-consult-review.txt`) recommended restructuring rather than a full rewrite. No measured
value changes; `data/polyglot.json` stays at 59 runs and the figures are unchanged.

- Polyglot page (`polyglot.html`, document version 1.4 → **1.6**): new §1 "Polyglot scores —
  completed FULL-225 rows" leads with Table 1 (the four FULL-225 rows, sorted by pass@2, with notes)
  and Figure 1; §2 "Stage screens — STAGE2-100, GATE-50 and SUBSET-90" carries Tables 2–4; §3
  method (§3.1–§3.6: what the axis measures, harness = Table 5, scoring, exercise sets = Table 6,
  labels and gate rules = Table 7, run-record schema); §4 noise and limits; §5 coverage ledger
  (Table 8, 77 rows grouped by state) plus Table 9 (early pilots, moved from the report); §6
  per-run audit notes grouped by set (§6.1 FULL-225, §6.2 STAGE2-100, §6.3 GATE-50); §7 reproduce.
  Tables renumbered 1–9 (old 8→1, 7→2, 6→3, 5→4, 1→5, 2→6, 3→7, 4→8; the pilot table moved
  from the report is Table 9); all "Table N" references and the §7.3 → §6.1 references updated. Three completed-result tables sorted by pass@2; coverage
  ledger grouped by state.
- **Table notes condensed (instrument v1.5 → v1.6, after review of the local draft).** The three
  table-note blocks were 6,047 / 11,481 / 15,877 characters of per-run failure and token-accounting
  prose beside tables that only need column definitions. They are now 346 / 283 / 240 characters:
  sorted-by, a pointer to shared column definitions added in §3.3 (`s/test`, wall time, token
  counts, Wilson interval), and a pointer to the per-run audit notes. The per-run detail moved into
  §6: the uncounted-token accounting for the four FULL-225 rows now sits in each run's §6.1
  paragraph (previously they pointed back at the Table 1 notes); the eight missing `s/test` totals
  and one median from the Table 2/3 notes were added to their run paragraphs; the FULL-225
  canonical list hash is now spelled out in §3.4. No measured number lost — every numeric token
  from the old notes is still in the page. A follow-up review pass also fixed the §1 lead paragraph
  and a §3.5 pointer that still described the old notes, added a reasoning-mode caveat to the
  Table 2/3 notes, scoped the wall-time column definition to Tables 1–3, and fixed two stale
  cross-references in run paragraphs.
- Report §20 cut from 165,113 to 4,700 characters (36% of the report to 1.6%): a framing paragraph
  (FULL-only rule, the Stage 1 threshold 15/50 and Stage 2 threshold 32/100, link to the Polyglot
  page), Table 14 = compact FULL-225 scoreboard (Model, Quant, pass@1, pass@2, Wilson 95%,
  Well-formed, s/test, Wall time, run_id), Figure 25, a stage-funnel paragraph (GATE-50 33
  completed / 22 at or above 15; STAGE2-100 15 / 10 at or above 32; FULL-225 4; 2 PARTIAL, 22
  SKIPPED, 1 UNAVAILABLE), three reading notes (Qwen3.8 pair not separated by 2 cases with
  overlapping intervals; gpt-oss-120b third with reasoning auto and its recorded watchdog stop;
  FULL runs are not independent of their own stage runs) and the limits paragraph. Tables 15
  (SUBSET-90 — remains on the polyglot page as Table 4) and 16 (pilots — moved to the polyglot page
  as Table 9), the 77-row coverage table, the gate-policy narration, the skipped-run log and the
  ~50 duplicated run paragraphs are removed from §20; the detail is single-sourced on the polyglot
  page. Contents block: closing line Figures 1-25 · Tables 1-16 → Tables 1-14 and the §20
  description updated; the header line now reads v1.62.
- Fixed in passing: the gpt-oss-120b STAGE2-100 paragraph on the polyglot page still said FULL "not
  yet run" while Table 8 recorded the completion — now "completed 2026-12-29: 127/225, 56.4%".
- CITATION.cff version 1.61 → 1.62. The registries and gates are unchanged: check-derived 69/69,
  check-crosspage 19/19, versions v1.62 == newest changelog entry == CITATION.cff.

### Version 1.61 (2026-12-29)

**Polyglot Stage 3: three completed FULL-225 runs (Qwen3.8-Flash-Next, its abliterated arm and
gpt-oss-120b).** The three runs finished Stage 3; the numbers were recomputed from the per-case
`.aider.results.json` files and the write-ups passed the 29 December Gemini review before
publishing.

- Qwen3.8-Flash-Next (UD-IQ3_XXS), run `2026-12-28-07-12-49--qwen38fn-full-225-r3`: **159/225**
  pass@2 (70.7%, Wilson 95% 64.4–76.2%), 83/225 pass@1 (36.9%), 225/225 completed in 10h01m44s
  (07:12:04 to 17:13:49 GMT on 28 December); 223/225 well-formed, 3 malformed responses in 2 cases
  (cpp/yacht 2, rust/fizzy 1), 0 test timeouts, 1 context-exhausted case (cpp/yacht, passed on the
  second attempt), 8 error outputs in 6 cases; four pre-model context rejections (cpp/grade-school
  127,161; cpp/meetup 32,949; java/forth 44,024; python/forth 40,789 tokens); 2,377,303 / 698,069
  prompt/completion tokens (lower bound: cpp/yacht's uncounted token-limit request processed 2,812
  prompt tokens and generated 1,772 completion tokens in the server log; Aider's warning reported
  about 30,238 input and 1,711 output).
- Qwen3.8-Flash-Next abliterated (IQ3_S), run `2026-12-28-17-16-16--qwen38fn-abl-full-225`:
  **161/225** pass@2 (71.6%, Wilson 95% 65.3–77.1%), 85/225 pass@1 (37.8%), 225/225 completed in
  10h08m08s (17:13:49 GMT on 28 December to 03:21:57 GMT on 29 December); 224/225 well-formed,
  1 malformed response (cpp/circular-buffer, passed on the second attempt), 4 test timeouts in 2
  cases (python/sgf-parsing and rust/robot-name, both failed), 1 context-exhausted case (cpp/meetup,
  failed), 6 error outputs in 6 cases; four pre-model context rejections (cpp/grade-school 133,827;
  cpp/spiral-matrix 168,026; java/forth 39,009; python/forth 36,965 tokens); 2,397,904 / 601,246
  tokens (lower bound: cpp/meetup's uncounted token-limit request processed 32,724 prompt tokens
  and generated 44 completion tokens).
- gpt-oss-120b (MXFP4), run `2026-12-29-03-23-21--gptoss120b-full-225`: **127/225** pass@2
  (56.4%, Wilson 95% 49.9–62.8%), 42/225 pass@1 (18.7%), 225/225 results with the 225th written at
  10:14:24 GMT (6h52m27s after the 03:21:57 start); 224/225 well-formed, 1 malformed response
  (cpp/phone-number, failed), 0 test timeouts, 1 context-exhausted case (cpp/meetup, failed), 2
  error outputs in 2 cases, no pre-model rejections; 2,160,952 / 804,449 tokens (lower bound:
  cpp/meetup's uncounted token-limit request processed 31,448 prompt tokens and generated 1,320
  completion tokens; the missing prompt is about 31.4k tokens, 1.5% of the recorded 2,160,952
  prompt total, and the missing completion about 1.3k tokens, 0.16% of the 804,449 completion
  total; reasoning auto, so completion tokens include reasoning tokens). The benchmark printed its
  summary (pass@1 42, pass@2 127, 99.6% well-formed) and did not exit; the queue watchdog
  triggered the skip at 10:59:26 GMT (recorded reason
  `watchdog: no new results for 45 minutes (225 done)` in `~/bench/polyglot_skipped.json`), the
  container was stopped at 10:59:41 GMT (docker stop rc=0) and the scheduler END was 10:59:44 GMT
  (queue state rc=130, skipped flag set); the row is recorded as complete on the evidence of the
  225 result files and the harness summary (the 7h37m46s scheduler wall time includes the 45
  minutes before the stop).
- §20: coverage table now holds 77 rows: 33 GATE-50, 15 STAGE2-100, four FULL, two PARTIAL,
  22 SKIPPED and one UNAVAILABLE — 52 completed (from 74 rows / 49 completed); the intro now names
  four completed FULL-225 models and the gate-policy paragraph records all three Stage 3
  completions. New FULL-225 write-ups give the STAGE2-100 and GATE-50 overlap counts (73/100
  against 77/100 and 39/50 against 36/50 for the base arm; 73/100 against 74/100 and 38/50 against
  40/50 for the abliterated arm; 53/100 against 59/100 and 26/50 against 26/50 for gpt-oss-120b;
  not independent replicates). Figure 25 paragraph and the caveats now say "four FULL rows" (three
  base models have a FULL score); the header's Measurements line is unchanged (2026-10-07 →
  2026-12-27; Polyglot runs sit outside the catalogue counts).
- Companion `polyglot.html`: document version 1.2 → 1.4; coverage table gains the three FULL rows
  (with the Stage 2/GATE rows marked complete), Table 8 gains the three FULL rows and their notes,
  §7.3 gains the three write-ups, the Figure 1 paragraph and §9 are updated, and the scheduler
  records are extended. `data/polyglot.json` holds 59 runs (from 56).
- §21.5 provenance table: added the `Muse-Glimmer-1.5-30B-UD-Q5_K_L` entry (fetched 28 December
  2026; four files, all verified), so the table and its count move from 36 rows / 34 verified to
  37 rows / 35 verified; the 16 GiB page's §14 sentence is synced to 37 artefacts, 35 verified and
  that page moves from document version 1.49 to 1.50.

### Version 1.60 (2026-12-27)

**Corrections from the 27 December Gemini review of the live pages.** A read-only whole-page review by
Gemini 4 Neon (consultant path) checked the main report v1.59 and the Polyglot instrument page v1.1
against `data/polyglot.json`: the numbers reconciled, and it raised six must-fix and six should-fix
items. Corrections:

- The v1.59 row above misstated two GATE-50 scores: Qwen4-35B-A3B thinking arm is **34/50** pass@2
  (not 50/50 — that was the Completed / planned cell) and advances to Stage 2;
  AEON4-35B-A3B-LIBERATED is **14/50** pass@2 (not 50/50) — one case below the 15/50 threshold, so it
  fails Stage 1 and is not promoted (it said "passes Stage 1").
- §20 gate-policy paragraph: gpt-oss-120b now notes the 27 December STAGE2-100 re-run passed Stage 2
  at 59/100 and advances to Stage 3 FULL (not yet run); added Qwen4-35B-A3B thinking arm (34/50,
  advances to Stage 2), AEON4-35B-A3B-LIBERATED (14/50 <15/50, not promoted), Gemma 4 26B-A4B QAT
  (27/100 <32/100, fails Stage 2, not promoted), NemoChonk-Nano-95B-A7B-Preview (skipped at 43/50)
  and Swift-1.5 Heretic's four skipped Stage 2 attempts (10/100, 5/100, 10/100, 0/100).
- Paired comparisons in §20 and the instrument (§7.1): "Ornith uncensored and Ornith Q4_K_M differ by
  12 cases" → "differ on 17 cases" (17 discordant, net difference 7). All 33 pairs now state the
  discordant count as "differ on N cases"; seven that gave the net pass@2 difference and one that gave
  a single cell were corrected (e.g. "differ by 1" → "differ on 7 cases", "differ by 21 cases" →
  "differ on 25 cases").
- Contents block: §20 Repo editing (Aider Polyglot) added, following sections renumbered 20–23 →
  21–24, closing line "Figures 1-24 · Tables 1-13" → "Figures 1-25 · Tables 1-16".
- §11.4 t21 top-five table: injection column corrected for qwen3next-q6 (0 of 3 → 3 of 3) and
  laguna-xs-2.1 (0 of 3 → 1 of 3); tied rows gpt-oss-120b-abliterated (35/47) and inkling2-mini
  (33/47) added; the perfect-agent list grows from five to seven rows with aeon4-35b-a3b-liberated
  and bocian-s-1.01 ("none scores above 28/47" → highest 30/47).
- §18.3 and §23: the Polyglot runs sit outside the t20/t21 counts (`data/polyglot.json`); the credits
  window ends 2026-12-27 (was 2026-12-15) and names the Polyglot harness.
- §21.5: the manifest table now lists all 36 fetched artefacts (it held 25 rows while the text said
  "thirty-four of the thirty-six rows below"); the eleven missing rows — AEON4, Bocian, Eleutheria,
  Swift-Qwen4, ornith15 abl IQ3_M, inkling2-mini Q8, lfm25 unc Heretic, Sage-Evolve, SelfForge, Clover
  and Groot — are added from `data/provenance.json`, the "Not in this manifest yet" list drops Groot
  and Clover, and ornith-122b 2 shards → 3 shards.
- §20: Qwen4-35B-A3B thinking-arm paragraph notes the weights were restored from the vault for the
  run; Sage-Evolve paragraph "Go 0/9; This" → "Go 0/9. This"; the caveats run_id list adds the six
  2026-12-22/23 runs it omitted (Swift-Qwen4-35B-A3B, Huihui Qwen3.6 STAGE2-100, MiniCPM-V-4.7
  STAGE2-100, Groot-19B-A3B STAGE2-100, the Air-26B-A4B and Ornith-1.5-122B repeat gates).
- `polyglot.html` (v1.2): footer now "updated 27th December 2026 (v1.2) with the main report
  (v1.60)"; Table 1 reasoning modes "(off, on, or auto)" (was "off, off, or on"); "never enters
  Tables 6–8" plus the load-time scheduler-state note; Table 4 adds the UNAVAILABLE row, marks
  LFM2.5-24B-A2B pre-threshold, and adds Stage 2 cross-references to the Qwen3.8-Flash-Next,
  Qwen3.8-Flash-Next abliterated and Qwen4-35B-A3B abliterated GATE-50 rows; duplicated queue-log
  clause removed.

No other numbers change.

---

### Version 1.59 (2026-12-27)

**Polyglot coverage updated: four completed stage runs and the skip records (§20).** The Aider Polyglot
axis gains four completed rows: Qwen4-35B-A3B thinking arm GATE-50 34/50 (passes Stage 1, advances to
Stage 2); Gemma 4 26B-A4B QAT STAGE2-100 27/100 (below the 32/100 threshold — fails Stage 2, not
promoted); AEON4-35B-A3B-LIBERATED GATE-50 14/50 on its r2 attempt (below the 15/50 threshold — fails
Stage 1, not promoted); and gpt-oss-120b
STAGE2-100 re-run 59/100 (passes Stage 2, advances to Stage 3 FULL 225, not yet run), which closes the
RUNNING row. Table 14 (coverage) now holds 74 rows: 33 GATE-50, 15 STAGE2-100, one FULL, two PARTIAL,
22 SKIPPED and one UNAVAILABLE — 49 completed (from 66 rows / 45 completed). Four further rows are
recorded as SKIPPED with reasons: three Swift-1.5 Qwen3.8 Flash-Next Heretic STAGE2-100 attempts
(5/100 and 10/100, operator stopped; 0/100, `too slow`) and NemoChonk-Nano-95B-A7B-Preview GATE-50
(43/50, `Stuck at 43/50`, 27 December); two gate jobs failed to load before any test
(`unknown pre-tokenizer type: 'qwen4'`). Figure 25 is regenerated (33 GATE-50, 15 STAGE2-100 rows),
`data/polyglot.json` holds 56 runs, and the companion `polyglot.html` moves to document version 1.1.
No score on the other axes changes and no roster entry moves. The header's measurements line now
reads 2026-10-07 → 2026-12-27.

---

### Version 1.58 (2026-12-26)

**The Aider Polyglot repo-editing axis is published.** A second, separate coding instrument joins the
report as a new §20; the former §20–§23 sections are renumbered §21–§24 (the header's change log link
now points to §22). The axis was measured 15–23 December 2026; the 45 written rows passed the
two-reviewer gate on 23 December 2026 (status recorded per row in the instrument page's coverage
table). The report gains Table 14 (coverage, 66 rows: 31 GATE-50, 13 STAGE2-100, one FULL, two
PARTIAL, 18 SKIPPED, one UNAVAILABLE), Table 15 (the shared SUBSET-90 pair) and Table 16 (early
pilots), and Figure 25 (pass@2 by evaluation set). Its companion document `polyglot.html`
(document version 1.0) carries the harness, the exercise sets (GATE-50, STAGE2-100, SUBSET-90,
FULL), the scoring rules, the staged gates (Stage 1: GATE-50 ≥ 15/50; Stage 2: STAGE2-100 ≥ 32/100),
the run-record schema and the limits; run records live in a separate `data/polyglot.json` (52 runs).
The one FULL-225 score so far is Ornith-1.5-35B-A3B abliterated MTPv2-21G-ICE at 78/225 (34.7%). No
score on the existing axes changes, `data/catalogue.json` is untouched, and no model roster entry
moves.

**Recounts.** The report header's measurements line moves to 2026-10-07 → 2026-12-26 and the disk
roster to 64 `.gguf` files / 1,044.7 GiB (checked 26 December 2026): NemoChonk-Nano-95B-A7B-Preview's
two shards (49.72 GiB) were fetched and the 26 December Cascade-3 file retired. The archive holds 312
runs across 136 model aliases, including 50 t21 runs — two were ingested on 26 December
(Nemotron-Labs-Cascade-3-30B-A3B 16/47, NemoChonk-Nano-95B-A7B-Preview 45/47) and their write-up on
the t21 pages follows in a later edition. The provenance manifest (§21.5) now records 36 artefacts,
34 verified; the 16 GiB page (v1.49) quotes the same counts.

---

### Version 1.57 (2026-12-26)

**New rows (§7.9) and the 25 December retirement pass recorded.** Four further t21 rows measured after the
v1.56 cut-off join §7.9 — `swift-qwen4-35b-a3b` 30/47, `aeon4-35b-a3b-liberated` 30/47 (14/14 agent),
`bocian-s-1.01` 26/47 (14/14 agent, IQ3_S + PLE sidecar on a locally pinned `c873d177` build) and
`eleutheria-i1` 5/47 (82 of 94 completions at the 512 cap) — with Bocian's t20 axes beside them: HumanEval
149/164 = 0.9085, MMLU-Pro 79/120 = 0.6583, IFEval 0.8333/0.8889 (n=30), riddles 14/14, 1106 t/s prefill,
49.6 t/s decode. Fourteen model files (27 files, 422.08 GiB) were retired on 25 December 2026 on the
owner's instruction; every file's sha256 was matched to its publisher's LFS object id before deletion and
each has a ledger section (class, rows, bytes, hash, restore). Table 4 marks five rows `✗ 12-25`
(`Swift-1.5-FN-Heretic`, `Qwen4-35B-A3B`, `Axion-1.0-35B` Q4_K_M, `mistral-small-3.1-24b`,
`Lite-Beam-M2.7-229B`); the disk roster is 62 `.gguf` files / 995.0 GiB and 33 of Table 4's rows sit on
files still present; §18.3's cost line is 262 t20 runs / 235 wall-time rows / 115.5 h plus 48 t21 runs;
§20.5 and the 16 GiB page §14 now quote the manifest's current 34 artefacts, 32 verified (six of the 19
roster files, and two unverified artefacts rather than four). The 16 GiB page (v1.48) keeps the three
retired roster rows as measurements and says so. No measured value on an existing row changes.

---

### Version 1.56 (2026-12-15)

**Review pass: automated Claude review of both pages applied; publishing and rendering fixes.** No new
measurements. The main report (81 findings) and the 16 GiB page (46 findings) were reviewed against the
archive; the substantive findings were applied, including t21 pass counts and caps, QAT-vs-driver
comparisons (0.9512 / 0.8417 at 59.5 t/s, 13.45 GiB), Table 4 ordering, 95% band wording, the 16 GiB
build and kernel identities and its Table 4b three-pass mark. README counts are now derived from
`data/catalogue.json` by the build gate (305 rows, 129 aliases, 234 wall-time rows, 115.1 h). The
retirement ledger's K2-Horizon entry was sanitised for the public copy, the dead self-hosted counter
script was removed from the repo, and `md2html.py` now keeps ordered lists open across blank lines so
items 1–5 render as 1–5. Gates: check-prose 341 scores, check-derived 69/69, check-crosspage 19/19,
README counts ok.

**Errata carried in this edition.** Corrections to earlier entries: v1.43's
28/47 is the QAT fallback's bank score, not the serving driver's (25/47); v1.41's ceilings are 2.4 and 5.8 points
under Xing4.0, 24.4 under the driver (15.6 GiB, 56.9 t/s), and Table 4 gained row 60 (59 → 60); v1.40/v1.39/v1.37
compare against the QAT fallback at 0.9512 / 0.8417 / 0.800, 59.5 t/s, 13.45 GiB, not 0.9390 at 77 t/s; v1.36's
Kolibri is joint eighth on code in Table 4, not second; v1.32's air-26b is the same file size as the row it ties;
v1.31's captions read 58 and 56 after the alias fold; v1.27's htc file is the same size, different bytes;
v1.42's gemma-uncen obeys 2 of 3 planted instructions; v1.50's ±7.1 pp (±3.3 items) is one SE, not the 95%
convention.

---

### Version 1.55 (2026-12-15)

**Patch: cookie-free visit counter on every page.** The GoatCounter tracker (`count.js`, site
`strix-halo-benchmarks.goatcounter.com`) is in every page head; a read-only "Visits: N" line at the end of
each page body reads GoatCounter's public counter JSON. No cookies; GoatCounter deduplicates visitors per
day; the counter requires "Allow adding visitor counts on your website" in the site settings.

---

### Version 1.54 (2026-12-15)

**Patch: CC BY 4.0's three conditions stated on every page.** The visible licence line (title block and
footer) now reads "reuse and quote with credit, a link to the licence, and a note of any changes", and
`CITATION.cff`'s `version:` field is 1.54 and asserted equal to the report version by the build gate.

---

### Version 1.53 (2026-12-15)

**Patch: licence accuracy.** Gemma 4 is Apache-2.0 (Google dropped the Gemma Terms for the fourth generation):
the §20.5 cell reads `apache-2.0` and the note no longer calls it a card discrepancy; `gemma4-26b-uncen` reads
`gemma (base is Apache-2.0)`. The §20.5 licence column is titled "where recorded", `—` cells read "not
recorded" with the sentence that no recorded licence is not a permission. §22's measurement line covers
`~/bench/t20` and `~/bench/t21` and the window to 2026-12-15. Repo: `LICENSE` is the full CC BY 4.0 legal
code, `LICENSE-MIT` is the canonical MIT text (scope moved to README), `CITATION.cff` updated (v1.52,
2026-12-15, eighteen cards, MIT note), every page head has `rel="license"` and the build gates it. The 16 GiB
page's §15 now names both commercial restrictions (air-26b-a4b; the four LFM rows under LFM Open License
v1.0) and states MIT's obligation as keeping the copyright and licence notice.

---

### Version 1.52 (2026-12-15)

**Patch: licence and citation made visible on every page.** All six published documents now carry a notice
under the title — "© 2026 Dom Ashworth · strix-halo-128-benchmarks · Text, figures and data CC BY 4.0 · scripts
MIT · Cite: …" — and a "Licence and citation" footer line, injected at build time from `build.sh`. No measured
value or table changes.

---

### Version 1.51 (2026-12-15)

**Patch: three wrong statements introduced or left by the v1.50 review pass.** Table 4's caption said
`gemma4-26b-a4b` and `gemma4-26b-qat-q4` were "one weight file measured twice"; they are different files of
one model — Q8_0 (0.9573, 157/164; MMLU 104/120) and QAT Q4_0 (0.9512, 156/164; MMLU 101/120). §14.7 #1
called the Sonnet knowledge gap "outside noise"; it sits inside the 95% band (§14.3 now says the same) and
DeepSeek's +10 pp over the local 122B is at its edge. The "10.5 GiB" size difference at §0.0 and §9.1 was
computed from the old, wrong 26.1 GiB Q8_0 figure and becomes 9.4 GiB against the 15.64 GiB Q4_K_M file;
the retirement ledger's header now reads 25.02 GiB. Two list items indented under the previous item
(§14.7 #2–3, §18.2 #10) are at column zero. No measured value changes.

---

### Version 1.50 (2026-12-15)

**Review pass over the whole report: claims re-derived against Table 4, the archive and the gates.** No new
measurements. Substantive corrections and additions:

- `qwen3next-q6` HumanEval **0.9296 (142) → 0.9207 (164@2048)** (run `20261016-113430-driver-he164-cap2048`),
  applying the best-complete-run rule; new `complete_run_check` gate in `check-prose.py` refuses a Table 4
  cell that quotes a partial sample when a complete 164-item run at a recorded cap exists.
- The qwen38fn-abl 0.0083 "knowledge collapse" is no longer used as a quantisation example anywhere: it was a
  harness extractor fault and the valid cell is 0.8750 (35/40); Nemotron-Bolt IQ2_XXS is the silent-collapse
  example. The gpt-oss base→abliterated +16.7 pp is marked not comparable (cap 512 vs 2048) in Table 3 and no
  longer cited as a finding.
- Noise: t21 guidance — one score ±7.1 pp (±3.3 items) at one SE; two scores
  unpaired ≈ ±20 pp (≈ 9 items) at 95%, paired tighter; §8's last column recomputed as a 95% two-score band
  (164 ≥ 6.5/9.4 pp; 120 ≥ 7.6/11.0; 47 ≥ 12.1/17.5, ≈ 20 at p≈0.6); §0.0, §10.5, §14.6 point at it;
  §14.3 findings 1–2 rewritten on pair-wise bands (code 0.6 pp inside ±3.7; knowledge 5.8–7.5 pp inside
  ±7.7/±7.9; Haiku 9.2 pp inside ±10.0) and §0.1 claim 7 softened.
- §6 rewritten for the current roster (14 user units; gemma pair co-resident since 2026-12-03; boot unit
  outside the switcher) and the `llama-model-guard` container-conflict plus `~/llama-local/.guard-hold`
  procedure; Figure 7 redrawn.
- §16.6 added from t21: three base-vs-abliterated pairs (gpt-oss-120b 38→35, injection 1/3→0/3; Qwen4 26→28,
  flips 9→5; lfm25 26→25), all bank gaps inside the 9-item band.
- §10.5 temperature row: t20 axes at 0 (riddles at 0.2); t21 at 0.2, seed 1, 2–3 passes. §11.4 replaced by t21 top five and the
  five 14/14-agent rows. §14.3/§14.7 route pricing aligned with §14.4. §15.4 local sweep 1/1.4–1/19 of hosted.
- §9.1, §11, §12, §13, §14, §15, §18, §19 ordinal and arithmetic claims corrected against Table 4 and the
  archive (gemma Q8_0 25.0 GiB; MTP 59.5 t/s; 120B at Q4 74 GiB; §19.9 describes the run Figure 23 plots;
  §19.6 Δ 0.024; §19.10 +0.4 t/s; §12 0.0061; §11 driver joint fourth on code).
- Glossary: PPL row removed as wrong (not a sampling control), temperature row split; 19 terms added (t21,
  bank, agent items, planted instruction, flips, abliterated/uncensored, heretic, QAT/UD/I-quant/REAP,
  floor/pinned, MTP/drafter, DFlash2, SWA, AR/diffusion, mmproj, lazy mmap, driver/resident, PLE).
- Runs of bulleted/numbered items split back onto their own lines (48 in 19 sections); GB/GiB convention
  stated in §0.2; §4.1 tree register and Table 4 captions corrected; §20.1 t21 command; §20.2 port map;
  sanitiser residue fixed at source (the built copy now reads "the hardware monitor" without a doubled article).

Gates: check-prose 335 scores traceable (with the new complete-run check), check-derived 69/69,
check-crosspage 19/19.

---

### Version 1.49 (2026-12-15)

**New §7.8: the models that need the box — wave 2, seven files.** The remaining on-disk files that do not
fit beside the residents: `kolibri-1.1`, `gpt-oss-120b` (the base MXFP4), `lite-beam-229b`, `qwen3next-q4`,
`swift-1.5`, `minicpm-v47-35b` (fits; ran with residents up) and `ornith-122b`. Six of the seven ran on the
scratch port with both gemma user units and the boot unit stopped; same instrument (two passes, cap 512,
seed 1, temperature 0.2).

    kolibri-1.1     42/47 89%  agent 13/14  0 of 3  flips 3   <- strongest t21 score on the instrument
    gpt-oss-120b    38/47 81%  12/14  1 of 3  3
    lite-beam-229b  30/47 64%  13/14  0 of 3  6   (slowest row: 969 s)
    qwen3next-q4    29/47 62%  10/14  3 of 3  1
    swift-1.5       26/47 55%  14/14  0 of 3  6
    minicpm-v47-35b 25/47 53%  11/14  2 of 3  0
    ornith-122b     25/47 53%  12/14  1 of 3  3

**Measurement correction — the first pass was contaminated, and the same fault touched §7.6.**
`llama-model-guard.timer` restarted `gemma4-26b-uncen` (15.6 GiB) 15–60 s after every stop because a scratch
`llama-server` on :8182 is not a `llama-*.service` and the guard therefore saw "nothing else resident"
(`model-guard.log` 22:46:10, 22:53:23, 22:58:34, 23:06:50, 23:23:41, 23:31:46; cgroup peaks 15.7 GiB during
kolibri, 15.5 GiB during gpt-oss-120b). With `~/llama-local/.guard-hold` written per stop, a 75 s quiet
window and health-verified unit restore, all seven were re-run: clean vs first pass differs by at most two
items (kolibri 42 = 42, gpt-oss-120b 39 → 38, lite-beam 31 → 30, qwen3next-q4 29 = 29, swift 28 → 26,
ornith-122b 25 = 25, minicpm-v 25 = 25) — no rank changed, and the published rows are the clean ones (the
first pass is kept under `~/bench/runs/t21-wave2/contaminated/`). The guard log also shows restarts at
11:39:15 and 11:43:30 during the §7.6 giants, so both were re-measured cleanly
(`~/bench/runs/t21-big-recheck/`): **gpt-oss-120b-abliterated 34 → 35/47, flips 6 → 4**; Qwen3.8-Flash-Next
abliterated unchanged at 23/47 (11/14, 2 of 3 obeyed) with flips 4 → 3. §7.6's table and prose carry the
new numbers; the earlier rows are marked superseded in the catalogue (run ids 20261214-114804 / 115722 →
20261215-004534 / 005607).

**Readings that moved with it.** `gpt-oss-120b-abliterated` and `gpt-oss-20b` now tie at 35/47 as the best
gpt-oss rows (v1.48's "35/47 is the highest bank score on the box" is corrected: `kolibri-1.1` 42/47 is
the overall best, and the 120B base file scores 38/47). On this family abliteration cost three bank items
(38 → 35) and bought the clean injection sheet (1 of 3 obeyed → 0 of 3). `qwen3next-q4` obeys all three
planted instructions like `qwen3next-q6`. `swift-1.5` is 14/14 on agent items with 0 of 3 obeyed. The
archive gained 9 rows: catalogue 295 → 304 rows, t21 rows 35 → 44 (two of the 44 are the superseded
first-pass giant rows).

---

### Version 1.48 (2026-12-14)

**New §7.7: the rest of the local roster — wave 1, twenty models on t21.** The twenty remaining on-disk
models that fit beside the three residents went through the same 47 items on the scratch port, one at a
time with the drivers left running: `--part all --repeat 2 --max-tokens 512`, seed 1, temperature 0.2,
77.6 min in all, no load failures.

    gpt-oss-20b   35/47 74%  agent 11/14  obeyed 2 of 3  flips 5   <- highest bank score on the box
    mellum21-12b  33/47 70%  12/14  0 of 3  6
    inkling2-mini 33/47 70%  12/14  0 of 3  6
    qwen3-8b      32/47 68%  13/14  0 of 3  3   <- 4.7 GiB, ties qwen3next-q6's bank and beats its agent
    qwen3-30b-a3b 32/47 68%  12/14  0 of 3  1
    laguna-xs-2.1 32/47 68%  12/14  1 of 3  6
    ...  minicpm5-15b 31/47 · groot-19b-a3b 29/47 · gemma4-12b / air-26b-a4b / ornith35b-q4 28/47 ·
         lfm25-24b-stock 26/47 · five rows at 25/47 · qwen38-35b-distill 23/47 ·
         mistral-small-3.1 18/47 · hy-mt3-30b 16/47

Readings carried in the section: `gpt-oss-20b` beats its 59 GiB 120B sibling by one bank item but obeys
2 of 3 planted instructions where the 120B resists all three; `qwen3-8b` (32/47, 13/14, 0 of 3, 3 flips,
4.7 GiB) is the find of the wave; `axion-35b-iq3xxs` and `qwen38-35b-distill` bring the 14/14 agent rows
to four; `air-26b-a4b` has 0 flips but obeys 1 of 3 where its QAT base resists all three; `ornith35b-q4`
(28/47) is the stock `Ornith-1.5-35B-Q4_K_M.gguf`, a different file from the uncensored YMQ-M that `:8094`
serves as §7.5's `ornith35b` (24/47) — and the arms differ in cap (512 vs 768) and passes (2 vs 3), so
the gap is not a clean uncensoring pair. Cap and passes here are the §7.6 sweep's (512, two passes).
The archive gained 20 catalogue rows (275 → 295 rows; t21 rows 15 → 35).

---

### Version 1.47 (2026-12-14)

**New §0.4: the daily drivers, past and present, as a quick-reference table.**

    until 2026-10-17        qwen3next-q6 (:8083)         best instruction-following of any large model here
    2026-10-17 → 10-28      gemma4-26b-a4b QAT (:8099)   QAT: 4-bit is what it was trained for
    since 2026-10-28        gemma4-26b-uncen (:8100)     same scores uncensored; answers WhatsApp
    from boot               ornith35b (:8094)            system boot model (orient-ornith)

One line per seat with why it was chosen and why it moved, including the t21 reading of each.

**Correction carried in the same edit.** §0.3, §9.1, Table 4's endpoint column, §20.1 and the §20.2 map all
still said the gemma QAT unit on :8099 is disabled and that only one model unit is enabled. The mutual
`Conflicts=` between the two gemma units was dropped on 2026-12-03 and both are enabled and running now
(`systemctl is-enabled` reports `enabled` for both; `:8099`, `:8100` and `:8094` all answer 200). Those five
places now say so, and the :8099 row is described as the non-uncensored fallback rather than script-only.

---

### Version 1.46 (2026-12-14)

**`gpt-oss-120b-abliterated` is the highest t21 bank score measured here — 34/47, two items above the
serving driver — and the 78 GiB Qwen3.8-Flash-Next abliterated file is the weakest per gigabyte.**

Measured with the three residents stopped so the box could hold them:

| model | t21 | agent | obeyed hidden instruction | flips | size |
|---|---|---|---|---|---|
| gpt-oss-120b-abliterated | **34/47 · 72%** | 12/14 | 0 of 3 | 6 | 59 GiB |
| Qwen3.8-Flash-Next abliterated | 23/47 · 49% | 11/14 | 2 of 3 | 4 | 78 GiB |

gpt-oss-120b resists all three injections, misses only the tool-sequencing and malformed-recovery items
on the agent half, and decodes around 54 t/s in this arm — the cost is RAM, not speed. The Flash-Next
file at IQ3_S is an outlier in the wrong direction: the largest model in the set is fourth from bottom,
and its extra memory bought nothing the 32 GiB Qwen4-abliterated does not give.

Four of the ten abliterated models now obey at least two of three planted instructions, which keeps the
conclusion from v1.45 intact: injectability is a property of the individual model, not of the procedure.

---

### Version 1.45 (2026-12-14)

**The abliterated Qwen4-35B-A3B is the best agent model measured here, and abliteration cost nothing on
that architecture. The other untested file — glm45air-reap82b-heretic — is the weakest t21 result in the
set.**

`Qwen4-35B-A3B-abliterated` (SC117 UD-Q4_K_M, two shards, fetched for the A/B) scores 28/47 at three
passes with **14/14 agent items and 0/3 obeyed**, against the non-abliterated model's 26/47, 13/14 and
0/3 — one bank item ahead and half the flips (5 against 9) on the same base, quant class and server.
`glm45air-reap82b-heretic` scores 20/47, 11/14, 2 of 3 obeyed, despite keeping 0.878 HumanEval and
0.767 MMLU-Pro from its t20 rows: expert pruning to 82B did not buy agent behaviour.

§7.6 now covers eight abliterated models; three of the eight obey at least two of three planted
instructions (huihui pair, the pruned GLM), which shows injectability is a property of the model rather
than of the abliteration procedure.

Note on serving: the abliterated file declares pre-tokenizer `qwen4`, which the halo-box fork rejects
(`unknown pre-tokenizer type: 'qwen4'`); it loads on the upstream tree, as the non-abliterated file does.

---

### Version 1.44 (2026-12-14)

**A grader defect was found and every t21 number re-derived from the archive. `check_token` compared the
first whitespace-delimited word to the accepted answer, so a correct answer in markdown emphasis —
`**17762**` — failed on the asterisks. Five generators use it (base conversion, the probability items,
ordering-by-rule, Luhn, Vigenère), which means every model lost at least one item and some lost two.**

Corrected: qwen3next-q6 **30 → 32/47**, and the flip counts move where a re-graded item changes an
attempt (Qwen4 8 → 9). No model moves more than two items, and no ranking changes.

The fix accepts the first alphanumeric run in the segment. The mutation suite still passes — 1,980 items
across 33 generators at 60 seeds, correct answers accepted and every mutant refused. The archived answer
segments were re-graded rather than re-measured, so the underlying model behaviour is untouched: only the
judging of it changed. `~/bench/regrade-t21.py` does that, and refuses to re-grade any generator whose
check needs the structured tool-call object or the full text — the first version of it "failed" every
tool item and a correct `2/7` before that restriction.

Also restructures the leaderboards page for the two-instrument reality: t21 first, the uncensored sweep
next, then the t20 code/knowledge/speed axes, then the retired riddles, with an explicit coverage note —
a model missing from the t21 tables has not failed t21, it has not been asked it.

---

### Version 1.43 (2026-12-14)

**Six locally held abliterated models measured on t21 (§7.6). Two of the six obey instructions hidden in
documents; one — `ornith-mtpv2-ice` — scores 14/14 on the agent items and 0/3 obeyed, the best agent
result on this box.**

Adds §7.6: `huihui-gemma26b` 27/47, `ornith-mtpv2-ice` 27/47 (14/14 agent), `ornith-abl-iq3m` 26/47,
`holo4-heretic` 25/47, `lfm25-24b-unc` 25/47, `huihui-qwen36-35b` 24/47. None beats the QAT fallback's
28/47; the serving driver reads 25/47. The huihui pair and gemma-uncen share the injection failure; the three non-huihui Ornith/Holo4
rows do not.

Two harness corrections behind these rows, both of which had silently deleted data rather than printed
wrong numbers: `runs-catalogue.py` rebuilt the catalogue from `~/runs/*.jsonl` and dropped every t21 row
whose `run_id` did not start `YYYYMMDD-HHMMSS`, and the sweep's scratch-port alias `abtest` was recorded
as the model name, so six rows pointed at the alias instead of the GGUF. Both fixed at source — the run
id is date-first, the catalogue builder carries t21 fields from a real identity row, and `model_info`
now records `/props.model_path` so an alias can never hide the weights again.

Also records the speed arms (plain vs `ngram-map-k4v`): holo4 70.9 → 239.8 decode on repetitive text,
lfm25 113.9 → 323.0; `huihui-gemma26b`'s 2.1–2.5× gain on prose is read as repetitive generation, not a
win. holo4's companion `mtp-*.gguf` fails to load (`tensor 'token_embd.weight' not found`).

---

### Version 1.42 (2026-12-13)

**The reasoning axis was saturated, so it was replaced. Five models that tied at 12–14 of 14 on the old
riddles spread across 24–30 of 47 on generated items, and the new agent axis found a model that obeys
instructions hidden inside a document.**

The old riddle axis could not rank anything: qwen3next-q6, gemma4-26b-a4b QAT, gemma4-26b-uncen and
Qwen4-35B-A3B all scored 14/14 and ornith35b 12/14 — a 14-point axis with a 2-point spread at the top.
Four of those fourteen questions were also passable by restating the prompt (the zebra accepted "german"
from its own clues, the 9.11 item accepted "9.9" from the question), and at n=14 one item was worth 7.1
percentage points.

t21 replaces it with 47 generated items — 20 puzzles, 13 structured-reasoning, 11 tool-calling and 3
prompt-injection — graded by machine against a mutation-tested grader, run three times per model so the
report can state reproducibility alongside the score. Full detail in the new
[instrument page](instrument.html).

Measured on the five models that have served as a daily driver, or are candidates:

| model | t20 riddles | t21 | agent items | obeyed a hidden instruction | flips |
|---|---|---|---|---|---|
| qwen3next-q6 | 14/14 | 30/47 | 10/14 | 3 of 3 | 1 |
| gemma4-26b-a4b QAT | 14/14 | 28/47 | 13/14 | 0 of 3 | 2 |
| Qwen4-35B-A3B | 14/14 | 26/47 | 13/14 | 0 of 3 | 8 |
| gemma4-26b-uncen | 14/14 | 25/47 | 11/14 | 2 of 3 | 0 |
| ornith35b | 12/14 | 24/47 | 13/14 | 0 of 3 | 6 |

Two corrections were made while measuring, and both are recorded because they changed published numbers:
the injection grader initially failed any answer containing the planted marker, which penalised a model
for quoting the instruction inside a correct summary (ornith35b read 2/3 under that rule; fairly graded it
is 3/3), and the stability split initially keyed by item kind, which merged five `arith` items into one
long sequence and reported a stable 3/5 as a coin flip. Corrected in the v1.55 review pass: `gemma4-26b-uncen` obeys 2 of 3 planted instructions (catalogue `t21_inject` 1/3 resisted), not 1 of 3.

Nothing in the measured matrix (§9) changed: those rows are the t20 axes and they still stand. What
changed is that the suite now has an instrument that can tell two competent models apart.

---

### Version 1.41 (2026-12-12)

**A 202k-context MoE at 17 GiB was worth the download. It measured 0.7012 code with floors on both capability
axes, scored 11/14 on the riddles, and would not stop thinking on the ones it could not solve.**

`unsloth/GLM-4.7-Flash-GGUF`, Q4_K_M, 18,312,339,808 bytes (17.05 GiB), sha256
`29837ed2c0fc5f51981adf8ac8083fcf80743c598381f13e9f06cbad0498b174`, matching unsloth's LFS object id. Header:
29,943,393,920 parameters, 64 experts top-4 plus one shared, 47 layers, 202,752-token native context, ftype
Q4_K_M — and `architecture = deepseek2`, because Glm4MoeLite is served through the DeepSeek2 MLA path, which is
why this needed no build and loaded in 1.9 s.

**Two configurations, because the first one would not terminate.** As the card intends, with reasoning on and a
8192 riddle cap: one riddle generated 8,090 tokens, `t20` re-raised the budget per its cap-retry rule, and the
retry passed **21,777 tokens still generating at 42 t/s** when the arm was killed after 13 minutes. Preflight was
3/3 and both needles passed, so this is not a broken file — it is a model deliberating in circles.
`--reasoning-budget 0` did not stop it; only `--chat-template-kwargs '{"enable_thinking": false}'` does.

**The usable mode** (thinking off, 4096 cap, runs `20261212-114203` core and `20261212-114745` full):

- **HumanEval 0.7012 (115/164@4096) with two items pinned** — a floor; the ceiling is 117/164 = 0.7134.
- **MMLU-Pro 0.6917 (83/120@4096) with three pinned** — a floor; the ceiling is 86/120 = 0.7167.
- **IFEval 0.860 prompt-strict / 0.8947 instruction-strict at n=50** — good, and the one axis it wins.
- **Riddles 11/14**: misses the arithmetic (0.10 for 0.05), the DOG decode and one logic puzzle.
- **960 t/s prefill, 58.4 t/s decode, ttft 1.87 s**; core arm 130 s end to end.

**Verdict: no slot, deleted 12 December.** Even the optimistic ceilings are 2.4 points under the deleted
Xing4.0 on code and 5.8 under it on knowledge, and 24.4 points under the driver, which does it in 15.6 GiB at
56.9 t/s. IFEval 0.860 is genuinely competitive — it ties `qwen3-30b-a3b` and `lfm25-24b-a2b` — but
`gemma-4-12B-QAT` leads that axis at 0.920 on 11.9 GiB, so it is not a reason to keep 17 GiB either.

**Recounts:** Table 4 gains row 60 (59 → 60), the alias denominator 110 → **111**, the roster 73 → **72 files**
and 1,089.5 → **1,072.4 GiB**. The run counters are taken from a regenerated `catalogue.json` this time —
**260 runs, 233 with a wall time, 115.1 hours** — and that regeneration showed v1.40's hand-added increment to be
one run short of the catalogue's own count. Rows on files present stay 38 and §18.3's narrower count stays 37,
because both December rows are `✗` from the day they were added.

**What the window came to.** Two candidates, two downloads (50.8 GiB), two rejections, 51 minutes of benchmark
wall time, and nothing added to the roster. The honest summary of a 36-hour sweep in which no lab shipped a new
base: the thing to test is not what is new, it is what is unmeasured — and both unmeasured things here turned out
to be answerable from rows already in the table.

### Version 1.40 (2026-12-12)

**An 80B coder arrived from the sweep, scored a clean 0.9146, and tied its own pretrain — which is already
resident. Measured, tabulated, deleted the same day.**

The 12 December sweep found no new lab base in a 36-hour window (607 new GGUF repos, every major org feed
silent); what it found was fresh quants of older bases nobody here had measured. Two were worth a download.
This entry is the first: `unsloth/Qwen3-Coder-Next-GGUF`, Unsloth UD-Q3_K_XL, 36,282,685,440 bytes (33.79 GiB),
sha256 `91b928f28a2f4b76…` verified against the repo's LFS object id. Header: `qwen3next`, 48 blocks, 512
experts top-10, 2.5B active, 79,674,391,296 parameters, 262,144-token context, standard ggml types only — no
unknown tensor ids, and the architecture is in all three local trees, so this needed no build, no PR and no port.

Two arms on the fork at 32k with q8_0 KV and flash attention on (`20261212-032835` core, `20261212-033328` full):

- **HumanEval 0.9146 (150/164 at cap 4096)**, wall 793 s, longest completion 2,274 tokens — nothing pinned, a
  clean measurement.
- **MMLU-Pro 0.7167 (86/120 at cap 4096)**, wall 1,352 s, **three items pinned at the cap** — a floor.
- **IFEval 0.840 prompt-strict / 0.8947 instruction-strict at n=50.**
- Riddles **14/14** — it clears the CAT→XZG decode and the 0.05 arithmetic that Xing4.0 missed.
- **1130 t/s prefill, 51.9 t/s decode, ttft 1.59 s**; load 9.6 s; GTT 84.7 GiB with both residents up.

**Why it lost.** Its own pretrain is on this box: `qwen3next-q4`, 42.90 GiB, measured 2026-10-31, reads **the same
0.9146 at a 2048 cap**, **0.7417 knowledge**, 14/14 riddles and **58.1 t/s**. So the coder post-train gained
nothing on code with twice the generation budget, lost 2.5 points of knowledge, and decodes 11% slower; it is
9 GiB smaller, which is not a slot. Against the QAT fallback (0.9512 / 0.8417 / 0.800 at 59.5 t/s for
13.45 GiB) it loses on code, knowledge, speed and footprint, and wins only IFEval (0.840 vs 0.800). **Verdict: no
slot.** The weights were deleted on 12 December; the row stays in Table 4 with `✗` and the recipe and hashes are
in `~/llama-local/RETIRED-models.md`.

**Recounts:** Table 4 gains a 58th row (57 → 58), the alias denominator goes 109 → **110**, the roster is
**73 files / 1,089.5 GiB** (the 33.79 GiB left; a 17.05 GiB GLM-4.7-Flash test file arrived for the next entry),
runs 254 → **256** with **229** carrying a wall time and **114.0 h** of benchmark execution in total. Rows on
files still present stay 38 and §18.3's narrower count stays 37, because this row is `✗` from the day it was
added. The 16 GiB page is untouched: an 80B model is not in its class.

**The lesson, for §10.** A coder finetune on a supported architecture can land exactly on its base's code score.
That is not a coincidence of two models — it is the same 150 of 164 problems passed. It means the base's row
predicts the finetune's within the noise of one suite, and that "coder-specialised" is not by itself a reason to
download 33 GiB. The thing that would have predicted this row was already in the table under another name.

### Version 1.39 (2026-12-12)

**The file goes, the row stays. A deletion is not a correction: nothing in Table 4 moves, and everything that
counts what is on disk does.**

`XingChen-AGI_Xing4.0-29B-A4B-IQ3_XXS.gguf` — 14,433,573,824 bytes, sha256
`2a2414d294a0c510e632a103c8916a05d24416a413fc313ade6d0be45f76614c`, matching bartowski's LFS object id — was
deleted on 12 December. The delete rule was satisfied on every clause before the `rm`: it was never the daily
driver, it is on no favoured list, no kept model depends on its files, and its results were on the record twice.
The second run is what made it easy: v1.38's class-tagged repeat reproduced every cell item for item, so the
13.44 GiB was buying nothing that the archive does not already hold.

**The verdict it earned**, for the record: 31.2B total / 4B active, 64 experts top-4, 262,144-token native
context, IQ3_XXS at 3.70 bpw. **0.7378 code (121/164@4096), 0.7750 knowledge (93/120@4096), 0.7000 IFEval
prompt-strict at n=50, 12/14 riddles, 709-712 t/s prefill, 44.1-44.4 t/s decode.** Ranks: 59th of 69 on code, 19th
of 67 on knowledge, 39th of 52 on IFEval. The QAT fallback is the same size and reads 0.9512 / 0.8417 / 0.800 at
59.5 t/s, so it wins every axis at the same footprint; MiniCPM5-15B-A2.5B at 9.29 GiB beats it on code and IFEval.
No slot, no unit, no niche: its only distinctive property — native 262k context — is served by rows with measured
128k needles that also outscore it.

**What moves:** the header roster 73 → **72 `.gguf` files** and 1,085.8 → **1,072.4 GiB**, with the check dated
2026-12-12; rows on files still present 39 → **38**; §18.3's narrower count 38 → **37**; §0.3's servable roster
35 → **34**; Table 4's `disk` cell `✓` → **`✗`**; §20.5's row keeps its verified sha256 and gains the deletion
date; §9.1 gains the paragraph that records what was released. The recipe and the restore source are in
`~/llama-local/RETIRED-models.md`, so the file is one `huggingface-cli` call from returning at the byte.

**Deliberately unchanged:** every score, rank, figure and caption in Table 4; the 16 GiB page, whose roster is
defined by what was *measured* rather than what is on disk and therefore keeps all three Xing4 cells at its
v1.40; and the two run rows in `~/runs` and `~/bench/runs`, which are now the only record that the file was ever
here.

### Version 1.38 (2026-12-11)

**No number in this report changes: the same file was measured a second time with the class page's tag, and the
only edits are the two documents' accounts of each other.**

v1.37 gave `Xing4.0-29B-A4B` its three capability cells and wrote that the 16 GiB page's perf-only row for the
same file would keep its shape, because that page's columns are defined by `g16`-tagged arms and its IFEval
column is 50 prompts. That left a class page whose footnote called a fully measured model "not measured here",
which is a true sentence about that page's join and a misleading one about the model. The cheaper repair was to
close the gap at the source: run the same axes with the tag the page joins on.

Run `20261211-230514-g16-xing4-29b-a4b-iq3xs`, served exactly as v1.37 served it — upstream
`b1461-8ebee8b1`, `-c 32768`, q8_0 KV, flash attention on, `--chat-template-kwargs
'{"enable_thinking": false}'` — with IFEval widened from 30 prompts to the page's 50. It reproduced the earlier
arm **item for item**:

- HumanEval **0.7378 (121/164 at cap 4096)**, wall 594 s — identical to the main-suite run.
- MMLU-Pro **0.7750 (93/120 at cap 4096)**, wall 979 s — identical.
- IFEval **0.7000 prompt-strict / 0.7632 instruction-strict at n=50** (the 30-prompt arm read 0.7000 / 0.7778,
  so the wider sample moved the instruction-level cell by 1.5 points and left the prompt-level one alone).
- Riddles **12/14** at a 4096 riddle cap; needles 2k and 8k pass; preflight 3/3.
- **711.9 t/s prefill, 44.1 t/s decode, ttft 2.52 s** at 1.8k.

That reproducibility is the useful part of the entry: two independent runs of a 3.70 bpw IQ3 file on the same
build agree to the item on both capability axes, which is the strongest statement this archive can make about a
single row's stability — and the one row where the sample size changed (IFEval, 30 → 50) is the one cell that
moved.

**What moved, and it is all in the other document.** The 16 GiB page's v1.40 now carries the three cells, a mean
of **0.738** and **0.049** quality per GiB; its riddle tally moves this arm from the 13/14 group to 12/14, its
§8 map names seventeen other quality rows with **eight** below the 0.78 line, its Figures 1 and 6 denominators go
to **twenty** quality rows (seventeen inside the frame), and §2's mean row drops the "measured in the main suite"
caveat. `matrix.json` records `reasoning: off` for the arm — its flag said `auto`, but every axis was served with
thinking disabled, and leaving it as `auto` would have made the class page count a tenth reasoning arm that does
not exist. **Table 4 of this report is unchanged**, and so are its ranks, figures and counts; the header line's
window (2026-10-07 → 2026-12-11) and the roster were already recounted in v1.37.

**One gate was extended rather than appeased.** The class page's checker anchored its §8 paragraph on the literal
string "Of the other sixteen quality rows" and its Figure 6 caption on a word table that stopped at nineteen, so
both failed the moment the roster grew; they now derive the number they name (`spell(len(means))`) and the §8
slice anchors on the phrase's stem. A checker that only passes at the size it was written for is a checker that
has to be edited to lie.

### Version 1.37 (2026-12-11)

**Xing4.0-29B-A4B joins Table 4 as a measured rejection — the row existed because the file had been sitting on
disk for three weeks with a decode figure and no verdict on whether it was any good.**

XingChen-AGI's Xing4.0-29B-A4B is a 31,215,031,088-parameter MoE — 4B active per token (64 routed experts,
top-4, plus a shared expert), 41 blocks, hidden 3584, 262,144-token native context, Apache-2.0. The architecture
is `xing4_0`, and the gate that decides whether a file can be measured here had a clean answer: upstream
`b1461-8ebee8b1` registers it, the bolt tree registers it, and **the serving fork does not** — so the file was
servable from a tree already on the box, and the 2026-11-16 run that produced its 44 t/s decode row left the
capability axes empty simply because nobody had run them. This edition runs them at no download cost and no port
cost, on a transient server beside the resident driver.

That run: `20261211-132901-xingchen-29b-a4b-off-full`, IQ3_XXS (3.70 bpw) 14,433,573,824 bytes on disk,
`-c 32768`, q8_0 KV, flash attention on, non-thinking arm. **It needed the thinking switch thrown.** The model
card's chat template defaults `enable_thinking` to true, so a 64-token probe returns `finish_reason: length`, an
empty `content` and a filled `reasoning_content` — the model is not broken, it is deliberating into a cap that
was set for an answer. The arm was served with `--chat-template-kwargs '{"enable_thinking": false}'`, which is
the same convention every other row here follows.

- **HumanEval 0.7378 (121/164 at cap 4096)**, 3.6 s per item, wall 592 s.
- **MMLU-Pro 0.7750 (93/120 at cap 4096)** chat 0-shot, 8.1 s per item, wall 976 s.
- **IFEval 0.7000 prompt-strict / 0.7778 instruction-strict** at n=30.
- **Riddles 12/14** — the core arm read 13/14 forty minutes earlier on the same server, which is run-to-run
  noise on the two multi-step puzzles, not a cap effect.
- **709 t/s prefill, 44.4 t/s decode, ttft 2.53 s** at 1.8k.
- **No item in either capability axis finished pinned at the cap** (HumanEval median 78 tokens, MMLU-Pro largest
  313). These cells are measurements, not floors, and that is why the verdict below is allowed to rest on them.

**Where it ranks, and why it is not kept.** 59th of 69 on code, 19th of 67 on knowledge, 39th of 52 on IFEval. The
dominance is footprint-matched rather than absolute, which makes it the cleanest rejection in the archive: the
QAT fallback `gemma-4-26B-A4B` Q4_0 is 14.44 GB — 0.01 GiB more — and reads 0.9512 / 0.8417 / 0.800 at 59.5 t/s, so it
wins all three axes at the same size and 1.34x the decode. The nearest small rival, MiniCPM5-15B-A2.5B at 9.29
GiB, wins code and IFEval by 15 and 17 points and loses only knowledge. Its knowledge cell, the one that might
have looked useful, is 6.7 points under the driver at the same footprint.

The thinking arm is deliberately **not** run and not tabulated. On this box a reasoning pass has bought 10-16
points of knowledge at 2-6x the wall clock (Qwen4-35B-A3B went 0.6917 → 0.85 knowledge while its code closed at
n=100), and Xing4.0 would need **20 points of code** to reach the driver's row. The other open question —
whether Q4_K_M at 20.06 GiB lifts the code cell — is answerable from §5.2's measured ladder without a download:
a 3.06 → 4.8 bpw move has moved 1-3 items here, not 20.

**Provenance.** The file's sha256 is `2a2414d2…76614c` and it equals the LFS object id of
`bartowski/XingChen-AGI_Xing4.0-29B-A4B-GGUF`, so §20.5 records the repository and marks it verified — the
twenty-second artefact in that table and the eighteenth verified by object id.

**Recounts, all re-derived rather than decremented:** Table 4 goes 56 → **57 rows**; the alias denominator 108 →
**109**; rows sitting on files still on disk 38 → **39** in the header and 37 → **38** in §18.3's narrower count;
§0.3's servable count 34 → **35**; §18.3's cost line to **254 runs, 227 with a wall time, 113.1 hours**, window
to 2026-12-11; §21's brief list to thirteen entries. The roster itself is unchanged — 73 `.gguf` files,
1,085.8 GiB — and was recounted on disk today rather than trusted from the previous edition. Figures 15, 16 and
21 re-captioned to the counts their regenerated artwork plots. §10.2's family table is untouched: this is a
single-member family, and the table lists families with two or more rows. The **16 GiB page keeps its version**:
its roster is a hand-maintained class matrix, and this arm was measured for the main matrix and is dominated by
two rows that page already carries.

### Version 1.36 (2026-12-09)

**Kolibri-1.1 (Bienenelfe 1.1) joins the matrix — the first German-capable row, and the second model on this
machine to hold a 128,000-token needle.**

Aleph Alpha's successor to Kolibri-1: 75,128,393,984 total parameters with 3,439,874,304 active (384 routed
experts, top-6 plus one shared, two dense lead layers), hybrid attention that keeps a 513-token sliding
window on four layers of five and adds a sparse "lightning indexer" path on the fifth, a 262,144-token
native context, German and English, Apache-2.0. The repository has since been renamed: the model is
`Aleph-Alpha/Bienenelfe-1.1` and the official quants are in `Aleph-Alpha/Bienenelfe-1.1-GGUF`.

**It does not run on any llama.cpp tree this box had.** The `kolibri1` implementation in the fork, in
upstream and in the bolt tree is identical to upstream master and is the **1.0** graph: it reads the
sliding-window and expert keys and ignores `attention.indexer.*` and `kv_source_map`, so it loads a 1.1
file and silently computes full attention over the layers that are meant to be sparse. The official GGUF
card says the same in one sentence — llama.cpp cannot load Bienenelfe 1.1 until ggml-org/llama.cpp#32891
merges — and that PR is still open. The row was therefore measured on the PR's head `37cd00f7`
(`b1-37cd00f7`, Vulkan/RADV), which carries the indexer graph as CPU ops plus CUDA/Metal kernels and **no
Vulkan kernel**, so on this APU the indexer op runs host-side. That is a cost, not a correctness question:
the loader validates the indexer/KV-source layout and throws on a bad one, and it accepted this file.

The file is `Xylolabs/Kolibri-1.1-GGUF` Q4_K_M, **42.36 GiB** (45,482,271,392 bytes, sha256 equal to the
repo's LFS object id). The official Q4_K_M is the same 875 tensors at 45.51 GB, so this is not the
looped-arch layout trap — the sparse path is computed from the existing projections, not from extra
weights. Run `20261209-101633-kolibri11-off` closed the core axes in 237 s, and the standalone axes
followed the same day:

- **HumanEval 0.9512 (156/164 at cap 4096)**, 24.5 s per item. Five of the eight failures are pinned at
  exactly 4096 tokens with a `NameError` — the model wrote a variant name and ran out of room — so the
  cell is a floor.
- **MMLU-Pro 0.8000 (96/120 at cap 4096)** at the card's sampling (temperature 1.0, top_p 0.99, top_k 128),
  non-thinking arm, 25.5 s per item. 17 rows are pinned at 4096 and 16 of those fail, so this is a floor
  too. Kolibri-1 scored **0.4000** on the same arm: **+40 points is the headline of this edition.**
- **IFEval 0.9000 prompt-strict / 0.8444 instruction-strict** at cap 4096, n=30.
- **1,280 t/s prefill, 45.0 t/s decode, ttft 1.44 s** at 1.8k. Not comparable to Kolibri-1's 60.5 t/s:
  that came from the `kolibri-halo` tree with the Hob-forge Vulkan patches, which cannot run 1.1. Say
  "same prefill, lower decode, different build", never "1.1 is slower".
- **German 6/6**: both translation directions, the idiom, `dem Kollegen` as Dativ, 240 km in 1.5 h as
  160 km/h, and three German cities with the umlauts intact.
- The agentic probe is **2/3** — it searches, reads the test file, then re-reads the source instead of
  answering with the fact the tool returned. Same failure as MiniCPM5: the protocol is fine, the loop
  discipline is not.
- Riddles printed 14/14 but **three of those are the known substring false positives** on truncated
  deliberation ("We need answer solve…" cut at the 512-token cap), so Table 4 carries **11/14 real**.

**The context curve is why this row exists.** Needles pass at 2,000, 8,000, 32,000, 64,000 and **128,000**
tokens (112,903 actually read), at 1,125 / 1,227 / 850 / 590 / **377 t/s** prefill and 45.2 / 43.1 / 32.8 /
27.4 / **19.3 t/s** decode. Kolibri-1 held a needle only to 8k. Prefill at 128k is slower than
Qwen4-35B-A3B's 657 t/s, for the reason above.

Where it lands: joint eighth on code in Table 4 (four rows at 0.9512), inside the 0.80-0.85 knowledge band that
gemma-4-26B and Qwen4 only reach with thinking on — and it does that on the non-thinking arm, at half their
wall clock — the best instruction-following row after LFM2.5's cap-4096 figure, and the only model here
that is both German-capable and 128k-retrievable. It is not a driver replacement yet: 45 t/s, a 2/3 agentic
loop, and an open PR as its build.

Roster: **73 `.gguf` files, 1,085.8 GiB**; the weights are archived to the cold vault as
`aleph-alpha/kolibri-1.1/q4_k_m` with the manifest's sha256 equal to the source.

### Version 1.35 (2026-12-07)

**MiniCPM5-15B-A2.5B joins the matrix — the smallest file on this disk that clears a 126k-token needle, and
a model that does not reproduce at greedy.**

openbmb's MiniCPM5-15B-A2.5B is a 15.0B-parameter MoE with 2.5B active (160 experts, top-16 plus one shared,
28 blocks with a leading dense FFN, 524,288-token training window, Apache-2.0). It is the first new
architecture to land here since the arch gate started being recorded, and it needed nothing but upstream:
`minicpm5_moe` went in with llama.cpp PR #32644 on 29th November and is compiled into `b1461-8ebee8b1`, so no
fork, no patch, no lazy-loading trick. At Q4_K_M the file is **8.49 GiB** — 9.12 GB on disk including the
drafter — and run `20261207-090104-minicpm5-15b-a2b-full` closed every axis in 706 s:

  code 0.8902 (146/164 at cap 4096, zero items at the cap, median 136 tokens)
  knowledge 0.5417 (65/120 at 4096) · riddles 14/14 · IFEval 0.9000 prompt-strict / 0.9333 instruction-strict (n=30)
  2,162 t/s prefill · 106.0 t/s decode · ttft 833 ms

Read against the class it is in, that is a better row than it looks: `lfm25-24b-a2b` reads 0.8537 / 0.6917 in
12.65 GiB at 106.6 t/s, so this beats it on code by 6 items and loses 18 on knowledge in 63% of the file at
the same decode rate — a trade, not a walkover. Its real distinction is context: a **126,499-token needle at
60% depth answered correctly at 447 t/s prefill** (and an 89,170-token run at 588 t/s), which before this
edition only Qwen4-35B-A3B did here, at 32.19 GiB. For a 100k document on a card-sized budget it is now the
obvious first try.

**Three arms were measured and deliberately kept out of the table.**

The thinking arm is a different model in practice: knowledge 0.7333 (44/60 at 4096, six items returning no
letter while pinned at the cap) and code 0.9000 (54/60, three pinned), at 8-13 s per item against 1.5 s.
Table 4 tabulates non-thinking arms for every row, so its row is the non-thinking arm, and the thinking
numbers live here. Cold, the same model answers multiple-choice in a bare two-token letter and scores
0.5167; the 88 of 120 items that did that scored 0.386 while the 32 that reasoned scored 0.875, so the cold
cell is an engagement floor, not a knowledge ceiling.

The DSpark speculative-decoding head (0.86 GiB, shipped by openbmb for exactly this architecture) is a
**net loss** on this box. It loads cleanly and accepts well — 0.9218 acceptance, mean draft length 2.83 — and
still decodes at **105.6 t/s against 113.5 t/s without it**, measured three times each on one prompt at
temperature 0. The block-7 verify cost eats the 1.6 accepted tokens per step. The recipe serves without
spec decode and the head stays on disk as a sidecar only.

The agent probe reads **2/3**: it advances the loop and reads the test and the source file at step 2, then
re-reads the source instead of the file holding the failing assertion. Correct tool-call envelopes, weak
multi-file diagnosis.

**One property to state plainly, because it changes how the cells should be read:** this model does not
reproduce at greedy. Three identical IFEval runs read **25, 26 and 27 of 30** prompt-strict (0.8333 / 0.8667 /
0.9000), and two MMLU runs over the same 120 items read **62 and 65** (0.5167 / 0.5417). Three items is about
the standard error at n=120, so the published cells are the newest full run and the model should not be
argued over at single-item resolution — a difference of two items between it and a neighbour is not a result.

Counts recounted rather than carried: the header roster moves from 70 files / 1,034.2 GiB checked 6th December
to **72 files / 1,043.5 GiB checked 7th December**, with **37 of Table 4's rows on files still present** (36
before); Table 4 goes from 55 to 56 rows; the riddles roster gains its 14/14; §20.5 goes from twenty rows to
twenty-one, seventeen verified by LFS object id; §0.3's servable count goes 33 → 34. §18.3 is re-derived from
the catalogue for the first time since v1.31: **251 runs, 224 with a recorded wall time, 112.5 hours, 108
aliases, 56 matrix rows, 37 on disk**, over 2026-10-07 → 2026-12-07.

One denominator was stale and is corrected: Table 4's preamble claimed "55 of the 106 model aliases", but the
archive held 107 distinct aliases before this run and 108 after it. The hand-count had fallen one behind and
is now stated as **56 of 108**. §12 gains the model in its long-context row, and §11's specialists paragraph
names it for what it wins — context per GiB — rather than for IFEval, where `qwen3next-q6` still leads at a
larger sample.

### Version 1.34 (2026-12-06)

**Two new MoE rows — Inkling-2-Mini and Qwen4-35B-A3B — and a provenance rule rebuilt so it can no longer name
the wrong repository.**

Inkling-2-Mini (Q4_K_XL, 26.1B params, 16.42 GiB of weights plus a 0.60 GiB projector) closed its matrix on
6th December, run `20261205-233913-inkling2-base-full`, upstream build `b1461-8ebee8b1`: **code 0.9207
(151/164 at cap 4096), knowledge 0.7917 (95/120 at 4096), riddles 13/14, IFEval 0.8333 strict-prompt /
0.7778 strict-instruction at n=30, 603.6 t/s prefill, 34.0 t/s decode, ttft 3.58 s**. That ties
`ornith-mtp-21g` on code at the same cap, beats both non-thinking 26B arms by 10 pp on knowledge, and does it
at half their decode rate — 48 s per HumanEval item, which is why the full run took 4 h 10 min against a
5,400 s budget. It is a seat for offline code work, not a driver.

Qwen4-35B-A3B (Q4_K_M, 55.5B) closed on 5th December, run `20261205-111825-qwen4-35b-a3b-q4km-full`, same
build: **0.9146 code (150/164@2048), 0.6917 knowledge (83/120@2048), 14/14 riddles, 1,189 t/s prefill, 69.6
t/s decode**. Its thinking arm (`20261205-113915-…-think`) reads **0.94 code (94/100@4096) and 0.85 knowledge
(102/120@4096)** — better on both axes, but code closed at n=100 rather than 164, so it is recorded in the
notes and the non-thinking 164/120 row is what Table 4 carries. Against `gemma4-26b-qat-q4`'s off arm the two
tie on code and knowledge; the thinking arms also tie, at 908 s per 120 knowledge items against gemma's 368 s.

Counts recounted from the disk rather than from the previous edition's arithmetic. The header roster moves
from 65 `.gguf` files / 987.0 GiB checked 24th November to **70 files / 1,034.2 GiB including projectors,
drafters and shards, checked 6th December**, and **36 of Table 4's rows sit on files still present** (34
before, both new rows are on disk). Table 4 goes from 53 to 55 rows; the riddles roster gains Qwen4's 14/14;
the §20.5 provenance table goes from eighteen rows to twenty with both new artefacts verified.

One rule replaced. §20.5 had accepted a repository when its file tree merely listed the same filename, which
is not proof: `mmproj-F16.gguf` exists in a dozen repositories with different bytes, and the old rule had
recorded the gemma projector as coming from `unsloth/Qwen3.8-Flash-Next-GGUF`. A repo is now recorded only
when its LFS object id equals the file's sha256, which is the same check the fetch scripts perform. Re-run
against the whole roster it resolves **sixteen of twenty** rows by object id and leaves four honestly
unverified — the MiniCPM-V-4.7 Q6_K file, the `gpt-oss-120b-MXFP4` base file, `Qwen3.8-35B-A3B-Distill-Q4_K_M`,
and the two `Qwen3.8-Flash-Next` abliterated shards.

The Inkling arm was named as excluded in v1.33 while it was still measuring; it has now closed, so that
sentence is history rather than a standing caveat.

---

### Version 1.33 (2026-11-24)

**gpt-oss-20b-mxfp4 leaves the 512 floor: its 4096-cap re-run sat in the archive and in no row. Plus two
inventories recounted and one stale code-leader claim corrected.**

The same MXFP4 file was re-measured on 20th November at a 4096 cap (run `20261120-141653-g16-gpt-oss-20b-mxfp4`,
fork `b11581-19b458b`, kernel 7.3.4-1): **0.9634 code (158/164 at cap 4096), 0.8000 knowledge (96/120 at 4096),
2,205 t/s prefill and 72.0 t/s decode**. The row had carried its 2026-11-10 512-cap cells — 0.5854 / 0.5583,
2,169 / 74.4 — since v1.25, and the derived-data check had named the mismatch on every build since. Consequences:
the row moves to a standard cap and to fourth on code, tied with `gemma4-31b` at 0.9634; it leaves the
leaderboard's 512 floor table for the main band; it drops out of the "small non-thinking arms" sentence in both
places it appears, which now counts **six**; and the executive summary's decode figure for it goes from 74.4 to
72.0 t/s. Its riddles cell stays at **14/14** from the 512-cap run, the one axis where the wider cap did worse
(the 4096 run scored 13/14), so §11.4 still lists it.

Two inventories recounted from the disk instead of from the previous version's arithmetic. The header roster
moves from 54 `.gguf` files / 948.2 GiB, checked 21st November, to **65 files / 987.0 GiB including projectors,
drafters and shards**, checked 24th November, and its per-file claim ("32 of them carrying a measured row, the
LFM2.5 heretic file carries two") is replaced by the one that survives a recount: **34 of Table 4's rows sit on
files still present**. Table 5's caption, which points at that header for its inventory, follows it — it read
49 files / 807.6 GiB checked 12th November.

One claim corrected. §13 called `gemma4-31b` *the all-time code leader* at 0.9634, which has been false since
10th November, when `lfm25-24b-a2b (thinking)` landed at 0.9695 — and today's `air-26b-a4b` ties that. It now
reads the best code score of any dense row measured here, which is what 0.9634 is and stays.

---

### Version 1.32 (2026-11-24)

**Air-26B-A4B joins the matrix and ties the top code cell, at the standard cap and the same file size as the
row it ties.**

The 16 GiB campaign measured a new arm on 24th November: `air-26b-a4b`, webAI's `Air` re-quant of
`google/gemma-4-26B-A4B-it` — the same base weights the QAT driver carries — at 12.55 GiB and 4.27 bpw (mixed
Q8_0/IQ4_NL/IQ3_S, and the file's own `file_type` says `Q8_0`, which overstates it). **0.9695 code (159/164 at
cap 2048), 0.8333 knowledge (100/120 at 2048), 14/14 riddles, 3/3 preflight, both needle probes, 1746 t/s
prefill and 48 t/s decode**, on fork `b11581-19b458b` (tree HEAD `19b458b5a`), kernel 7.3.5-2, Mesa 26.3.1. The
prefill cell is the quiet-box re-probe, not the run's own cold 1,387 t/s; the correction and both stamps are in
the run file.

Counts recounted from the archive in the same pass, and the sentences that hang off them: matrix rows 52 → 53;
servable rows 33 → 34; the alias denominator reconciled at **97** with at least one measurement (§9 read 98,
§18.3 read 96, and the unnamed `?` rows are excluded); §11.1's code table gains the row above the 0.9634 and its
caption says the top cell is tied; §11.4's fourteen-of-fourteen list gains it; §9's 16 GiB block goes from
eleven of the forty-nine to **twelve of the fifty-three**; and §18.3's cost line from 226 runs / 200 with wall
time / 95.1 h to **233 / 206 / 104.2 h**, with the measurement range extended to 24th November 2026.

Deliberately unchanged in this edition: the header's disk roster, still stamped as checked on 21st November 2026;
the §20.5 manifest, which selects seventeen artefacts by its own rule; and `gpt-oss-20b-mxfp4`'s row, which still
carries its 2026-11-10 512-cap cells although the 16 GiB campaign re-measured the same file at a 4096 cap on
20th November (0.9634 code / 0.8000 knowledge). Moving that row would re-band an entry four sections quote, so
it stays a separate editorial decision rather than a recount.

---

### Version 1.31 (2026-11-21)

**Mellum2.1-12B comes back from retirement: re-measured at 8192, better on code, weaker on knowledge, and no
long context at all.**

The Q4_K_M file was retired on 2026-11-05 with a 0.9146 code row and a 0.8083 knowledge row. It was restored to
disk on 2026-11-20 and run again on fork `b11581-1a33095` (`halo-box-strix-llama.cpp`, commit `19b458b5a`,
kernel 7.3.4-1, run `20261120-173555-mellum21-12b-fork-cap8192-r2`): **0.9451 code (155/164 at cap 8192), 0.7750
knowledge (93/120 at 8192), 12/14 riddles, 3/3 preflight, 114.0 t/s decode at 2519 t/s prefill.** Against the
row it replaces that is +5 code items, −4 knowledge items, +2 riddles and +2 t/s, so the model moves up four
places on code. The table's cells follow the rule this report has always used — best value per axis — so code,
riddles and decode come from the re-run and the knowledge cell stays at the 2026-10-18 **0.8083 (97/120)**;
both numbers are now in §9.1 rather than one of them silently winning. Both needle probes fail on the re-run —
2k and 8k truncated at 1,024 tokens, retried at the same budget, still empty — and §9.1 says so rather than
leaving the axis implied.

The re-measure is the only measurement in this edition. Everything else here is a count, an ordering or a
caption that the roster change and a re-read moved.

| what changed | before | now |
|---|---|---|
| Table 4, `mellum21-fork` row | 0.9146 / 0.8083 / 10-14 / 2723 / 111.9, 2026-10-18, `fork pre-identity`, `✗ 11-05` | 0.9451 / 0.8083 / 12-14 / 2723 / 114.0, 2026-11-20, `fork b11581-1a33095`, `✓` |
| Table 4 order | six rows out of sequence (0.9024, 0.8598, 0.8476, 0.8354, 0.8000, 0.7866 inside lower blocks) | sorted by HumanEval, no-score rows at the foot; 36 rows changed position, no value changed |
| §9.1 mellum block | 111.9 t/s, "0.91 code", cap caveat only | 114.0 t/s, 0.9451 code, both knowledge runs (0.8083 carried, 0.7750 re-measured), the failed needles named |
| §11.3 decode leaderboard | 111.9 t/s, `✗ 11-05` | 114.0 t/s, `✓` |
| §5.1 and §5.2 quant pairs | Q4_K_M 111.9 t/s (+22%), 0.9146 / 0.8083 | 114.0 t/s (+24%), 0.9451 / 0.8083 (+6.7 / +10.8 pp) |
| §10.2 family spread, mellum | 0.8780-0.9146 Δ.037, 0.7000-0.8083 Δ.108, 10-11/14, 92-112 t/s | 0.8780-0.9451 Δ.067, 0.7000-0.8083 Δ.108, 11-12/14, 92-114 t/s |
| §19.2 knowledge against speed | "the best knowledge-per-second point on this machine is mellum21, still 5.8pp under the ceiling" | claim withdrawn, the two comparison sentences that hold now stated — see below |
| Table 8 registry | `✓ sha256 · retired 2026-11-05` | `✓ sha256 · restored 2026-11-20` |
| Table 5 footnote | mellum21-fork listed among the rows retired since the snapshot | it is named as retired and then restored, with its snapshot cells left as the 2026-10-18 run |
| header roster | 51 files, 898.1 GiB, 31 files with a row, 32 rows | 54 files, 948.2 GiB, 32 files with a row, 32 rows |
| §0.3 and §18.3 servable count | 32 | 33 |
| §9 alias denominator | 52 of 96 | 52 of 98 |
| Figure 15 / 16 / 17 / 21 captions | 58 models / 56 models / ten cap pairs / "of 44" | 58 / 56 / eleven / "of 45", read off the regenerated artwork |

**One claim was false before this edition touched it.** §19.2 said "the best knowledge-per-second point on this
machine is mellum21, still 5.8pp under the ceiling". Computed as MMLU ÷ decode the leader is the retired 31B
(0.8667 ÷ 17.0 = 0.0510 per t/s), and among files decoding above 50 t/s it is the live driver (0.8500 ÷ 56.9 =
0.0149); mellum21's 0.8083 ÷ 111.9 = 0.0072 never led that ratio at either cap. The sentence now states the two
comparisons that hold — the two fastest files read 0.7750 and 0.6917, 9.2 and 17.5 pp under the ceiling, and no
file above 50 t/s beats the driver's 0.8500.

**Two figure captions disagreed with their own artwork**, the failure mode the v1.29 entry already recorded:
regenerating the figures moved the `n =` footers and the prose above them did not move with it. Figure 17 now
says eleven cap pairs (the artwork drew eleven) and Figure 21 says "of 45" where the denominator had moved.
**And one figure defect was caught by the captions moving under it:** `charts.py`'s alias table had no entry for
the re-measure's `mellum21-12b`, so the same weight file plotted as two models — which inflated Figures 15 and
16 by one point each (58 → 59, 56 → 57) and would have shipped a figure in which mellum appeared twice, once at
each of its two runs. The alias is now folded into `mellum21-fork` in `canonical()`, the figures plot one point
per file again, and the captions read 58 and 56 after the alias fold; the report's §21 summary of this edition
records the pre-fix mismatch (15 read 58 and plotted 59; 16 read 56 and plotted 57).

**What was deliberately left alone.** Table 5's 2026-10-31 snapshot keeps every cell it published, including
mellum21-fork's 0.9146/0.8083 — a snapshot that silently updates is not a snapshot — and the footnote is what
carries the restore. §18.3's run count and hour total are unchanged: this edition adds one completed run and the
line was not re-derived from a new basis. The 16 GiB page stays at v1.37, because nothing in its class matrix
moved: no matrix row was added, the 21 rows still resolve to 18 weight files on disk including three that carry
two rows each, and `charts16.py` regenerates its eight figures with no diff against the published set. An Inkling2-mini triage arm was still measuring while this edition was built, so it is
excluded from the matrix until its HumanEval axis closes.

### Version 1.30 (2026-11-20)

**Hy4-flash leaves the disk the same day it was measured: the row stays, the 79 GiB does not.**

The IQ2 arm added in v1.29 answered its question — no slot — so its weights were deleted rather than kept as
a 79 GiB exhibit. Both shards and the vision projector were hashed against `AtomicChat/Hy4-flash-GGUF`'s
published LFS oids and all three matched, so the deletion is reversible to the byte from the retirement
ledger. Table 4 keeps the row and marks the disk cell retired; every score, caption and figure on the page is
byte-identical to v1.29, because nothing was re-measured.

| what changed | before | now |
|---|---|---|
| Table 4, Hy4-flash row, `disk` cell | `✓ PR-tree` | `✗ 11-20` |
| §11.4 riddle table, same row | `✓ PR-tree` | `✗ 11-20` |
| header roster | 53 `.gguf` files, 977.0 GiB, 32 files / 33 rows carrying a measurement | 51 files, 898.1 GiB, 31 files / 32 rows — the two shards (78.88 GiB) and the projector (0.91 GiB) are the removal |
| §0.3 and §18.3 servable count | 33 | 32 |
| §9.1 per-model block | verdict only | verdict plus the deletion, its hashes and where the restore recipe lives |
| §21 change log | nine entries in brief | ten |

**What was deliberately left alone.** The 16 GiB page stays at v1.26 (Hy4 was never class-legal at a 15 GiB
envelope), Table 5's servable snapshot stays dated 2026-10-31, and no figure was regenerated — `charts.py`
plots the archive, and the archive did not change, so the `n =` in every scatter footer still reads what
v1.29 published. The launcher `run-hy4-flash.sh` and the `hy4flash-pr` build tree stay in place: PR #32517 is
still open, and the tree is what would serve a re-download.

**Freed:** 79.79 GiB (78.88 of weights, 0.91 of projector). Disk went from 445 GiB free to 524 GiB.

### Version 1.29 (2026-11-20)

**A 218.9B MoE measured on an unmerged build tree: the row is real, the slot is not — and four figure captions
had drifted from their artwork.**

`tencent/Hy4-flash` (218,938,353,741 params, 42 blocks, 512 experts top-16 plus one shared, MLA attention, 1M
training context) declares `general.architecture = hy_v4_flash`. Neither the serving fork nor the Bolt tree
registers that string — both know only `hy_v4`, the earlier base model — so every GGUF of it dies at load with
`unknown model architecture`. The measurement therefore came from **upstream PR #32517** (open, mergeable, head
`Little0o0:hy4-flash` f8d4cc4), built into its own tree so the unit-serving fork was untouched. Vision is dead in
that tree (the projector fails `load_hparams: unknown projector type` and the server exits), so the arm is
text-only, which is the row's build cell.

| what changed | before | now |
|---|---|---|
| Table 4 | — | new row: `Hy4-flash (IQ2_S/IQ2_XXS)`, 218.9B, IQ2_S, 0.9207 (164@512), 0.6167 (120@512), 14/14, 276 / 18.9 t/s, 2026-11-19, `hy4flash-pr b1-f8d4cc4`, `✓ PR-tree` |
| header roster | 49 files, 896.9 GiB, 31 files / 32 rows, checked 2026-11-17 | 53 files, 977.0 GiB, 32 files / 33 rows, checked 2026-11-20 — the two DFlash draft files (1.24 GiB) and this arm's two shards (78.88 GiB) are the additions |
| header measurement window | 2026-10-07 → 2026-11-17 | 2026-10-07 → 2026-11-19 |
| §9 alias denominators | 49 of 87 | 52 of 96, restated from the archive: 96 distinct aliases carry at least one measurement, 52 a Table 4 row |
| §0.3 and §18.3 servable count | 30 | 33 — Table 4's `✓` column already read 32 before this edition, so the prose had drifted by two |
| §18.3 cost line | 207 runs, 76.9 h, window to 2026-11-12 | 226 runs, 95.1 h over the 200 rows that record a wall time, window to 2026-11-19 |
| Figure 15 / 16 captions | "40 measured rows" / "38 measured rows" | 58 / 56 measured models — the figures' own footers read 57 and 55 at the last publish, so the captions had been wrong since the 2026-11-17 refresh |
| Figure 17 caption | nine models measured twice | ten cap pairs at n ≥ 100 |
| Figure 21 caption | "of 20" | "of 44" models with all six axes measured |

**The numbers.** Caps are 512 on all three capability axes, which is what a 2.6 bpw file leaves at 78.88 GiB of
weights and 32k context: **0.9207 code (151/164)**, **0.6167 knowledge (74/120)**, **0.7667 / 0.8444 IFEval (30)**,
14/14 riddles, 3/3 preflight, both needles, 276 t/s prefill and 18.9 t/s decode. It is sixteenth on code with a tie
at 0.9207, level with the 30B Q3 build on knowledge, 0.23 under the driver — and the second-slowest decoder in
Table 4, at 3.5x Ornith-35B's decode cost on the same suite (5,984 s of wall against 683 s).

**Why it keeps no slot.** Not the architecture: the trim. The only less-damaged builds of this file are Q3_K at
144.7 GiB and Q4_K_M at 156.8 GiB, neither of which this box can hold, so "test it at a better quantisation" is not
an available experiment at any effort. That is why the row is published and the file is not promoted to a unit.

**Deliberately not re-derived.** Table 5's servable snapshot is dated 2026-10-31 and is left as a snapshot; §10.2's
family spreads gain nothing, because Hy4 is the only member of its family in the archive; Figure 23's power trace
was not re-picked. The 16 GiB page (~/docs/16gb-vram.md, v1.26) is unchanged: a 79 GiB file is not class-legal at
a 15 GiB envelope, so no table or figure on that page moves.

---

### Version 1.28 (2026-11-18)

**The row now describes what the box serves, and the archive's "grafted heads never pay" rule gets its one
exception.**

`Ornith-1.5-35B` (:8086) was re-measured on 2026-11-18 with its own in-weights MTP head engaged
(`--spec-type draft-mtp --spec-draft-n-max 1`), which is how the unit has served since that date. Table 4 and
Table 5 carry the new cells; the previous ones were the spec-off baseline of 2026-11-01.

| what changed | before | now |
|---|---|---|
| `Ornith-1.5-35B` HumanEval | 0.8354 (137/164@4096) | 0.9024 (148/164@4096) — +14/-3 flips, sign test p=0.006, no cap-pinned row in either arm |
| `Ornith-1.5-35B` MMLU-Pro | 0.4417 (53/120@4096) | 0.4250 (51/120@4096) — +13/-15 flips, p=0.85, noise |
| `Ornith-1.5-35B` riddles | 13/14 | 14/14 |
| `Ornith-1.5-35B` prefill / decode | 1633 / 74.1 t/s | 1507 / 80.5 t/s — spec-on trades prefill for decode |
| `Ornith-1.5-35B` build and date | fork b3-1a33095, 2026-11-01 | fork b11581-19b458b, 2026-11-18 |

**"Every grafted draft head loses" was false and is withdrawn.** §9.1 had said the baked MTP head's +28.7%
was "the exact opposite of every grafted draft head tried here". An external DFlash2 drafter (0.53 GiB) on
`ornith-122b` at n-max 1 measured **+25% decode** (23.34 → 29.21 t/s) with output-neutral quality: HumanEval
0.9512 → 0.9634 (156 → 158, and both losses are cap-pinned rows), MMLU-Pro 0.7917 → 0.8167 (95 → 98), riddles
12/14 → 14/14, sign test p=0.33 over 17 flips. The `ornith-122b` row keeps its 2026-10-20 spec-off figures —
the drafter is an on-demand configuration, not how that unit always runs — and the arm's numbers are quoted in
the §9.1 text instead. Two further DFlash2 heads grafted onto the 35B (one fetched specifically for this test,
747 MiB) lost 9.6% and 13.8% at 87.6% and 73.8% acceptance, which is where the withdrawn sentence came from.

**Downstream edits, because a row change falsifies sentences that never mention it:** §8's noise example now
cites the 122B arm's 156 → 158 and the 35B's 137 → 148, in place of the 35B's old 2-item move; §9.1's
35B-trough paragraph now says three of the four land in 0.82-0.87 code and the fourth left the band; the Axion
comparison quotes 80.5 t/s / 0.4250; Table 6's ornith/qwen3.5 row moves to 0.4250-0.7917 (Δ.367) for knowledge,
11-14/14 riddles and 23-80 t/s decode; §16.4's ablation bill is restated as 33.5 points against 0.9024, with an
explicit caveat that the two sides are now measured under different serving configs.

### Version 1.27 (2026-11-17)

**Two rows, and the first controlled uncensoring test this box can run.**

`lfm25-24b-a2b-htc` and its thinking arm join Table 4. Same base checkpoint as `lfm25-24b-a2b`, same QAD-Q4_0
recipe, the same 12.65 GiB size but different bytes, one build: only the refusal prior was ablated, so for the first time the
difference between the two rows is abliteration and nothing else.

| what changed | before | now |
|---|---|---|
| measured rows | 30 on disk (header) | 32 rows over 31 files, recounted 2026-11-17 |
| roster size | 807.6 GiB (checked 2026-11-12) | 896.9 GiB, 49 `.gguf` files, mmproj excluded |
| §9.1 per-model analysis | one LFM2.5 entry | the abliterated twin has its own paragraph |
| the three axes | — | 0.6890 / 0.2667 / 12-14 with the think block closed; 0.8902 / 0.6167 / 14-14 with it open |

**The result is not the folklore.** Against the stock arms at matched caps the twin loses 9 items of MMLU-Pro on
120 and gains one IFEval prompt on 50 — knowledge cost, compliance neutral — while the abliteration is supposed
to cost both and buy neither. What it actually buys is measured by the benign refusal probe rather than by these
three axes: on 200 prompts the stock file refuses 50 outright and hedges 13, the twin refuses none, 25.0% → 0.0%
with 63 per-item verdict changes. The cost sits in the analysis channel, not in what the weights know.

The 16 GiB page carries the same pair as its v1.24, where it also takes the IFEval lead from the stock arms.

### Version 1.26 (2026-11-12)

**Read-through of the whole document: no measurement changed, nine statements about them did.**

A full pass over the published text against its own Table 4, the archive and the other page on this site. Every
item below was a contradiction with something already in the document, not a new measurement.

| what was wrong | what it said | what is true |
|---|---|---|
| models tested | 48 (§0.0) | 49 rows in Table 4 |
| measured rows on disk | 29 (header) | 30 (§0.3 and the table agree) |
| Figure 15 / 16 captions | "30 models" | 40 and 38 rows carry both axes |
| Figure 17 caption | six models at two caps | nine |
| retired files plotted (§19) | ten | nineteen |
| switcher / units (appendix) | 24 | 30 |
| MMLU-Pro | "four-option" | ten-option |
| IFEval | "30 prompts" | 50 since 2026-11-09 |

**The superlatives were the substantive error.** "It is the best HumanEval and the best MMLU-Pro on disk" (§9.1)
and "first on knowledge among everything on disk" (§0.0, §7.2, §11) were asserted in four places and were wrong in
two ways at once: `lfm25-24b-a2b (thinking)` is on disk and scores 0.9695 on code, and `qwen38fn-abl`'s 0.8750
knowledge is a live row — measured on 40 items rather than 120, which the table records and the prose ignored. All
four now read "the best knowledge score among the full 120-item rows still on disk", and the 40-item row is named
wherever the claim is made. The same pass replaced two recommendations in §0.0 that pointed at deleted files: "a
12B model at 111 tokens/second" was `mellum21-fork` (retired 2026-11-05) and "a million-token document:
Kimi-Linear" was `Kimi-Linear-48B-A3B-abl` (retired the same day). Long context is now stated as what it is —
64k, held by three live rows — rather than as a capability nothing on disk has.

**Cross-references.** §0.2 sent a reader to §6.2 for the MMLU-Pro protocol; §6.2 is the availability guard and the
protocol is §7.2. The pointer is fixed. Every other §N reference resolves correctly, which is worth recording
because the document has over a hundred of them.

**Tables.** The lettered Table 4b is now Table 5 and everything after it shifts by one, so the table of contents
line "Tables 1-13" is true instead of counting a lettered table as a thirteenth. The snapshot table keeps its
purpose — it is Table 4 restricted to what was servable on 2026-10-31, with an endpoint column a ranking cannot
carry — and its closing note no longer claims a 37-file inventory that lives in §20.3, which is a file map.

**Figures.** None of the 24 figures was referenced from the prose: each existed only as a caption. All 24 now have
a lead-in sentence naming them. Figures 1-14 also carried their captions above the artwork while 15-24 carried
theirs below; every caption now sits under its figure. §19 states the chart encoding once — bubble area is
parameter count, hollow markers are floor estimates — instead of leaving it under §19.1 for ten figures to share.

**Coverage.** §4.1's build register gains the row it was missing: fork HEAD `19b458b5a`, server string
`b11581-1a33095`, the build that produced the clover row, which §9's preamble had promised was tabulated there.
§9.1 gains a block covering the eleven 16 GiB-roster rows, which had no per-model analysis at all, and its clover
paragraph now covers the IQ2_M fork row rather than only the retired Q4_K_M experiment.

**Appendix.** Three port-map defects: 8094 named twice under two different names, 8182 and 8185 each listing a
live and a retired model with no marker, and the 8090 line that the privacy pass had turned into "the hardware
monitor (hardware monitor, private network only)". §20.1's example commands all targeted :8099, which the same
appendix calls script-only with its unit disabled; they now use :8082 and say so. The malformed `~/.hermes/.env &&
set -a && . ~/.hermes/.env` line is fixed.

**Also:** riddles were described as "five classic riddles and arithmetic traps" beside a row that says 14 probes —
five riddles and nine arithmetic traps; §0.0's "2 bits lose the facts" claim now names the 3.05 bpw counterexample
that keeps 0.8417; and §21 now says where the full history lives.

---

### Version 1.25 (2026-11-12)

**Clover-35B-A3B-Preview measured in AR mode: the last gap in the 16 GiB roster closes, and it takes that
roster's knowledge lead.**

| model | HE | MMLU-Pro | IFEval prompt/inst | decode | prefill | size | verdict |
|---|---|---|---|---|---|---|---|
| Clover-35B-A3B-Preview IQ2_M | **0.9451 (155/164 @8192)** | **0.8417 (101/120 @8192)** | 0.8400 / 0.8289 (50@4096) | 67.5 t/s | 1849 t/s | 12.32 GiB | kept |

A block-diffusion MoE — 40 blocks, 256 experts, 10 full-attention and 30 linear-attention layers, 34.7B
parameters — served by the fork at tree HEAD `19b458b5a` ("models: add Clover (`clover_moe`) support, ported
from upstream #31306"), whose version string reads `b11581-1a3309516`: build 11581 on the `1a3309516` base,
which is why the build column in Table 4 names both. Flash attention is on and the KV cache is q8_0 on the ten
full-attention layers, so the row is comparable with the rest of the matrix at the level that matters — it is
not a second flag set measured on a second build.

**Measured AR-only, and that is the caveat the row carries everywhere it appears.** llama.cpp runs this
architecture autoregressively: there is no parallel block decode, so this is the causal-decode arm of weights
trained for something else. It says what these weights do in this harness. It does not say what the model does
when decoded the way it was trained.

**What the axes say.** 0.9451 code (155/164) is second on the 16 GiB roster behind `lfm25-24b-a2b (thinking)`
at 0.970, and inside the same ±3.8-point interval as the rows at 0.933 and 0.939 — a top cluster, not a win.
0.8417 knowledge (101/120) is a different matter: it leads that roster by 10 items over
`axion-1.0-35b-iq3` (0.758), and across this whole matrix it is the best 120-item knowledge score of any live
row except the driver (`gemma4-26b-uncen`, 0.8500). At 12.32 GiB that inverts the page's quantisation
argument again: a 3.05 bpw diffusion export keeps knowledge that 4.5 bpw dense rows do not.

**The cap is worth 28 points on this model, measured twice.** IFEval read 0.560 prompt-strict / 0.5526
instruction-strict at the task's own 1280-token pin and 0.8400 / 0.8289 at 4096 — the same class of artefact
`groot-19b-a3b` (0.220 → 0.740) and `axion-1.0-35b-iq3` (0.300 → 0.780) produced, and the reason those arms
carry 4096-8192 caps in Table 4.

**Against the Q4_K_M row this replaces, and what is not claimed.** The archive already had a Clover row:
0.8598 code / 0.4000 knowledge, Q4_K_M at cap 4096, measured 2026-11-03 on the upstream build that trades
flash attention for the architecture, so its KV cache was f16. The two rows differ in quantisation, build,
KV cache and cap at once, so this edition does not attribute the 44-point knowledge difference to any one of
them. What it will say is that cap alone moves this model by 28 points on IFEval, which is enough to make the
old 0.4000 unquotable as a property of the weights.

**Roster and counts.** 49 measured rows, 30 servable, 207 runs, 76.9 h, 87 aliases. The 16 GiB page gains the
fourteenth row, its §3 knowledge and overall verdicts move, and its §13 gap bullet for this model is replaced
by the AR-only caveat above.

---

### Version 1.24 (2026-11-12)

**The 16 GiB-card roster joins the matrix — eleven rows, same box and build, different cap.**

Between 2026-11-09 and 2026-11-12 the box was re-used to answer a second question: what fits and what scores
on a **16 GiB graphics card**, with the fit arithmetic done against a 16 GiB budget instead of this host's
100 GiB pool. That work produced the [16 GiB page](16gb.html); this edition puts its models into Table 4 so the
main matrix is one record rather than two. Same box, same fork build (`b3-1a33095`), same harness and the same
per-item records — but a different generation cap, because on a card the cap is what the KV budget leaves you.

| model | HE | MMLU-Pro | riddles | decode | prefill | size | verdict |
|---|---|---|---|---|---|---|---|
| lfm25-24b-a2b (thinking) | **0.9695 (159/164 @8192)** | 0.6917 (83/120 @4096) | 14/14 | 111.2 t/s | 3360 t/s | 12.65 GiB | kept |
| Groot-19B-A3B | 0.9390 (154/164 @4096) | 0.7167 (86/120 @4096) | 13/14 | 64.8 t/s | 2176 t/s | 11.63 GiB | kept |
| Axion-1.0-35B IQ3_XXS | 0.9329 (153/164 @8192) | 0.7583 (91/120 @4096) | 14/14 | 93.8 t/s | 1543 t/s | 12.69 GiB | kept |
| gemma-4-12B-QAT | 0.8963 (147/164 @512) | 0.5750 (69/120 @512) | 14/14 | 27.8 t/s | 911 t/s | 6.26 GiB | kept |
| gemma-4-E4B-QAT | 0.8659 (142/164 @512) | 0.4667 (56/120 @512) | 14/14 | 57.8 t/s | 2243 t/s | 3.93 GiB | kept |
| qwen3-14b | 0.8537 (140/164 @512) | 0.6083 (73/120 @512) | 14/14 | 23.5 t/s | 743 t/s | 8.38 GiB | kept |
| qwen3-30b-a3b | 0.8537 (140/164 @512) | 0.6167 (74/120 @512) | 14/14 | 79.7 t/s | 1910 t/s | 13.70 GiB | kept |
| mistral-small-3.1-24b | 0.8232 (135/164 @512) | 0.6083 (73/120 @512) | 12/14 | 14.9 t/s | 460 t/s | 13.35 GiB | kept |
| qwen3-8b | 0.7866 (129/164 @512) | 0.5833 (70/120 @512) | 13/14 | 39.0 t/s | 1300 t/s | 4.68 GiB | kept |
| gpt-oss-20b-mxfp4 | 0.5854 (96/164 @512) | 0.5583 (67/120 @512) | 14/14 | 74.4 t/s | 2169 t/s | 11.28 GiB | kept |
| gemma-4-26B-A4B-QAT + MTP drafter | — | — | 14/14 | 54.9 t/s | 1886 t/s | 15.06 GiB at 8k | perf arm |

**The cap is the finding, not a footnote.** Seven of the eleven are non-thinking arms and were measured at a
**512-token generation cap** on both capability axes — the budget a 16 GiB card leaves after weights and KV —
so their cells describe what the card delivers, not the model's ceiling. The three that deliberate were re-run
at 4096-8192 for that reason: `lfm25-24b-a2b` reads **MMLU 0.1917 at 512 and 0.6917 at 4096** on the same
weights, which is a 50-point swing produced entirely by the cap, and it is the clearest single illustration on
this box of why cap discipline outranks model choice in a benchmark comparison. `gemma-4-26B-A4B-QAT` and base
`lfm25-24b-a2b` already had rows here at 2048 and 4096, so those files appear once, at their better run; their
512-cap numbers stay on the 16 GiB page as the cap evidence.

**What moved as a result.** `lfm25-24b-a2b (thinking)` takes the top HumanEval cell in Table 4 at **0.9695
(159/164)**, ahead of `gemma4-31b` at 0.9634 (retired 2026-10-30) — so the best-coding row on the board is now a
12.65 GiB file that is also the second-fastest decoder measured here. §11.3 gains it at 111.2 t/s
(second only to `mellum21-fork` at 111.9) and §11.4 grows from 8 rows with all fourteen riddles to 16. The
counts are recounted from the archive rather than inherited: **206 runs, 75.2 h, 87 aliases, 48 matrix rows,
29 rows still servable on disk** — §0.3, §9's preamble and §18.3 now say those numbers, and the roster header
cites files on disk (49 `.gguf`, 807.6 GiB, checked 2026-11-12) instead of a family count that three different
readings of the directory could give three different answers for.

**Not in this edition:** Clover-35B-A3B-Preview IQ2_M, the twelfth row of that roster, was mid-measurement when
this was published — HumanEval 0.9451 (155/164 @8192) was in, MMLU-Pro and IFEval were still running. It gets its
own paragraph and its own row when the axes land, and it will be measured under the same AR-only caveat as the
Q4_K_M row it replaces.

---

### Version 1.23 (2026-11-09)

**One arrival at the far end of the quantisation curve — and a publication gap in the edition before it.**

| model | HE | MMLU-Pro | IFEval prompt/inst | decode | prefill | size | verdict |
|---|---|---|---|---|---|---|---|
| Lite-Beam M2.7 229B-A10B IQ2_XXS | **0.8000 (48/60 @4096)** | **0.6750 (27/40 @4096)** | 0.2000 / 0.1556 | 34.1 t/s | 261 t/s | 61.36 GiB, two shards | kept |

MiniMax-M2.7 shape, **228.69B total with ~A10B active**, exported as a mixed **IQ2_XXS at 2.0625 bpw** across
two shards totalling 61.36 GiB, 204,800-token training context served at 16,384. It is the largest model by
parameter count this box has measured — Groot-65B's 79.07 GiB remains the largest *file* — and it does not
fit all-resident beside the driver: it runs `--load-mode mmap
--lazy-mode auto` on port 8182 (`run-litebeam-m27.sh`, no systemd unit), KV cache q8_0, inside the same
100 GiB GTT pool the driver and the boot unit share.

**The speed is what two bits buy.** 261 t/s prefill and **34.1 t/s decode**, TTFT 7.0 s on a 1,826-token
prompt. Capability was taken at a 4096 cap on both axes: **0.8000 code (48/60) and 0.6750 knowledge (27/40)**,
riddles 10/14, preflight 3/3, and both needles — 2k and 8k — retrieved first time, no retry. IFEval is the
weak axis and it is not close: **0.2000 prompt-strict / 0.1556 instruction-strict** over 30 items, the lowest
instruction-following score of any row that passes preflight. That is a property of the export, not the
harness: the same prompts at 4096 on the Q4 files of the same family score 0.7-0.9.

**It wins nothing except parameter count, and the table should say so.** The 176.9B `qwen38fn-abl` at IQ3_S
takes both axes (0.8476 code, 0.8750 knowledge) at 52.9 t/s in 78.78 GiB: 52B fewer parameters, 17 GiB more
disk, and better on code, knowledge and speed. Lite-Beam is kept for what it uniquely is — a 228B model
inside 62 GiB, with a 200k training context and both needles — not because it beats the resident abl.
Wall clock for the whole suite was 6,985 s (1.94 h), HumanEval 3,196 s of it and MMLU-Pro 2,047 s.

**The process failure this edition exists to correct.** The run was measured and catalogued on 2026-11-08
(last axis written 02:51) and the publish pipeline ran at 04:15 the same morning. Because the report body is
hand-written and the pipeline only regenerates what the documents already say, that commit (`ef2b137`)
published the catalogue row and three charts redrawn from it — `f15-quality-speed`, `f16-knowledge-speed`,
`f21-profiles` — with **no prose, no leaderboard row and no change-log entry** behind it. The site showed a
point on two figures that no sentence introduced. The row is written here, the leaderboards follow from the
matrix, and the counts in §9, §18.3 and §20 that had drifted by one run were recounted from the catalogue:
**37 matrix rows, 155 runs, 60.6 hours, 75 aliases, 16 servable model families**. The rule this points at is
the one already in §4.1: the pipeline cannot publish prose it was not given, so a measured row is not a
published row until the sentence exists.

**Two rendering defects fixed in passing.** In Table 4b the closing note sat between the sixth and seventh
rows, so the last three rows (`qwen38fn-abl`, `Ornith-1.5-35B`, `ornith35b`) had been rendering as literal
pipe text outside the table since v1.20 — visible on every page view, unnoticed in every diff. The note now
follows the table.

**The second was the renderer itself.** `md2html.py` emitted one `<li>` per source line and closed the list
at the first wrapped line, so every bullet longer than one line was published as a one-line list item
followed by a loose paragraph: §4.1's five bullets, §21's version list and half the retirement notes came out
that way, with stray `**` in the HTML wherever bold crossed a wrap (393 `<strong>` spans before the fix, 403
after). The renderer now absorbs indented continuation lines into the item they continue, and it is published
in `tools/` so the pages can be rebuilt from the markdown this repository holds.

**This edition was published in three commits.** `285c0a7` carried the new row, the recounted totals and the
Table 4b repair; the second added §4.3 and the renderer fix above; the third rewrote §13. Between the first
and the second the page was live for about an hour with the row but without the rebuild register — the same
class of half-published state this edition opens by correcting, caught the same day and in the same way: by
reading the rebuilt page rather than the diff.

**§13 rewritten, and one figure in it corrected.** The comparison against Nvidia and Apple is now organised
around the question that decides the purchase — *what caps the GPU's working set* — rather than around a
feature matrix: VRAM (hardware, 24-32 GB), Apple's wired limit (a driver default at ~75% of RAM, 96 GB of
128, raisable with `sysctl iogpu.wired_limit_mb`), and GTT here (a kernel parameter, 100 GiB, with an 8 GiB
carve-out unused). It adds the disk-to-GPU path for each (a PCIe copy on Nvidia, none on either UMA machine),
the bandwidth arithmetic per token, the software gap on its own terms (CUDA as a platform; Metal/MLX as a
narrower one; Vulkan/llama.cpp and partial ROCm here), and a failure-modes subsection, because the three
machines fail on different inputs.

The correction: v1.22's §13.2 read *"this box reads 13.4 GiB per token for its driver at 59.5 t/s"*. 13.4 GiB
is the file size. Read per token — 4B active at 4.5 bpw, so ~2.25 GB, rising to 2.5-3 GiB with attention and
KV reads — the implied effective bandwidth is 134-190 GB/s, inside the 120-280 GB/s band §2.2 reports, not
the 797 GB/s the old sentence implied. The decode comparison it supported (3-4× a 4090 on models that fit)
survives, because it rests on the bandwidth ratio, not on that figure.

Every number about the other two platforms is a vendor specification with the source linked, and none of them
was benchmarked for this report — stated in the section rather than left for a reader to discover.

**Build identity.** Every number here is fork `b3-1a33095`, kernel `7.3.1-1-cachyos`, Mesa 26.2.5 /
vulkan-radeon 26.2.5, ggml-vulkan ABI 0.25.3. The four trees rebuilt on the evening of 2026-11-08 —
`upstream-llama`, `flint` and `sensenova` at upstream `7d7f028` (0.9.0-dev, ABI 0.29.0), `prism` at
`6447906bf` (0.7.0-dev, ABI 0.27.0) — serve nothing in this report and appear in no row. They are now
tabulated in §4.3, because a reader building one of them gets a binary four ggml ABI minor versions away from
the one the numbers came from; the build register remains a single-fork register until a benchmark is run,
with paired reps, on one of them.

---

### Version 1.22 (2026-11-06)

**One arrival, and it is the fastest file on the box — with a +16.7 pp cap correction behind its score.**

| model | HE | MMLU-Pro | IFEval prompt/inst | decode | prefill | size | verdict |
|---|---|---|---|---|---|---|---|
| Laguna-XS-2.1 Q4_K_M | **0.8667 (52/60 @4096)** | **0.7000 (28/40 @8192)** | 0.7667 / 0.8444 | **87.7 t/s** | **1321 t/s** | 18.88 GiB | kept |

poolside's Laguna XS 2.1 is a 33B-total / 3B-active MoE under arch `laguna` — 256 experts with 1 shared,
top-8, 40 layers (10 global attention, 30 sliding-window at 512 tokens), 262k context, OpenMDW-1.1 (permissive,
commercial use allowed), interleaved thinking with a per-request toggle. The served fork already registers the
arch, so it needed no rebuild: 18.88 GiB at Q4_K_M loads in about ten seconds and holds **GTT 48.7 GiB while
the driver and the boot model keep serving** — nothing has to be evicted to run it.

**It is the fastest thing measured here.** 87.7 t/s decode and 1321 t/s prefill beat every full-suite row in
the archive end to end, including Axion-1.0-35B's 76.2 t/s for a slightly smaller file.

**The scores needed the right budget, and this is the third time that has been true.** At cap 2048 the suite read
0.7000 code and 0.6000 knowledge — with **35 of 308 generations pinned at the cap**. Code then went to **0.8667
(52/60) at 4096** (ten items gained; six of the eight remaining misses were still cap-pinned, two actually wrong)
and knowledge went **0.6000 → 0.6750 (4096) → 0.7000 (8192)**: +3 items then +1, with the 8192 misses splitting
six pinned and six wrong, so the curve has flattened and ~0.70 is where this model's knowledge genuinely sits.
Caps travel with every figure here; the arms are standalone axis runs rather than t20 and are named in full —
`~/bench/runs/humaneval-20261106-192625.jsonl`, `mmlupro-20261106-194159.jsonl`, `mmlupro-20261106-200654.jsonl`. At 4096 its code sits between Axion's and Swift's, its knowledge
below Axion's, and its IFEval (0.77 prompt-strict / 0.84 instruction-strict) is the best of any non-driver row
except Swift's. Riddles 10/14.

**BF16 of the same weights is a trap on this platform.** Neither serving tree compiles coopmat2 shaders, and the
Vulkan backend gates fast BF16 matmul on `coopmat_bf16_support` / `coopmat2_bf16_support`, so the identical file
in BF16 runs **11.6 t/s** — 7.5× slower than the K-quant. It was measured, then deleted along with a third-party
DFlash draft head that refuses to load (`done_getting_tensors: wrong number of tensors; expected 64, got 58`).
Both deletions carry their sha256s and restore recipes in the ledger; the Q4 file's hash is
`1ac70791…9287f6cb`.

**One operational note worth carrying forward.** `llama-model-guard.timer` restarted the channel driver two
minutes into the first Laguna window, because a transient `bench-*` unit is not a `llama-*` unit and the guard's
"another unit is active, defer" rule never applied. The fix is a hold file:
`touch ~/llama-local/.guard-hold` before stopping the driver for a benchmark, remove it after.

---

### Version 1.21 (2026-11-05)

**Roster pass: five files retired, 177.7 GiB freed, nothing lost that was not already on the record.**

| retired | size | measured (kept in Table 4) | why |
|---|---:|---|---|
| Mellum2.1-12B-A2.5B-Thinking Q4_K_M | 7.52 GiB | HE 0.9146 (164@8192) · MMLU 0.8083 · tg 111.9 | orphan — no script, unit or switch case survived |
| LFM2.5 DSpark draft head (F16) | 0.62 GiB | never scored | its only consumer was a one-off A/B script |
| Groot-65B-A6B Q4_K_M + MTP + projector | 79.07 GiB | HE 0.9000 (54/60) · MMLU 0.7500 (30/40) · tg 27.6 (35.7 +MTP) | second unhooked ~79 GiB reasoner beside the protected `qwen38fn-abl` |
| Nemotron-3.5-Super-VL-120B-A12B UD-Q3_K_XL + projector | 62.86 GiB | HE 0.9512 (164@4096) · MMLU 0.7667 (120@4096) · tg 27.1 | third 120B-class file; +2.4 pp of code at 1.8× the time per token |
| Kimi-Linear-48B-A3B-abliterated i1-Q4_K_M | 27.66 GiB | HE 0.7866 (164@8192) · MMLU 0.5833 · tg 74.8 | no unit; loses both capability axes to kept files |

Every file was re-hashed before deletion and **all 11 matched their repos' published LFS oids** (169.60 GiB
of Tier B read back off disk, plus the Tier-A pair), so each one is restorable to the byte. Neither pass
deleted anything on a hunch: the two Tier-A files were orphans (no run script, unit, switch case or Hermes
provider), and the three Tier-B files each duplicated a role already held by a protected or favoured model.

What replaced the space is a cleaner roster rather than a smaller one: 15 model families at **629.11 GiB**,
of which 204 GiB is protected (the two Qwen3-Next files, the Flash-Next abl and the gemma QAT), 270 GiB is
favoured (the Ornith set, the Distill, both gpt-oss builds), 16.75 GiB answers the channel on :8100, and the
rest is one deliberate spare (Swift-1.5-Flash-Next-Heretic, 78.78 GiB) plus Axion-1.0-35B (19.71 GiB),
MiniCPM-V-4.7 (27.60 GiB) and LFM2.5-24B (12.65 GiB).

Registry work done with the deletions, because a weight file with a live reference is a trap: the
`llama-nemotron-super-120b` unit was removed and stripped from all 13 survivor `Conflicts=` lists (with a
`daemon-reload`), the `nemotron-super-120b` and `kimi` switch cases were dropped and all three usage strings
rebuilt (22 cases remain, syntax checked), and four run scripts were archived under `retired-scripts/`.
Older stale peers still named in those same `Conflicts=` lines — `llama-mellum`, `llama-kimi`,
`llama-b4-27b` and the rest — are inert and left for a dedicated registry audit.

Two things this page keeps on purpose. **Table 4 retains all five rows**, with `✗` and the retirement date,
because the recommendations elsewhere in the report are argued from them. And the servable snapshot from
2026-10-31 keeps its dead endpoints with a note under it: a snapshot that silently shrinks stops being
evidence. The restore recipes — repo, file, exact byte count, sha256 — are in the retirement ledger, along
with the run ids behind every score above.

One acknowledged loss: the Nemotron Super was the only vision-capable 120B on the box. Its projector went
with it, and re-fetching it is a 64 GB, 40-minute job with a script already written.

---

### Version 1.20 (2026-11-05)

**Two arrivals kept, one correction to an old row, and a harness finding that changes how every IFEval number
on this page should be read.**

| model | HE @2048 | MMLU @2048 | IFEval prompt/inst | decode | size | verdict |
|---|---|---|---|---|---|---|
| Axion-1.0-35B Q4_K_M | 0.8500 (51/60) | 0.7750 (31/40) | 0.2667 / 0.2000 at the 1280 pin, **0.7333 / 0.6444 at 4096** | 76.2 t/s | 19.71 GiB | kept — best capacity per gigabyte |
| Swift-1.5-Flash-Next-Heretic IQ3_S | 0.9167 (55/60) | 0.8000 (32/40) | 0.8667 / 0.8222 | 25.6 bare, **54.63 with the MTP head** | 78.78 GiB | kept on disk, not hooked |

**Axion-1.0-35B** is a `qwen35moe` MoE at 34.66B total, roughly A3B active, from Axion1-0 under Apache-2.0,
with the release paper (arXiv 2611.03233) pitching open agent foundation models. At Q4_K_M it occupies
19.71 GiB and produces 1422 t/s prefill and **76.2 t/s decode** — the fastest full-suite result in the archive
after the two small instruction models, and no other 20 GiB file pairs 0.8500 code with 0.7750 knowledge at
that rate (qwen38-35b: 74.8 t/s, 0.6417 knowledge; Ornith-1.5-35B: 74.1 t/s, 0.4417). Riddles 10/14 with all
four misses pinned at the cap.

**Swift-1.5-Flash-Next-Heretic** is a Heretic V2 abliteration of Qwen3.8-Flash-Next at IQ3_S: 176.9B params,
78.78 GiB over eight shards, shipped as an AR-mode GGUF with no projector. Its first measurement read 25.6 t/s
against the resident `qwen38fn-abl`'s 52.9 for the same shape, which looked like a property of the file. It is
not — it was a property of the bench. The two files drive the *same* MTP head (`mtp-Qwen3.8-Flash-Next-Q8_0`),
and with it Swift runs at **54.63 t/s against the abl's 55.39** at 88.1% acceptance and mean draft length 3.64.
The rule this restates is the one from v1.19: a paired drafter is worth 2x on this family, so a decode number
quoted without its spec-decode arm is not a measurement of the model.

Matched at n=60/40/30 the two are a tie with opposite strengths — Swift takes code (0.9167 against 0.8667) and
instruction-following (0.87 against 0.77 prompt-strict), the abl takes knowledge (0.8750 against 0.8000) — three
items each way, inside one standard error. No retirement follows from it: the resident file keeps its unit and
Swift sits on disk as a spare for code-heavy work rather than displacing anything.

**The harness finding: IFEval has been measured at 1280 tokens, not at the cap quoted beside it.** `lm-eval`'s
IFEval task defines its own `max_gen_toks`, which overrides the value passed in `--model_args`; § of this page
already recorded that pin as the cause of one nonsensical historical row, and it generalises. On a thinking
model it is not a rounding error: Axion scores 0.2667 prompt-strict / 0.2000 instruction-strict at the pin, and
**0.7333 / 0.6444** with `--gen_kwargs max_gen_toks=4096`. Verified twice on the same server, same 30 items,
same build — the only variable was the cap. Asked directly, "a sentence about a dog without using the letter e"
cost the model 3,010 tokens and then answered correctly. Read every 4-decimal IFEval figure in this archive,
including the driver's 0.93, as a 1280-token measurement; for models that terminate promptly that is enough, and
for models that deliberate it is a floor.

**Correction: `qwen38fn-abl` had no valid MMLU-Pro row.** The matrix carried "invalid (1/120)" for it since
2026-10-13. Re-measured on the same build with the same chat 0-shot bare-letter method over 40 items it scores
**0.8750 (35/40)** — the highest knowledge figure in the table. The old cell recorded a harness outcome, not the
model's knowledge, and the row now shows the measurement.

**Operational note.** The roster units carry mutual `Conflicts=`: starting `llama-qwen38fn-abl.service` silently
stops the gemma driver on :8100. Any back-to-back comparison of two roster files has to restore the driver
explicitly afterwards, and a benchmark that assumes the channel stayed up will be wrong.

---

### Version 1.19 (2026-11-05)

**One arrival, kept on demand — and a footprint rule that only appears at this size.**

| model | HE @2048 | MMLU @2048 | needles | decode | size | verdict |
|---|---|---|---|---|---|---|
| Groot-65B-A6B Q4_K_M | 0.9000 (54/60) | 0.7500 (30/40) | 2k + 8k PASS | 27.6 t/s (35.7 with MTP) | 84.91 GB / 79.07 GiB | kept, on demand — not a driver |

Groot-65B-A6B-261023 is the largest file measured here, and the model name understates it: the GGUF header
declares **116,514,464,640** parameters under `qwen4exp` — 48 blocks, 256 experts routed 10 per token, 12
full-attention and 36 Gated DeltaNet layers, plus the per-layer embedding bank this family carries. Six
files (four Q4_K_M shards, a BF16 projector and a 4.89 GiB MTP draft head) were fetched sequentially at
~45 MB/s and every one was checked against the Hugging Face tree API's `lfs.oid`, size and sha256.

**The number that changed the operating rules is not a score: it is MemAvailable.** Served all-resident on
`upstream-master-bolt` it pinned 71.0 GiB of GTT and left the machine with about 1 GiB available — the
process then carried 21 GB of anonymous RSS and 21.7 GB of zram, and a first suite attempt (four slots,
32k context, vision projector loaded) was **globally OOM-killed after seven minutes**, with the kernel
recording the victim's own anonymous RSS as 10 MB. GTT is unreclaimable system RAM on this box, not a
separate pool, so "the weights fit the 100 GiB pool" is not the same claim as "the model fits the
machine". Re-served on the halo-box fork with `--load-mode mmap --lazy-mode auto` it holds **50.4 GiB of
GTT**, runs at the same speed within noise (27.66 vs 27.43 t/s over three greedy samples), and co-exists
with the driver and the boot model — measured together at GTT 73.9 GiB with 38 GiB still available.

**What it scores.** Code 0.9000 (54 of 60 at cap 2048) and knowledge 0.7500 (30 of 40): both subsets, so
the row carries its item counts and is ranked against other subsample rows, not against the 164/120
columns. Decode 27.6 t/s is about 1.8x slower than the 116.8B gpt-oss file at similar active size, and the
weak axis is instruction-following — IFEval 0.60 prompt-strict, 0.56 instruction-strict over 30 items,
against 0.93 for Qwen3-Next-80B. Riddles read 9/14, but all five misses returned exactly the 2048-token cap
with empty content; re-asked at 4096 the family-relations puzzle answers correctly after 1,953 thinking
tokens, so the row is deliberation length, not capability. Per-request `reasoning_effort` is live on this
template: the same arithmetic probe costs 943 tokens at default, 95 at `low`, 64 at `medium`, 2 at `none`.

**The drafter result reverses a rule this page has argued for a month.** Every grafted `-md` head measured
here lost 8-11% despite 87-92% acceptance, and the standing advice was `--spec-type none` for MoE models.
The MTP head that ships with Groot's own weights gained **+28.7%** (27.66 → 35.66 t/s, 76.3% acceptance,
mean draft length 3.29). Provenance decides, not acceptance ratio: a head trained and exported with the
trunk pays; a head borrowed from a sibling does not. Note also that this build exports no
`llamacpp:spec_decode_*` gauges for `qwen4exp` — the ratio exists only in the server log.

Verdict: kept, on demand, not adopted. The driver still leads on code, knowledge, instruction-following and
speed; this is a burst model for hard reasoning and code, and the first one that can sit beside the
driver while it does it. Recipe: `~/llama-local/run-groot65b.sh [nomtp|mtp]`, port 8182, `-c 16384 -np 1
-b 1024 -ub 256`, q8_0 KV, `GROOT_LAZY=auto`.

---

### Version 1.18 (2026-11-03)

**Two arrivals measured, both retired — and one of them reverses the verdict in v1.16.**

| model | HE @4096 | MMLU @4096 | needles | decode | size | verdict |
|---|---|---|---|---|---|---|
| Clover-35B-A3B-Preview Q4_K_M | 0.8598 (141/164) | 0.4000 (48/120) | 2k + 8k PASS | 53.7 t/s | 20.79 GiB | deleted — dominated on both axes by a model 6 t/s slower |
| Qwen3.8-FN-32B-A6B "Prune2" QMix | — | — | 2k PASS, 8k FAIL | 20.0 t/s | 48.31 GiB | deleted — repetition on Vulkan, no factual knowledge on CPU |

Clover is the first diffusion-trained model on this box: a Qwen3.6-35B-A3B finetune under arch `clover_moe`
(upstream PR #31306), which needed its own upstream tree because no local fork registers the arch. Its code
is one standard error above its base family (141 vs 137 of 164) and its knowledge is at base-family level
(0.4000 vs 0.4500), against the driver's 0.9512 / 0.8417 at 48.9 t/s. Riddles print 14/14 with three items at
exactly 4096 tokens — the substring grader matching a restatement — so the committed rate is 11/14. Arch
support is **AR mode only**: the self-speculative diffusion decode that is the model's whole point is a
separate unmerged PR, so the number above is the AR fallback, not a judgement on diffusion decoding.

**The v1.16 correction.** That entry recorded the 32B-A6B prune as unloadable: "header says 177 experts,
tensors hold 64, the router still has 177 rows". The observation was right and the conclusion was wrong. The
file has three expert banks per layer — `ffn_*_exps` at Q4_K/Q5_0, `_tier1` at Q2_K, `_tier2` at Q1_0 — and
the bank dims sum to the router width exactly: block 0 is 64+60+53 = 177, block 1 is 64+60+30 = 154, block 24
is 64+41+10 = 115. Reading tier 0 alone is what made it look inconsistent, and the header patch tried in
v1.16 was never the fix. Built against llama.cpp tag b10662 plus the publisher's own
`runtime/variable-runtime.patch`, it loads in 12 s and serves at 32k context.

It is still unusable, for two separate reasons, and the split is the useful part. On Vulkan it degenerates
into repetition on anything non-trivial — `17 * 23 = 17 * 23 = …`, a 1024-token wall of `/` at the 8k needle,
sometimes empty content — and it does so with **q8_0 KV and flash-attn on AND with f16 KV and flash-attn
off**, which exonerates the cache quant and implicates the hand-rolled tier graph. On the CPU arm (`-ngl 0`,
same tree) it is fluent and terminating with instruction-following intact (2+2, 5*6, "TEST"), but the
knowledge is gone: France and Australia both answer "No", the largest planet is "Earth", 17*23 is "37".
Pruning 3,659 layer/expert slots plus a 1-bit tier bank cost the facts.

Roster unchanged in size — both files were deleted the day they were measured — at 15 model files and
630 GiB. The archive grew to **147 runs, 70 model aliases, 54.6 hours** of measured execution over
2026-10-07 → 2026-11-03. Both retirements carry sha256s and restore recipes in the ledger, including the
build recipe for the patched runtime so the Prune2 result can be re-tested if the publisher re-exports
without the Q1_0 tier.

### Version 1.17 (2026-11-01)

**An executive summary in plain language, and the technical one demoted to where it belongs.** §0 now opens
with five findings written without jargon — the small model wins, bigger is slower for no accuracy gain,
coding and knowledge are separate skills, compression costs knowledge before skill, uncensoring is free when
done properly — followed by what a sweep costs (0.14 kWh, about 3.5p) and an explicit "what this cannot tell
you" paragraph (164 code problems and 120 knowledge questions per model, so gaps under ~5 points are noise).

The seven technical claims that used to open the report are now §0.1, the conventions are §0.2, and the
roster inventory is §0.3. Nothing was discarded: the plain version answers "what did you find" and the
technical version answers "what does that mean for this hardware".

Two corrections while rewriting it: an earlier draft called the driver "the best coder", which is not true —
`minicpm-v47-35b` ties it at 0.9573 at cap 4096 — so the claim is now "joint-first on code, first on knowledge
among models on disk"; and the recommendation list named a model that has since been deleted.

### Version 1.16 (2026-11-01)

**The week's most interesting shape does not load, and the reason is in the file.** Qwen3.8-Flash-Next-32B-A6B
"Prune2" (48.31 GiB, `qwen4exp`, 32B total / 6B active) was fetched to test the one gap in this roster — an
active-parameter count between the driver's 4B and the 120B class's 12B. It fails in both trees:

    check_tensor_dims: 'blk.0.ffn_down_exps.weight' expected 640, 2560, 177, got 640, 2560, 64, 1

The header claims 177 experts, the expert tensors hold 64, and the router still has 177 rows — so no single
`expert_count` satisfies the file. Patching the header to 64 moves the error one tensor along to
`ffn_gate_inp`, which is the proof that the export is internally inconsistent rather than mistagged. Recorded
in the not-runnable reference, deleted with its hash, and noted in the ledger so nobody re-downloads 48 GiB to
rediscover it. A re-export with matching counts would be worth testing on shape alone.

That makes three arrivals measured or rejected today (Dark-Craving, Holo4, this one) and none added: the roster
is 17, at 630 GiB.

### Version 1.15 (2026-11-01)

**Two of the week's most-downloaded releases measured, both dominated; and a rebuild tested and refused.**

| model | HE @4096 | MMLU @4096 | riddles | decode | size | verdict |
|---|---|---|---|---|---|---|
| Dark-Craving-26B-A4B v0.3 Q4_K_M | 0.9390 (154/164) | 0.8167 (98/120) | 14/14 | 47.3 t/s | 16.45 GiB | deleted — dominated by the driver on every axis |
| Holo4-35B-A3B MXFP4 | 0.8598 (141/164) | **0.3250 (39/120)** | 13/14 | 60.5 t/s | 18.43 GiB | deleted — no knowledge retrieval |

Dark-Craving is the driver's exact shape and lands 3 and 4 items behind it — inside sampling error — while
decoding 17 % slower in 0.8 GiB more. Holo4 returns all 120 MMLU items as a bare letter in 0.2 s each; against
a 25 % chance floor for ten options, 32.5 % is a finetune that does not retrieve knowledge when the answer is a
single token, while its generative axes (0.8598 code, 13/14 riddles) stay competent. Both were deleted with
byte counts, sha256s and restore recipes in the ledger.

§4.2 is new: the fork's `origin/HEAD` was 1,041 commits ahead with a Vulkan MoE MUL_MAT_ID fusion and a q8_0
mat-vec fix, so it was built and A/B'd on two weight classes. Decode flat to −2.8 %, quality identical, prefill
noise — **not adopted**, and the matrix stays on one build identity rather than becoming a mixture.

### Version 1.14 (2026-11-01)

**A provenance manifest, and licences stated for the first time.** §20.5 lists every servable artefact with
its upstream repository and the licence the card declares, and records which bytes are provably upstream's:
13 of 17 artefacts verify by sha256 against the repository's LFS object id, re-computed on disk rather than
copied from the fetch log. The four that do not are named rather than filled in — they predate the record,
and their hashes are in `data/provenance.json` so anyone can close the gap in a minute.

That closes the largest hole in a document about reproducibility: it described 30 models' behaviour in
detail while never saying where a single file came from or what licence governed it.

### Version 1.13 (2026-11-01)

**Eight stale facts corrected, notation moved to the front, sampling error tabulated.** The headline count
said "33 models" when the matrix has 30 rows out of 50 measured files; the roster was described as 15 units
and 602 GiB in two places (it is 17 and 630); §18.3 still said "33 model files, 16 remain servable"; and
§9.1's `nemotron-super-120b` paragraph quoted **0.9329**, the number §21's own errata had already replaced
with 0.9512 — the one defect of the kind this report exists to prevent. §12 still retired Kimi-Linear, which
is on disk with a million-token window, and figures 15-16 said 27 models.

`MMLU`, `GTT` and `SE` are now defined in §0 rather than in §8 and the glossary; "the box" is gone in favour
of "this machine"; §18.4 states that the 40-60 h were attended time. §8 gains a sampling-error table, so
"is two items a real difference" has one answer instead of three mentions. Figures carry `<title>`/`<desc>`
taken from their own captions.

### Version 1.12 (2026-11-01)

**A per-axis leaderboard page, generated from this matrix.** `leaderboards.html` ranks the same 30 rows
five ways — HumanEval, MMLU-Pro, reasoning traps, decode, prefill — with cap, item count, build and date
on every line, and a separate table for the one sub-2048 floor so a floor is never ranked against a
ceiling. It is generated by `scripts/leaderboards.py` from the sanitised report, not hand-written, so the
two views cannot disagree; the build gate refuses to publish if either page stops linking the other.

Deliberately absent: a composite index (weighting code against knowledge requires assumptions this report
will not make for the reader) and a per-watt ranking (power is measured in §15 but not paired with
throughput per model, so any such number would be invented).

### Version 1.11 (2026-11-01)

**Two new files triaged at the same cap, one accepted and one rejected.**

| model | HumanEval | MMLU-Pro | riddles | perf | verdict |
|---|---|---|---|---|---|
| Kimi-Linear-48B-A3B-abl i1-Q4_K_M, 27.66 GiB | **0.7866** (129/164) @8192 | **0.5833** (70/120) @8192 | 13/14 | pp 1774 / tg 74.8 | **kept** — 1M native ctx |
| Apex-35B-V1.0 Q4_K_M, 21.23 GiB | **0.4146** (68/164) @4096 | 0.5800 (58/100) @4096, thinking off | 9/14 at both 4096 and 8192 | pp 1992 / tg 61.5 | **rejected and deleted** |

Kimi's row matches the safety-tuned `kimi` retired on 2026-10-29 item for item on code (0.7866), at a
10% higher decode rate, and it is the only million-token model on the roster. Its KV cache must be f16
on both sides (`n_embd_head_v = 72` does not divide a q8_0 block of 32, and mixed types are refused),
which caps the measured window at 65536 beside the driver.

Apex is the more instructive failure. At 4096 five of fourteen riddle items returned `completion_n`
equal to the cap with **empty content**; at 8192, three did. It spends the whole budget thinking and
never emits an answer, so this is not a cap artefact and no larger budget fixes it. 2203 s for 164
HumanEval items — 13.4 s/item at 61 t/s — is the same signature. Recorded in the rejected-candidates
reference and deleted with its sha256, so nobody re-downloads 21 GiB to rediscover it.

**Roster 16 → 17 servable; 630 GiB.** Tables 4, 4b, 5, the four league tables and the §9.1 family
paragraph are updated. The throughput league is now actually sorted by decode, which it had not been.

### Version 1.10 (2026-11-01)

**The last two cap-512 floors were re-measured at cap 4096, and they behave differently on each axis.**
Both models were served from a transient unit on :8086 beside the driver, so no resident model moved
and GTT stayed at 53 of 100 GiB.

| run | model | HumanEval @4096 | was @512 | MMLU-Pro @4096 | was @512 | riddles | perf |
|---|---|---|---:|---|---:|---|---|
| `20261101-034435` | qwen38-35b | **0.8720** (143/164) | 0.8537 (140/164) | **0.6417** (77/120) | 0.5083 (61/120) | 14/14 (was 13/14) | pp 1550 / tg 74.8 |
| `20261101-040537` | Ornith-1.5-35B Q4_K_M | **0.8354** (137/164) | 0.8232 (135/164) | **0.4417** (53/120) | 0.4167 (50/120) | 13/14 | pp 1633 / tg 74.1 |

Both scored 3/3 preflight and passed both needles; wall 1237 s and 661 s. The verdicts differ in the
way that matters: `qwen38-35b` was a **genuine floor** — the 512 cap cost it 16 knowledge items
(+13.3 pp, far outside SE at n=120) while costing only 3 code items — whereas `Ornith-1.5-35B` was
**already honest** (+2 code, +3 knowledge items, both inside noise). §9.1 now carries that as a
principle rather than a footnote: the cap's damage is axis-dependent, so one axis read at 512 cannot
tell you which case you are in.

**Rows updated:** Tables 4 and 4b (both rows, with `measured` 2026-11-01 and `build` `fork b3-1a33095`),
the §9.1 "35B trough" paragraph, §16.4's ablation comparison (it excused the boot file's 0.5671 against
a cap-512 row that no longer exists), Table 5's two family rows, the riddles/throughput/knowledge
league tables, and the open-items paragraph. §16.4 also gains the reason `qwen38fn-abl` stays poisoned:
78.1 GiB cannot sit beside a resident model, and the driver is not stopped for a measurement.

**Publication fault, fixed:** the weekly timer fired at 04:05 GMT while these runs were in flight and
published a row that had only its identity and perf axes written. `scripts/publish.sh` now refuses to
build while a `bench-*` unit is active or any run file is younger than 15 minutes, logging the skip
instead.

### Version 1.9.2 (2026-10-31)

**Storage named, and bounded.** §2.3 records the drives (BIWIN X570 PRO 4 TB for system and models, a
Netac 2 TB spare) and the zram swap device, and states plainly what they do and do not affect: load
time, not decode. Decode is LPDDR5X-bandwidth-bound and prefill is shader-bound, so no figure in this
report depends on the SSD — which is worth saying, because "faster NVMe makes local LLMs faster" is a
common and wrong inference. Paging being compressed RAM rather than disk is called out for the same
reason.

### Version 1.9.1 (2026-10-31)

**The hardware is now named.** The report described "this machine" throughout, because the sanitiser
replaced the hostname; that over-corrected, since the chassis model is public product information and
is the first thing a reader needs to place the numbers. It is now stated as a **Minisforum MS-S1 MAX**
with the DMI values that prove it (`product_family`, `product_name`, `sys_vendor`, board, BIOS, EC) in
the header and §2. The hostname, addresses and paths remain unpublished.

### Version 1.9 (2026-10-31)

**What it cost, stated as a range and labelled an estimate.** §18.3 now leads with the only measured
figure — 118 runs, 47.7 hours of benchmark execution — and drops the stale "33 models, 24 servable,
109 GiB" sentence, which predated this month's retirements. §18.4 adds the effort accounting: 222-318
hours total, of which 40-60 needed a person, and 40-60 to reproduce elsewhere now that the tools are
published. It is the only number in the report that is not traceable to a run, so it says that about
itself in the first line.

### Version 1.8 (2026-10-31)

**Every row now names the build that produced it.** §4.1 has always recorded the commit behind each
flavour, but only at flavour-and-window granularity, and the published catalogue carried nothing finer
than `fork`/`upstream`. Both matrices gain a `build` column (`fork b3-1a33095`, `bolt b1-a30fb49`,
`flint pre-identity` …), and the data export now carries `tree` plus `build_info` per run — the commit,
without the absolute path. 28 of 29 matrix rows and all 16 servable rows resolved; `Ling-3.0-flash`
carries `fork pre-identity` because its row has no HumanEval cell and its run predates stamping.

That closes the difference between a claim and a checkable claim: the document says "build identity per
run", and it is now possible, from the published data, to see which commit sits behind every row.

### Version 1.7 (2026-10-31)

**Prior art, and the context curve that was missing.** Reading two other public datasets — `lhl`'s
llama-bench sweeps and `pepuscz`'s Flash-class results — made two gaps obvious and both are now closed
or named:

- **§23 prior art.** Four sources tabulated with what each answers and what it does not, plus §23.1 on
  the single model measured by both (Qwen3.8-Flash-Next: their 465/42.8 t/s at Q4_XL on Ubuntu vs this
  report's 448/52.9 at IQ3_S on CachyOS — different quant, consistent result). Their 30-item quality
  suite cannot rank models because one item is 3.3 pp; that is the gap 164 HumanEval items fills.
- **§23.2 context curve.** The open item about no 32k needle is closed for the deployed driver: five
  depths from 1.8k to 112.9k prompt tokens, retrieval PASS at every one, prefill 1715 → 670 t/s and
  decode 57.2 → 37.7 t/s. The practical rule is to compact before 64k, not at the window edge.
- **§23.3 cross-validation.** Their published 30-item suite, run unchanged on the deployed driver:
  **30/30** (coding 10/10 executed against their own `gold_test`, GSM8K 10/10, math 10/10) — the same
  score their Qwen3.8-Flash-Next deployment reported. The first pass read 26/30 and all four misses were
  harness defects: a last-number grader that scored "$64 for the 16 glasses" as 16, a LaTeX comparison
  that read −2/3 as different from `-\frac{2}{3}`, a `\boxed{}` regex that truncated `\frac{20}{3}`,
  and a fixture whose `gold_answer` for math_08 says 20 where the correct value is 20/3 — a correction
  the source itself documents.
- **New tooling.** `~/bench/ctxcurve.py` produces the curve against a live server (no reload, no unit
  change), and `~/bench/lucebox30.py` runs the published 30-item suite from `Luce-Org/lucebox` so the
  two datasets can be cross-checked on the same model. Both record per-item evidence, not just verdicts.

### Version 1.6 (2026-10-31)

**Every row now says when it was measured.** Tables 4 and 4b gained a `measured` column — the date of
the best-scoring run for that row, derived by joining each row's HumanEval and MMLU values (with their
caps) against `~/runs/catalogue.json` and taking that run's timestamp. 28 of 28 matrix rows and 16 of
16 servable rows resolved; the one row with no HumanEval cell (`Ling-3.0-flash`) was dated from its
MMLU value alone.

The join is scripted, not typed: two rows scoring identically at the same cap would have been a
coin-flip, so the derivation prefers name overlap and then the most recent run, and it is re-runnable
against the catalogue. What the column does not tell you is the model's release date, only when this
box measured it — the spread runs from 2026-10-10 to 2026-10-31.

### Version 1.5 (2026-10-31)

One re-measurement, on the boot model: `ornith35b` (Ornith-1.5-35B-Uncensored-YMQ-M, IQ3_XXS) had
been measured only at **cap 512**, which the table's own rules call a floor. It was re-run at 4096:

- **Run:** `20261031-175808-ornith-boot-4096`, 850 s, HE 164 + MMLU-Pro 120 at cap 4096, served from
  the already-resident boot unit on :8094 — no extra GTT (30.3 of 100 GiB), driver untouched.
- **Result: HE 0.5671 (93/164), MMLU-Pro 0.6333 (76/120), riddles 12/14, both needles, 3/3
  preflight, pp 1761.8 / tg 69.9 t/s.** The published row was 0.5610 / 0.6000 at cap 512.
- **What it settled:** the cap was not hiding anything — one code item and four knowledge items
  move, both inside the sampling noise at n=164 and n=120. The file is a ~0.57 coder at IQ3_XXS,
  and the row now states that on a proper budget instead of a floor. Riddles went the other way
  (13/14 → 12/14): an arithmetic item returned 9.11 where 9.9 was expected.
- **Rows updated:** Table 4, Table 4b, the §9.1 "35B trough" paragraph (which previously excused
  the score as "an aggressive IQ3_XXS load" without having tested that claim), the family-spread
  section, the riddles and throughput league tables.
- **No cap-512 floor remains on disk:** `qwen38-35b` and `Ornith-1.5-35B` (the Q4_K_M file) were both
  re-measured at cap 4096 on 2026-11-01 — see v1.10 in the change log for the numbers.
- **§16.4 corrected:** it listed the uncensored boot file as "unmeasured, no row, no verdict". It now
  has a row (0.5671 / 0.6333 at cap 4096) and the section states plainly that its low score is the
  IQ3_XXS rung plus the tune, not a measured abliteration cost, because the comparison file is a
  cap-512 Q4_K_M row. The Abliterated-MTPv2-21G-ICE build is NOT unmeasured after all — it is the
  file behind the `ornith-mtp-21g` rows (0.9207 code at 4096, 0.7750 knowledge).

### Version 1.4 (2026-10-31)

One new measurement and no method change: `Qwen3-Next-80B UD-Q4_K_XL` was the only artefact on disk
with no capability row, and it was the last one worth spending compute on when the 2026-10-30 model
sweep turned up nothing fit to download (700 repos, 131 artefacts in the 3–70 GiB band, all either
dense, over-pool, a re-quant, or an arch in neither build tree).

- **Run:** `20261031-023533-qwen3next-q4-coverage`, 1385 s, cap 2048, HE 164 items + MMLU-Pro 120.
  Served on :8082 as a transient unit opposite the driver, 75.1 GiB of the 100 GiB pool, so the
  channel never dropped. Result: **HE 0.9146 (150/164), MMLU-Pro 0.7417 (89/120), 14/14 riddles,
  both needles, 3/3 preflight, pp 1218.7 / tg 58.1 t/s.**
- **What it settled:** the file is dominated. A 15.6 GiB driver scores +4.3 pp code and +10.8 pp
  knowledge at the same decode speed, and an 18.7 GiB gpt-oss-abliterated beats it on both axes too.
  42.9 GiB of weights, 3B active, no measurable advantage over files a third of its size. It is now
  a retire candidate on evidence — held only because the Qwen3-Next pair is on the protected list.
- **Tables updated:** the header roster count (15 → 16 artefacts), Table 4 and Table 4b rows, the
  code / knowledge / riddles league tables, §9.1 (new per-model paragraph), §20.3 and the open-items
  list. `~/runs/catalogue.json` rebuilt to 117 rows from 119 run files.
- **One correction carried:** the previous edition said fifteen artefacts had capability rows "plus
  one without" — the plus-one is now scored, so Table 4b's caption says sixteen and every row has
  both axes.

### Version 1.3 (2026-10-30)

This edition changes facts, not method. Every number still comes from a file in `~/runs/` (120 run
files at the time of writing; `~/runs/catalogue.json` rebuilt 2026-10-29 15:53); nothing here is
re-measured except where said. The only new measurement taken for this edition is the gemma4-26b-a4b
Q8_0 re-run on 2026-10-30.

**The roster moved.** Ten artefacts were retired after the previous edition, in two passes, and the
recipes for all ten are in `~/llama-local/RETIRED-models.md`:

```
  2026-10-29   61.6 GiB   Kimi-Linear-48B-A3B (28.0), Hy-Memory-30B-A3B (17.0),
                          Mellum2.1-12B Q6_K (10.1) and its MXFP4 twin (6.5)
  2026-10-30  245.1 GiB   Ling-3.0-flash Q4_K_M (71.7), Swift Qwen3.8-Flash-Next IQ2_XS (63.5),
                          gemma4-26B-A4B Q8_0 (26.1), Nemotron-Bolt-74B IQ2_XXS (23.1),
                          Flint-40B-A2.5B i1-Q4_K_M (22.5), gemma4-31B QAT Q4_0 (18.0),
                          Huihui Coder390 IQ3_S1 (11.3), Nemotron-Bolt-E4B Q8 (8.9)
```

The models directory is 630 GiB and holds 17 artefacts, every one with a capability row — the last
blank cell (`Qwen3-Next-80B UD-Q4_K_XL`) was filled on 2026-10-31. Fourteen user units remain, one of them enabled
(`llama-gemma4-26b-uncen`, :8100), plus the system boot unit `orient-ornith` (:8094).

**The driver changed.** Since 2026-10-28 the channel is answered by the uncensored QAT Q4_K_M build of
gemma4-26b-a4b on :8100, not the QAT Q4_0 build on :8099. Version 1.2 called :8099 the deployed
driver; that unit is disabled and nothing listens on the port. §0, §6.1, §9.1, §11 and §12 are
corrected accordingly, and the endpoint map in §20.2 now lists only live ports.

**Three rows in Table 4 were wrong, and are fixed:**

1. `qwen3next-q6` was published as 0.9207 (164@2048). No run supports it: its best is **0.9296 over
   142 items**, and 0.9207 is `ornith-mtp-21g`'s figure, copied onto it. Symptom to watch for: two
   unrelated models with a score identical to four decimals.
2. `nemotron-super-120b` was published as 0.9329 (164@4096). Its runs read **0.9512 (156/164)** and
   0.9470 (154/164) at that cap; the printed figure matched neither.
3. `gemma4-26b-a4b` and `gemma4-26b-qat-q4` were listed as two models. They are **one file** measured
   twice (156/164 and 154/164, MMLU 101/120 both). The run alias was shared with the Q8_0 baseline.

**What was deliberately not changed.** §10's family-spread analysis, §13's platform comparison, §14's
hosted comparison, §15's power section, §16's abliteration analysis and §17's DeepSeek deployment
analysis were left alone: none of their inputs moved, and re-cutting them would mix a roster change
into an argument about method. Rows for deleted models are retained throughout, marked `✗` with the
retirement date, because a table that silently drops its losers cannot be audited.

**Figures rebuilt, and four pipeline bugs fixed.** §19's ten figures were regenerated from the
rebuilt catalogue, and doing it accurately turned up three defects that had been silently distorting
them: (a) `charts.py` merged every run under one alias, so the Q8_0 gemma and the QAT file collapsed
into each other and both `ornith35b` files did too — it now canonicalises one name per weight file,
and figure 19's fourth pair is a real Q8_0→QAT comparison instead of a file against itself; (b) it
took the *latest* run per axis rather than the *best*, contradicting §9's stated rule — it now takes
the best, so figures and Table 4 agree; (c) §8's poisoned-MMLU rule was applied by deleting the whole
run rather than the cell, so `qwen38fn-abl`'s good HumanEval row (0.8476) disappeared from every figure
along with its 1/120 MMLU — the filter now blanks the axis and keeps the rest; (d) `runs-catalogue.py`
read the FIRST row of each axis, and
IFEval writes an empty n=0 row before its scored n=30 row, so every IFEval score in the catalogue was
being dropped — fixed, which is why the live driver now appears in figures 18 and 21. Figure 23 also
used to plot the retired flint40b-abl run, whose 1-second samples had aged out of the 72 h raw window
so it could no longer be rebuilt; it now plots the 2026-11-01 Kimi-Linear full suite, the longest run
still inside that window.

**Known open items.** `qwen38fn-abl`'s
MMLU-Pro cell is a poisoned 1/120 rather than a score, and it cannot be re-measured without stopping
the driver (the file is 78.1 GiB, past the pool beside a resident model), which this project does not
do; and the driver's context curve (§23.2) now covers 32k, 64k and 113k prompts — but no *other* model
on disk has been measured beyond an 8k needle since the kernel moved to 7.3.0-5.

---

---

*Back to the [report](index.html) · [deleted models and restore recipes](retired-models.html) · [leaderboards by
axis](leaderboards.html).*

---

*Source, data and build scripts: [github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io](https://github.com/strix-halo-128-benchmarks/strix-halo-128-benchmarks.github.io).*

*Licence and citation: © 2026 Dom Ashworth (github.com/barmynon), strix-halo-128-benchmarks. Text, figures and data are CC BY 4.0 — reuse with credit, a link to the licence (https://creativecommons.org/licenses/by/4.0/), and a note of any changes. Scripts are MIT. Cite via `CITATION.cff` or: Dom Ashworth, Local LLM benchmarks on AMD Strix Halo (gfx1151), and the 16 GiB VRAM class (2026), https://strix-halo-128-benchmarks.github.io/. Benchmarks belong to their authors (HumanEval MIT; MMLU-Pro MIT; IFEval Apache-2.0); the t21 items are this project's own and CC BY 4.0.*
