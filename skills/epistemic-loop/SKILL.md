---
name: epistemic-loop
description: "Use for evidence-checked research conclusions."
version: 0.1.0
author: Jesse (port of Clearailhc/clearai-dsh)
license: Apache-2.0
metadata:
  hermes:
    tags: [research, epistemology, verification, ontology]
    related_skills: [grounded-citations, systematic-debugging]
---

# Epistemic Loop (Hermes port of ClearAI / clearai-dsh)

## When to Use
- Research/analysis whose conclusions the user will act on (due diligence, supplier/vendor evaluation, financial or technical claims, root-cause claims).
- A prior established fact is challenged or two facts conflict.
- Never for ordinary Q&A, casual lookups, or mechanical tasks — the loop costs extra evaluation calls.

Methodology ported from Clearailhc/clearai-dsh (Apache-2.0). Use only for research-grade questions where conclusion trustworthiness matters; ordinary Q&A never enters the loop and costs nothing.

## State files (per project/workspace)
- `clear/ontology/*.json` — domain ontology: measures (name, definition, unit, measuring relation + check), relations between measures. Conventions: need a basis, not an evidence level.
- `clear/knowledge/facts/*.json` — established facts: statement, boundary (when it holds/doesn't), support level, evidence chain (file/URL + what was read).
- `clear/knowledge/lessons/*.md` — lessons the evaluator supported.
- Never delete refuted hypotheses, rejected artifacts, or retracted facts — append status changes. Retracting an established fact is the user's decision, not the agent's.

## The loop (7 beats)
1. **Recall** — read prior facts/lessons/ontology relevant to the question before framing.
2. **Frame** — write the question as a goal with acceptance criteria BEFORE the work; list sub-questions; record the measures the answer depends on and how each reading is checked. Refuse to proceed if a criterion has no check.
3. **Candidates** — ≥2 candidate hypotheses per question, each with: what would refute it, and a per-step prediction of what the test will show. A step whose prediction is identical for all candidates cannot discriminate — redesign it.
4. **Test** — execute; admission check only decides accept/reject (present, non-empty, well-formed). Never treat "artifact exists" as "claim true". Irreversible actions (writes outside workspace, sends, deploys) ask the user first.
5. **Compare** — where result misses prediction or ontology, record an anomaly with exactly one destination: explained / ruled-out-with-stated-reason / handed to user. An anomaly touching an established fact sends that fact back to pending-review. Never explain an anomaly away silently.
6. **Conclude** — stop check before answering: every question answered or has a stated reason for being unanswered; every still-live candidate, open anomaly, and new question appears in open points (each open point says how the answer would change if it held). Then **independent evaluation**: spawn a delegate_task child with fresh context, the criteria, the evidence file paths, and the anomaly list — the doer never judges itself. Evaluator reports per-criterion verdicts + whether open anomalies could shake the conclusion + whether data can be trusted (re-run numbers matching ≠ trustworthy).
7. **Consolidate** — evaluator-supported judgments become facts with boundary + level; supported lessons go to lessons/. Conflicts between established facts are surfaced to the user, never silently resolved.

## Support levels
- L2 self-tested (checkable basis present) · L3 independent evaluator supported · L4 also user-approved. Claims above L2 in final answers must state their level; L0/L1 read as L2.

## Boundaries (hard rules)
- Completion is computed from delivered evidence, never declared by the agent mid-loop.
- Vocabulary/structural edges are definitions, not verified claims; label conventions vs observations vs facts separately.
- Parallel exploration = parallel testing: competing routes are candidate hypotheses each with a pre-written prediction, run via parallel delegate_task children.
- No RSI claim: the loop organizes inquiry and records results; it does not redesign the system.
