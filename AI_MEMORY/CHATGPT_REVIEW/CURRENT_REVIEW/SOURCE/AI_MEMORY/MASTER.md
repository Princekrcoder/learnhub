# MAEOS v1.0 — Master Control Index (`MASTER.md`)

> **Project**: LearnHub (Large-Scale Education Platform)  
> **Protocol**: MAEOS v1.0 (Multi-Agent Engineering Operating System)  
> **Phase**: Phase 01 — Foundation Setup  
> **Status**: `APPROVED_PENDING_INITIAL_COMMIT` (Uncommitted; `P01-06` `APPROVED`, `HO-004` `ACKNOWLEDGED`, `DEC-002`/`003` `ACCEPTED`; Initial Commit Queued in `NEXT-01A`)  
> **Revision**: `10`  
> **Last Updated**: `2026-12-27T11:22:00+05:30`  
> **Repository Root**: `d:\learnhub` (`origin`: `https://github.com/Princekrcoder/learnhub.git`, branch `main`)

---

## 1. Purpose

`MASTER.md` is the canonical entry point for all human maintainers and AI agents operating inside **LearnHub**. Every agent session must start here before reading role rules, task assignments, or technical indices.

## 2. Mandatory Session-Start Read Order

All development agents (`ANTIGRAVITY`, `KIRO`) must read the following files in order and record manual `READ` entries where applicable (coordinated under **ChatGPT — Project Control Center**):

1. `AI_MEMORY/MASTER.md` (this file)
2. `AI_MEMORY/GLOBAL_RULES.md` (authoritative operating rules & gates)
3. Role-specific instruction file in `AI_MEMORY/INSTRUCTIONS/`:
   - Antigravity -> `AI_MEMORY/INSTRUCTIONS/ANTIGRAVITY_RULES.md`
   - Kiro -> `AI_MEMORY/INSTRUCTIONS/KIRO_RULES.md`
4. `AI_MEMORY/TASK_BOARD.md` (current priorities, ownership, dependencies)
5. `AI_MEMORY/HANDOVER.md` (latest cross-session handover requiring acknowledgement)
6. `AI_MEMORY/BLOCKERS.md` & `AI_MEMORY/DECISIONS.md` (active blockers, confirmed & `PENDING` decisions)
7. Active `PART-XX/` role memory file (`ANTIGRAVITY.md` or `KIRO.md`) — *only once Part folders are introduced in later phases; none exist in Phase 01*.

## 3. Agent & Control Center Roster

| Participant | Role | Primary Ownership | Repository Write Access |
| :--- | :--- | :--- | :--- |
| **Antigravity** | Frontend Engineer | Frontend architecture, UI/UX, pages/routes/components, responsive layouts, state, API integration, frontend validation/testing, build/type checks, screenshots & evidence, Part memory | Frontend application files & `PART-XX/ANTIGRAVITY.md` (`PENDING` paths) |
| **Kiro** | Backend Engineer | Backend architecture, APIs & contracts, DB schema/migrations, auth/authz, business logic/validation, backend security, unit & integration tests, Part memory | Backend application files & `PART-XX/KIRO.md` (`PENDING` paths) |
| **ChatGPT** | Project Control Center | Architecture & technical decisions, Part planning & task assignment, dependency coordination, independent technical/QA review, OOP/design-smell/architecture quality review, security/performance/scalability/reliability checks, phase & integration approval | Governance oversight & review verdicts (does not directly write app source code) |

See `AI_MEMORY/GLOBAL_RULES.md` and `AI_MEMORY/INSTRUCTIONS/*` for full boundary definitions, path permissions, and escalation workflows.

## 4. State & Tracking Model Summary

MAEOS v1.0 strictly separates three verification states:

- **`READ`**: An agent manually inspected a document/file and recorded the file path, revision number, and timestamp in a Read Tracker. *Read tracking is manual in v1.0; automatic read capture is `PENDING` future tooling.*
- **`REVIEWED`**: **ChatGPT (Project Control Center)** independently inspected the implementation report, available code/diffs, and evidence against requirements and rules. Does not replace execution evidence.
- **`VERIFIED`**: Recorded execution evidence (tests, builds, API/integration/regression/security checks) passes as implemented and is independently approved by ChatGPT (Project Control Center). An agent's claim of completion is never equivalent to verification.

## 5. `AI_MEMORY/` Directory Index

| Path | Role / Purpose | Revision |
| :--- | :--- | :---: |
| `AI_MEMORY/MASTER.md` | Operating index, session read order, system overview | `10` |
| `AI_MEMORY/GLOBAL_RULES.md` | Master engineering rules, gates, UI reference, Git, production & OOP policies | `9` |
| `AI_MEMORY/TASK_BOARD.md` | Active task ownership, states, and dependencies (`13` Phase 01 tasks; `NEXT-01A` queued) | `10` |
| `AI_MEMORY/HANDOVER.md` | Active session/agent handover log and separated sign-off gates (`HO-004` `ACKNOWLEDGED`) | `10` |
| `AI_MEMORY/BLOCKERS.md` | Active and resolved cross-agent blockers | `6` |
| `AI_MEMORY/CHANGELOG.md` | Chronological record of project and governance changes | `10` |
| `AI_MEMORY/DECISIONS.md` | Confirmed decisions (`DEC-001`..`003`, `DEC-011`..`013`) and `6` `PENDING` items | `6` |
| `AI_MEMORY/RELEASE_STATUS.md` | Current phase, `7` independent release gates (Gates 5–7 complete) & `NEXT-01A` status | `10` |
| `AI_MEMORY/ARCHITECTURE_INDEX.md` | Navigable repository topology, branch policy, and technical index | `6` |
| `AI_MEMORY/INSTRUCTIONS/ANTIGRAVITY_RULES.md` | Frontend agent responsibilities, UI reference, Git workflow, composition & TS/JS OOP | `5` |
| `AI_MEMORY/INSTRUCTIONS/KIRO_RULES.md` | Backend agent responsibilities, Git workflow, OOP/SOLID & production controls | `4` |
| `AI_MEMORY/TEMPLATES/PART_TEMPLATE.md` | Future `PART-XX` blueprint & 13-section role memory schema | `4` |
| `AI_MEMORY/TEMPLATES/TASK_TEMPLATE.md` | Standard task specification template | `3` |
| `AI_MEMORY/TEMPLATES/HANDOVER_TEMPLATE.md` | Standard handover & acknowledgement/review/ratification template | `3` |
| `AI_MEMORY/TEMPLATES/BUG_REPORT_TEMPLATE.md` | Standard defect/regression/security report template | `2` |
| `AI_MEMORY/TEMPLATES/VERIFICATION_TEMPLATE.md` | Standard verification evidence, Git commit ref & approval template | `3` |
| `AI_MEMORY/ARCHIVE/COMPLETED_PARTS.md` | Immutable ledger of verified and completed Parts | `2` |
| `AI_MEMORY/ARCHIVE/HISTORICAL_LOGS/` | Directory reserved for archived session/verification logs | `—` |
| `UI_IMG/UI_REFERENCE_INDEX.md` | Canonical UI reference inventory (`UI_IMG/admin/`, `UI_IMG/student/`) | `1` |

## 6. Future Part Memory Standard (`PART-XX`)

In future implementation phases (not Phase 01), each Part (`PART-01`, `PART-02`, ...) will contain **exactly two** agent-specific memory files:
- `ANTIGRAVITY.md`
- `KIRO.md`

Every role memory file must conform to the 13-section schema defined in `AI_MEMORY/GLOBAL_RULES.md` and `AI_MEMORY/TEMPLATES/PART_TEMPLATE.md`.

## 7. Phase 01 Scope & Constraints

- **Active Phase**: Phase 01 — Foundation Setup only (`13` task IDs on `TASK_BOARD.md`: `1` `DONE` `P01-06` technical review, `1` `CHANGES_REQUESTED` `P01-GIT-GOVERNANCE-02`, `11` `READY_FOR_REVIEW`, `0` `PENDING` active tasks; distinct from `1` active handover `HO-004` `ACKNOWLEDGED`, `7` gates on `RELEASE_STATUS.md` with Gates 5–7 completed, `1` separated commit action `NEXT-01A` `PENDING`, and `6` remaining `PENDING` decisions).
- **No Application Code**: Frontend, backend, database, and infra implementations are prohibited in Phase 01.
- **No Part Folders**: `PART-01` and subsequent Part directories must NOT be created yet.
- **No Unnecessary Automation**: No scripts, hooks, or CI automation added in Phase 01.
- **No Invented Decisions**: Unresolved architectural, stack, and policy choices remain `PENDING` in `AI_MEMORY/DECISIONS.md` (`DEC-004`..`DEC-008`, `DEC-010`) and are **not** prerequisites for Phase 01 technical review (`P01-06`).
- **Production Engineering & Practical OOP Baseline**: Governed by `AI_MEMORY/GLOBAL_RULES.md` Sections 12–14 and `DEC-012` (no extra languages/frameworks may be introduced merely to showcase OOP; OOP never replaces dedicated security/scalability controls).
- **Git Governance & Queued Initial Commit (`DEC-002` & `DEC-003` — `ACCEPTED`)**: `main` is protected (no direct commits to `main`); Antigravity & Kiro retain assigned commit permissions in isolated worktrees and dedicated branches (`chore/maeos-foundation` for the initial Phase 01 foundation) with Conventional Commits (`feat:`, `fix:`, `docs:`, `test:`, `refactor:`, `chore:`). Following ChatGPT approval of `P01-06` (Gate 5 `APPROVED`) and Owner acknowledgement of `HO-004` (Gate 6 `ACKNOWLEDGED`), initial foundation commit execution remains `PENDING` in `NEXT-01A` (awaiting ChatGPT review covering `P01-GIT-GOVERNANCE-01` & `P01-GIT-GOVERNANCE-04`).

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Initialized MAEOS v1.0 `MASTER.md` for Phase 01 Foundation Setup. |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Applied Phase 01 Two-Agent Architecture Amendment (`DEC-011`): Antigravity + Kiro + ChatGPT Project Control Center; removed obsolete third-role instructions and updated `main` protection note. |
| `3` | `2026-12-26T21:55:00+05:30` | Senior DX Engineer / Documentation Architect | Added `P01-08` (`DEC-012`) Production Engineering & Practical OOP Policy alignment and updated directory revision index. |
| `4` | `2026-12-26T22:00:00+05:30` | Senior DX Engineer / Documentation Architect | Reconciled canonical UI reference path to `UI_IMG/` (`P01-09` / `DEC-013`) and indexed `UI_IMG/UI_REFERENCE_INDEX.md`. |
| `5` | `2026-12-26T22:35:00+05:30` | Senior DX Engineer / Documentation Architect | `AUD-01` (`P01-AUDIT-FIX-01`): aligned `MASTER.md` revision index and documented exact `9`-task count vs gates/handovers/decisions. |
| `6` | `2026-12-27T08:55:00+05:30` | Senior DX Engineer / Documentation Architect | `P01-AUDIT-FIX-02`: updated gate count to `7`, clarified `DEC-004`..`DEC-008`/`DEC-010` are not prerequisites for Phase 01 technical review, and clarified `DEC-002`/`DEC-003` initial commit gate. |
| `7` | `2026-12-27T09:15:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-01`) | Reflected `DEC-002` & `DEC-003` ratification (`chore/maeos-foundation`, isolated worktrees, Conventional Commits), updated task count (`10`) and directory revisions. |
| `8` | `2026-12-27T09:25:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-02`) | Synchronized Phase 01 status (`P01-06` `APPROVED`, `HO-004` `ACKNOWLEDGED`, `DEC-002`/`003` `ACCEPTED`), updated directory revisions and separated `NEXT-01A` pending initial commit execution (`11` tasks). |
| `9` | `2026-12-27T09:55:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-03`) | Updated Directory Index revisions and Task Board summary (`12` tasks) for `P01-GIT-GOVERNANCE-03` bundle integrity correction (`17/17 EXACT MATCH`). |
| `10` | `2026-12-27T11:22:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-04`) | Synchronized §5 revisions and §7 counts (`13` tasks, `VER-P01-GIT-GOVERNANCE-04.md`) after `P01-06`/`P01-09` dependency resolution on `TASK_BOARD.md`. |
