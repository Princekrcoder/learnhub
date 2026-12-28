# MAEOS v1.0 — Task Specification Template (`TASK_TEMPLATE.md`)

> **Protocol**: MAEOS v1.0  
> **Revision**: `3`  
> **Last Updated**: `2026-12-26T22:00:00+05:30`

---

## Usage
Copy this structure when creating a task on `AI_MEMORY/TASK_BOARD.md` or inside a future `PART-XX/` plan. Every development task has **one** primary owner (`ANTIGRAVITY` or `KIRO`), planned and approved by **ChatGPT (Project Control Center)**.

---

```markdown
### Task `<TASK-ID>`: `<Short Imperative Title>`

| Field | Value |
| :--- | :--- |
| **Task ID** | `<TASK-ID>` |
| **Part / Phase** | `<Phase XX / PART-XX>` |
| **Owner** | `<ANTIGRAVITY | KIRO>` |
| **Approval Authority** | `ChatGPT (Project Control Center)` |
| **Priority** | `<P0 | P1 | P2 | P3>` |
| **Status** | `<PENDING | IN_PROGRESS | BLOCKED | READY_FOR_REVIEW | REVIEWED | VERIFIED | DONE>` |
| **Depends On** | `<TASK-IDs or NONE>` |
| **Blocks** | `<TASK-IDs or NONE>` |
| **Related Decisions** | `<DEC-IDs from AI_MEMORY/DECISIONS.md>` |
| **UI Reference(s)** | `<UI_IMG/admin/... | UI_IMG/student/... or N/A>` |

#### Scope
- `<Specific deliverable 1>`
- `<Specific deliverable 2>`

#### Non-Scope (Explicit Boundaries)
- `<What must NOT be modified or expanded by this task>`

#### Acceptance Criteria
1. `<Observable, testable criterion 1>`
2. `<Observable, testable criterion 2>`

#### Required Verification Checks
- `<Tests / linting / build / contract / security checks required before VERIFIED>`

#### Linked Artifacts & Handovers
- Role Memory: `<PART-XX/<ANTIGRAVITY | KIRO>.md or N/A in Phase 01>`
- Handover: `<HO-ID>`
- Verification Record: `<VER-ID>`
```

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Created `TASK_TEMPLATE.md` for MAEOS v1.0. |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Restricted task ownership to `ANTIGRAVITY` and `KIRO`, added ChatGPT approval authority and UI reference field. |
| `3` | `2026-12-26T22:00:00+05:30` | Senior DX Engineer / Documentation Architect | Reconciled UI reference placeholder to canonical `UI_IMG/` (`P01-09` / `DEC-013`). |
