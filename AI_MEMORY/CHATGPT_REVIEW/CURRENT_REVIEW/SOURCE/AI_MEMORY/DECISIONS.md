# MAEOS v1.0 — Decisions & Policy Register (`DECISIONS.md`)

> **Protocol**: MAEOS v1.0  
> **Revision**: `6`  
> **Last Updated**: `2026-12-27T09:25:00+05:30`

---

## 1. Decision Status Taxonomy

- `PENDING`: Identified policy or architectural question not yet decided. **Agents must NOT invent answers for `PENDING` decisions.**
- `PROPOSED`: Draft option presented for owner/architect review.
- `ACCEPTED`: Ratified decision binding across all roles.
- `SUPERSEDED`: Replaced by a newer `ACCEPTED` decision (link replacement ID).
- `DEPRECATED`: Retired without direct replacement.

---

## 2. Decision Summary Table

| ID | Category | Topic | Status | Owner | Notes |
| :--- | :--- | :--- | :---: | :--- | :--- |
| `DEC-001` | Governance | Repository baseline & `AI_MEMORY/` directory nesting | `ACCEPTED` | Project Owner | Cloned empty `learnhub`; authored MAEOS v1.0 baseline; `INSTRUCTIONS/`, `TEMPLATES/`, `ARCHIVE/` nested inside `AI_MEMORY/`. |
| `DEC-002` | Git Policy | Branching strategy, isolated worktrees, `main` protection & initial `chore/maeos-foundation` branch | `ACCEPTED` | Project Owner | Ratified via `P01-GIT-GOVERNANCE-01`: `main` protected; no direct commits to `main`; isolated worktrees & typed branches (`feat/`, `fix/`, `docs/`, `chore/`). |
| `DEC-003` | Git Policy | Commit permissions, Conventional Commits & merge approval policy | `ACCEPTED` | Project Owner | Ratified via `P01-GIT-GOVERNANCE-01`: Antigravity & Kiro may commit assigned/reviewed work; Conventional Commits; ChatGPT review & release approval required before `main` merge. |
| `DEC-004` | Frontend | Frontend framework, UI library, state, routing & test stack | `PENDING` | Project Owner / Antigravity | Phase 01 prohibits choosing or scaffolding app stack. |
| `DEC-005` | Backend | Backend runtime, API paradigm, database & auth architecture | `PENDING` | Project Owner / Kiro | Phase 01 prohibits choosing or scaffolding app stack. |
| `DEC-006` | DevOps / CI | Hosting platform, environments, CI/CD pipeline & build checks | `PENDING` | Project Owner / ChatGPT | No unnecessary automation in Phase 01. |
| `DEC-007` | Security | Secret management provider, `.env` template & `.gitignore` baseline | `PENDING` | Project Owner / Kiro | Zero secrets in repo enforced immediately regardless. |
| `DEC-008` | Quality / QA | Quantitative QA gates (coverage targets, lint rules, perf SLAs) | `PENDING` | Project Owner / ChatGPT | Qualitative 8-step ChatGPT QA gate ratified in `GLOBAL_RULES.md`. |
| `DEC-009` | Governance | Previously proposed Codex source-edit override & test scope | `DEPRECATED` | Project Owner | **[OBSOLETE]** Retired by `DEC-011`: Codex is not used anywhere in this project. |
| `DEC-010` | Tooling | Automated read-tracking & revision-staleness verification tooling | `PENDING` | DX / Tooling Owner | Manual `READ` logging active in MAEOS v1.0. |
| `DEC-011` | Governance | Two-Agent Architecture & ChatGPT Project Control Center Amendment | `ACCEPTED` | Project Owner / ChatGPT | Antigravity (FE) + Kiro (BE) + ChatGPT (Control Center/QA); UI path superseded by `DEC-013` (`UI_IMG/`). |
| `DEC-012` | Architecture | Production Engineering, Practical OOP & Security/Scalability Beyond OOP Policy | `ACCEPTED` | Project Owner / ChatGPT | Mandatory real-world production baseline, practical OOP/SOLID without over-engineering or extra languages (`DEC-004`/`DEC-005` remain `PENDING`). |
| `DEC-013` | UI Assets | Canonical UI Reference Directory Reconciliation (`UI_IMG/`) | `ACCEPTED` | Project Owner | Confirms `UI_IMG/` (`admin/`, `student/`) as canonical; removes `docs/ui-references/` path requirement from `DEC-011`. |

---

## 3. Confirmed Decisions

### `DEC-001` — Repository Baseline & `AI_MEMORY/` Directory Layout (`ACCEPTED`)
- **Date**: `2026-12-26`
- **Context**: `d:\learnhub` was initially empty. After user confirmation, `https://github.com/Princekrcoder/learnhub.git` was cloned and verified empty (`0` commits, `0` pre-existing files).
- **Decision**:
  1. Author the MAEOS v1.0 governance baseline in `d:\learnhub\AI_MEMORY\` directly from the Phase 01 specification, marking all unspecified technical and policy items `PENDING`.
  2. Nest `INSTRUCTIONS/`, `TEMPLATES/`, and `ARCHIVE/` inside `AI_MEMORY/` (`AI_MEMORY/INSTRUCTIONS/`, `AI_MEMORY/TEMPLATES/`, `AI_MEMORY/ARCHIVE/`).
  3. Preserve Phase 01 boundaries: no application code, no `PART-01` folder, and no commits prior to independent review.

### `DEC-011` — Two-Agent Architecture & ChatGPT Project Control Center Amendment (`ACCEPTED`)
- **Date**: `2026-12-26`
- **Context**: Phase 01 architecture amendment transitioning from a three-agent model to a two-agent execution model overseen by ChatGPT as Project Control Center.
- **Decision**:
  1. Only two active development agents operate in the repository: **Antigravity** (Frontend) and **Kiro** (Backend).
  2. **ChatGPT** serves as Project Control Center, architecture reviewer, independent technical reviewer, QA evaluator, and integration/phase approval authority. Approval requires actual recorded evidence; agent completion claims alone are never verification.
  3. **Codex is not used anywhere in this project** (`AI_MEMORY/INSTRUCTIONS/CODEX_RULES.md` deleted; `DEC-009` marked `DEPRECATED`).
  4. Every future `PART-XX/` folder contains **exactly two** role memory files: `ANTIGRAVITY.md` and `KIRO.md`.
  5. Adopted the **UI Image Reference Policy** in `GLOBAL_RULES.md` and `ANTIGRAVITY_RULES.md` *(initial path note superseded by `DEC-013` -> `UI_IMG/`)*.

### `DEC-012` — Production Engineering, Practical OOP & Security/Scalability Beyond OOP Policy (`ACCEPTED`)
- **Date**: `2026-12-26`
- **Context**: Phase 01 amendment (`P01-08`) ensuring LearnHub is engineered as a real-world, production-oriented education platform rather than a demo or academic project.
- **Decision**:
  1. Adopt all 10 Production Engineering Principles (`AI_MEMORY/GLOBAL_RULES.md` §12) from the design stage onward.
  2. Enforce Practical OOP & SOLID (`AI_MEMORY/GLOBAL_RULES.md` §13) across appropriate LearnHub modules while preferring composition over unnecessary inheritance, avoiding giant classes/speculative abstractions, and documenting justifications for significant abstractions.
  3. Prohibit introducing additional programming languages or frameworks merely to demonstrate OOP; frontend and backend technology choices remain `PENDING` under `DEC-004` and `DEC-005`.
  4. Explicitly mandate dedicated non-OOP security controls (auth/authz, input validation, secure sessions, rate limiting, secret hygiene, DB access controls, audit logging, OWASP defenses) and scalability controls (indexing/query optimization, caching, queues, stateless APIs where appropriate, connection pooling, horizontal scaling, load/stress testing) (`AI_MEMORY/GLOBAL_RULES.md` §14).

### `DEC-013` — Canonical UI Reference Directory Reconciliation (`ACCEPTED`)
- **Date**: `2026-12-26`
- **Context**: Project Owner placed the approved LearnHub UI design references in `UI_IMG/admin/` (`16` PNGs) and `UI_IMG/student/` (`22` PNGs) and confirmed `UI_IMG/` as canonical (`P01-09`).
- **Decision**:
  1. Declare `UI_IMG/` (`UI_IMG/admin/` and `UI_IMG/student/`) as the canonical and authoritative UI reference directory.
  2. Supersede the `docs/ui-references/` storage requirement in `DEC-011`; do NOT create `docs/ui-references/`.
  3. Preserve all existing PNG files untouched: do not move, rename, delete, modify, or duplicate any image in `UI_IMG/`.
  4. Maintain `UI_IMG/UI_REFERENCE_INDEX.md` cataloging every image (`NEEDS_IDENTIFICATION` where filename is ambiguous), and require Antigravity to inspect the relevant original image in `UI_IMG/` before implementing its corresponding page.

### `DEC-002` — Git Branching, Worktree Isolation & `main` Protection Policy (`ACCEPTED`)
- **Date**: `2026-12-27`
- **Authorization**: Ratified by Project Owner explicit authorization (`P01-GIT-GOVERNANCE-01`).
- **Decision**:
  1. `main` is the protected, stable branch. **No direct commits to `main` are permitted.**
  2. Each development agent (**Antigravity** and **Kiro**) works in an **isolated Git worktree and dedicated branch**.
  3. **Antigravity** owns frontend-related changes; **Kiro** owns backend-related changes.
  4. Shared documentation changes require clear single-task ownership.
  5. No agent may overwrite or discard another agent's uncommitted work.
  6. Branch naming convention:
     - `feat/<task-or-feature>`
     - `fix/<issue>`
     - `docs/<documentation-task>`
     - `chore/<maintenance-task>`
  7. The initial Phase 01 foundation must use a dedicated branch: **`chore/maeos-foundation`**.
  8. Preserve branch isolation and follow the documented integration procedures in `AI_MEMORY/GLOBAL_RULES.md` §6.

### `DEC-003` — Commit Permissions, Conventional Commits & Integration Approval Policy (`ACCEPTED`)
- **Date**: `2026-12-27`
- **Authorization**: Ratified by Project Owner explicit authorization (`P01-GIT-GOVERNANCE-01`).
- **Decision**:
  1. **Commit Permissions**: Both **Antigravity** and **Kiro** are authorized to commit their assigned and reviewed implementation work within their ownership boundaries.
  2. **Commit Message Format (Conventional Commits)**: Use `feat:`, `fix:`, `docs:`, `test:`, `refactor:`, or `chore:` (example: `docs: finalize MAEOS git governance policy`).
  3. **Pre-Commit Checklist**: Before every commit, check `git status`, review the complete diff, ensure only task-related files are included, run relevant validation and tests, and never stage unrelated files or secrets.
  4. **Post-Commit Checklist**: After every commit, verify commit success, record commit hash, verify branch name, verify working tree status, and include changed-file list and test evidence in the report.
  5. **Integration & Merge**: Agent commits do not automatically constitute merge approval. **ChatGPT (Project Control Center)** independently reviews changes; integration and merge into `main` require the agreed review and release approval; never bypass protected-branch rules. Following ChatGPT approval of `P01-06` and Owner acknowledgement of `HO-004`, initial Phase 01 foundation commit execution on `chore/maeos-foundation` remains tracked separately as pending execution (`NEXT-01A`).

---

## 4. Open `PENDING` Decisions (Action Required Before Dependent Phase 02+ Work)

### `DEC-004` — Frontend Architecture & Tech Stack (`PENDING`)
- **Question**: What framework, language/TS rules, styling system, routing library, API client pattern, and frontend test runners will Antigravity use?
- **Impact**: Blocks `PART-01` frontend scaffolding.

### `DEC-005` — Backend, Database & Authentication Architecture (`PENDING`)
- **Question**: What backend runtime/framework, API contract standard (REST/GraphQL/OpenAPI), database engine/ORM, and authentication/session mechanism will Kiro use?
- **Impact**: Blocks `PART-01` backend scaffolding.

### `DEC-006` — Hosting, Environments & CI/CD Pipeline (`PENDING`)
- **Question**: Where will LearnHub be hosted, what environments exist (`local`/`dev`/`staging`/`prod`), and what CI checks run automatically on PRs?
- **Impact**: Blocks automated merge checks and deployment planning.

### `DEC-007` — Secret Management & `.gitignore` Baseline (`PENDING`)
- **Question**: Which secret manager and `.env` convention will store runtime secrets, and when will the root `.gitignore` be ratified?
- **Impact**: Required before any runtime configuration or dependency installation.

### `DEC-008` — Quantitative QA & Performance Thresholds (`PENDING`)
- **Question**: What minimum test coverage, static analysis strictness, accessibility standard, and latency/performance budgets must Antigravity and Kiro meet for ChatGPT QA gate evaluation?
- **Impact**: Needed before ChatGPT Project Control Center applies quantitative `PASS`/`FAIL` SLA thresholds.

### `DEC-010` — Automated Read Tracking & Staleness Detection (`PENDING`)
- **Question**: How will future tooling automatically log file reads, compute file hashes/revisions, and flag stale `READ` states without manual self-reporting?
- **Default Until Resolved**: Manual `READ` logging only; no automated enforcement in Phase 01.

---

## 5. Retired / Deprecated Decisions

### `DEC-009` — Previously Proposed Codex Source-Edit Override & Test Scope (`DEPRECATED` — `[OBSOLETE]`)
- **Original Status**: `PENDING` (`Rev 1`)
- **Retired At**: `2026-12-26T21:45:00+05:30` (Phase 01 Two-Agent Amendment, `DEC-011`)
- **Reason**: `[OBSOLETE]` Codex is no longer used anywhere in this project. Independent technical review, QA evaluation, and phase approval are performed by **ChatGPT (Project Control Center)** without directly editing application source code.

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Initialized `DECISIONS.md` with `DEC-001` (`ACCEPTED`) and unresolved `DEC-002`..`DEC-010` (`PENDING`). |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Added `DEC-011` (`ACCEPTED`), marked `DEC-009` `DEPRECATED` (`[OBSOLETE]`), updated `DEC-002`/`DEC-003`/`DEC-008` for ChatGPT Control Center & `main` protection while keeping unrelated policies `PENDING`. |
| `3` | `2026-12-26T21:55:00+05:30` | Senior DX Engineer / Documentation Architect | Added `DEC-012` (`ACCEPTED`) for Production Engineering & Practical OOP Policy (`P01-08`) without altering unrelated `PENDING` decisions (`DEC-002`..`DEC-008`, `DEC-010`). |
| `4` | `2026-12-26T22:00:00+05:30` | Senior DX Engineer / Documentation Architect | Added `DEC-013` (`ACCEPTED`) reconciling canonical UI reference path to `UI_IMG/` (`P01-09`) and superseding `docs/ui-references/` path note in `DEC-011`. |
| `5` | `2026-12-27T09:15:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-01`) | Finalized `DEC-002` and `DEC-003` as `ACCEPTED` per Project Owner explicit authorization (`chore/maeos-foundation`, isolated worktrees, Conventional Commits, ChatGPT merge gate); left `DEC-004`..`DEC-008` and `DEC-010` `PENDING`. |
| `6` | `2026-12-27T09:25:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-02`) | Synchronized `DEC-003` §5 note so initial foundation commit on `chore/maeos-foundation` reflects approved `P01-06`, acknowledged `HO-004`, and separate queued execution (`NEXT-01A`); preserved all `ACCEPTED`/`PENDING`/`DEPRECATED` decision statuses. |
