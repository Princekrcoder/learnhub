# MAEOS v1.0 — Architecture Index (`ARCHITECTURE_INDEX.md`)

> **Protocol**: MAEOS v1.0  
> **Revision**: `6`  
> **Last Updated**: `2026-12-27T09:25:00+05:30`

---

## 1. Repository Topology (Current State: Phase 01)

```text
d:\learnhub\
├── .git\                              # Remote: https://github.com/Princekrcoder/learnhub.git (0 commits)
├── UI_IMG\                            # Canonical & authoritative UI reference directory (DEC-013)
│   ├── UI_REFERENCE_INDEX.md          # Inventory of all 38 approved UI PNG references
│   ├── admin\                         # 16 Admin UI reference PNGs (read-only, untouched)
│   └── student\                       # 22 Student UI reference PNGs (read-only, untouched)
└── AI_MEMORY\                         # MAEOS v1.0 operating system & governance foundation
    ├── MASTER.md                      # Canonical entry point & read order
    ├── GLOBAL_RULES.md                # Master engineering rules, UI ref, production & OOP policies
    ├── TASK_BOARD.md                  # Live task tracking & dependencies
    ├── HANDOVER.md                    # Cross-session/role handover log
    ├── BLOCKERS.md                    # Active & resolved blockers
    ├── CHANGELOG.md                   # Chronological change ledger
    ├── DECISIONS.md                   # Confirmed & PENDING decision register
    ├── RELEASE_STATUS.md              # Phase & release gate status
    ├── ARCHITECTURE_INDEX.md          # This index
    ├── INSTRUCTIONS\                  # Role-specific rules (Antigravity, Kiro)
    ├── TEMPLATES\                     # Standardized Part (2-agent), Task, Handover, Bug, Verification templates
    └── ARCHIVE\                       # Completed Parts ledger & historical logs
```

> **Canonical UI Reference Rule (`DEC-013`)**: `UI_IMG/` (`UI_IMG/admin/` and `UI_IMG/student/`) is the canonical UI reference directory. **Do not create `docs/ui-references/`**, and do not move, rename, delete, modify, or duplicate original PNG files in `UI_IMG/`.

> **Git Topology & Branching Rule (`DEC-002` / `DEC-003` — `ACCEPTED`)**: `main` is the protected, stable branch (no direct commits to `main`). Antigravity (frontend) and Kiro (backend) operate in isolated Git worktrees on dedicated branches (`feat/<task-or-feature>`, `fix/<issue>`, `docs/<documentation-task>`, `chore/<maintenance-task>`). Following ChatGPT approval of `P01-06` and Owner acknowledgement of `HO-004`, executing the initial Phase 01 foundation commit is assigned to **`chore/maeos-foundation`** as a separate queued pending execution step (`NEXT-01A`).

---

## 2. Planned System Layers (Not Implemented in Phase 01)

> All application paths, frameworks, and architectural components below remain **`PENDING`** until the queued initial foundation commit on `chore/maeos-foundation` (`NEXT-01A`) completes and `DEC-004` through `DEC-007` are resolved.

| Layer | Owning Role | Current Status | Concrete Path | Stack / Notes |
| :--- | :--- | :---: | :--- | :--- |
| **Governance & Memory (`AI_MEMORY/`)** | All Roles (per rules) | `APPROVED_PENDING_INITIAL_COMMIT` | `AI_MEMORY/` | MAEOS v1.0 Markdown documentation |
| **Frontend Application** | **Antigravity** | `NOT_STARTED` | `PENDING` | `PENDING` (`DEC-004`) |
| **Backend API & Domain Services** | **Kiro** | `NOT_STARTED` | `PENDING` | `PENDING` (`DEC-005`) |
| **Database & Migrations** | **Kiro** | `NOT_STARTED` | `PENDING` | `PENDING` (`DEC-005`) |
| **Authentication & Authorization** | **Kiro** (UI integration: Antigravity) | `NOT_STARTED` | `PENDING` | `PENDING` (`DEC-005`) |
| **QA Evaluation & Gate Approval** | **ChatGPT (Project Control Center)** over **Antigravity** / **Kiro** test evidence | `ACTIVE_GOVERNANCE` | `AI_MEMORY/TEMPLATES/` | Quantitative SLAs `PENDING` (`DEC-008`, `DEC-011`) |
| **UI Reference Assets** | **Project Owner** (authored) / **Antigravity** (read-only ref) | `POPULATED_CANONICAL` | `UI_IMG/` (`admin/`, `student/`, `UI_REFERENCE_INDEX.md`) | 38 PNGs (16 admin, 22 student); read-only canonical references (`DEC-013`) |
| **CI/CD & Infrastructure** | `PENDING` | `NOT_STARTED` | `PENDING` | `PENDING` (`DEC-006`, `DEC-007`) |
| **Execution Parts (`PART-01+`)** | **Antigravity** + **Kiro** (2 files/Part) | `NOT_CREATED` | `PENDING` | Intentionally omitted in Phase 01 |

---

## 3. Production Domain Modules (Design Baseline — Not Yet Implemented)

Per `AI_MEMORY/GLOBAL_RULES.md` Sections 12–14 and `DEC-012`, future LearnHub implementation must apply production engineering principles and practical OOP/SOLID (using only the ratified `DEC-004`/`DEC-005` stack) across core modules including:

| Domain Module | Primary Owner | Key Architectural / OOP Pattern Candidates | Status |
| :--- | :--- | :--- | :---: |
| **Authentication & Session Management** | **Kiro** (UI integration: **Antigravity**) | Encapsulated session/token lifecycle, fail-closed guards, rate limiting | `NOT_STARTED` (`DEC-005`) |
| **User & Role Management** | **Kiro** (UI: **Antigravity**) | RBAC/permission boundaries, audit logging | `NOT_STARTED` (`DEC-005`) |
| **Question Bank** | **Kiro** (Admin UI: **Antigravity**) | Clean service/repository separation, indexing & pagination | `NOT_STARTED` (`DEC-005`) |
| **Mock Test Generation** | **Kiro** | Composition / strategy / builder assembly | `NOT_STARTED` (`DEC-005`) |
| **Assessment Engine** | **Kiro** (Test UI: **Antigravity**) | Cohesive attempt state machine & transactional integrity | `NOT_STARTED` (`DEC-005`) |
| **Question Evaluation** | **Kiro** | Polymorphic evaluator strategy per question type | `NOT_STARTED` (`DEC-005`) |
| **Notification Services** | **Kiro** (UI Center: **Antigravity**) | Channel adapter abstraction & queue dispatch | `NOT_STARTED` (`DEC-005`) |
| **File & Object Storage** | **Kiro** | Storage adapter boundary decoupled from domain logic | `NOT_STARTED` (`DEC-005`) |
| **Background Jobs** | **Kiro** | Command/handler workers, retries, idempotency | `NOT_STARTED` (`DEC-005`) |

---

## 4. Cross-Layer Contract Registry

*No API contracts, database schemas, event schemas, or UI design tokens exist in Phase 01.*

| Contract ID | Producer | Consumer | Format | Location | Status |
| :--- | :--- | :--- | :--- | :--- | :---: |
| `—` | `—` | `—` | `—` | `—` | `PENDING` (Phase 02+) |

---

## 5. Reference Governance Documents

- Operating Entry Point: `AI_MEMORY/MASTER.md`
- Master Engineering Rules (incl. Git Governance §6, UI Policy §11, Production Engineering & Practical OOP Policy §12–§14): `AI_MEMORY/GLOBAL_RULES.md`
- Decisions Register (incl. `DEC-002` & `DEC-003` `ACCEPTED`): `AI_MEMORY/DECISIONS.md`
- Role Rules: `AI_MEMORY/INSTRUCTIONS/ANTIGRAVITY_RULES.md`, `AI_MEMORY/INSTRUCTIONS/KIRO_RULES.md`
- Role Memory Schema (`13` Sections, `2` Agent Files/Part): `AI_MEMORY/TEMPLATES/PART_TEMPLATE.md`
- Canonical UI Reference Inventory: `UI_IMG/UI_REFERENCE_INDEX.md`

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Created `ARCHITECTURE_INDEX.md` reflecting Phase 01 `AI_MEMORY/` topology and `PENDING` app layers. |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Applied Two-Agent Amendment (`DEC-011`): removed obsolete third-role reference, reflected ChatGPT QA oversight, and noted `docs/ui-references/` absence. |
| `3` | `2026-12-26T21:55:00+05:30` | Senior DX Engineer / Documentation Architect | Added Section 3 Production Domain Modules baseline (`DEC-012` / `P01-08`) and recorded observed `UI_IMG/` directory presence in repository topology. |
| `4` | `2026-12-26T22:00:00+05:30` | Senior DX Engineer / Documentation Architect | Reconciled `UI_IMG/` as canonical UI reference directory (`P01-09` / `DEC-013`), removed `docs/ui-references/` expectation, and indexed `UI_IMG/UI_REFERENCE_INDEX.md`. |
| `5` | `2026-12-27T09:15:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-01`) | Added Git Topology & Branching Rule (`DEC-002`/`DEC-003` isolated worktrees, protected `main`, `chore/maeos-foundation`). |
| `6` | `2026-12-27T09:25:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-02`) | Synchronized Phase 01 status (`APPROVED_PENDING_INITIAL_COMMIT`) and separated initial commit execution (`chore/maeos-foundation` / `NEXT-01A`) following `P01-06` approval and `HO-004` acknowledgement. |
