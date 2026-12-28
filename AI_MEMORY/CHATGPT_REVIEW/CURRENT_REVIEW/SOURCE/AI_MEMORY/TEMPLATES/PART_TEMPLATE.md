# MAEOS v1.0 — Part & Role Memory Template (`PART_TEMPLATE.md`)

> **Protocol**: MAEOS v1.0  
> **Revision**: `4`  
> **Last Updated**: `2026-12-26T22:35:00+05:30`  
> **Important**: **Do NOT create `PART-01/` or any Part folder during Phase 01.** This template is the blueprint for Phase 02+ Part initialization.

---

## 1. Standard Future Part Directory Blueprint

When a Part is authorized in a future phase, create:

```text
PART-XX/                    # e.g., PART-01 (exact root placement PENDING if nested vs root)
├── ANTIGRAVITY.md          # Frontend agent memory for PART-XX
└── KIRO.md                 # Backend agent memory for PART-XX
```

> **Note**: Exact Part directory root placement (repo root vs under `AI_MEMORY/`) and optional Part spec file naming remain **`PENDING`** until Phase 02 kickoff. Every Part MUST contain **exactly two** agent-specific memory files (`ANTIGRAVITY.md` and `KIRO.md`) using the 13-section schema below.

---

## 2. State Definitions & Read-Tracking Rule

- **`READ`**: File manually inspected at a specific revision and logged in the **Read Tracker**. *Manual only in MAEOS v1.0; automatic capture requires future tooling (`DEC-010`: `PENDING`).*
- **`REVIEWED`**: Independently inspected by **ChatGPT (Project Control Center)** against specs, architecture, and rules without substituting for runtime execution evidence.
- **`VERIFIED`**: Backed by reproducible execution evidence (tests, builds, API/integration/security checks, screenshots where applicable) and approved by ChatGPT (Project Control Center) via `AI_MEMORY/TEMPLATES/VERIFICATION_TEMPLATE.md`.

---

## 3. Standard Role Memory File Schema (`ANTIGRAVITY.md` / `KIRO.md`)

Copy the template block below verbatim when initializing `ANTIGRAVITY.md` or `KIRO.md` inside a future `PART-XX/` folder:

````markdown
# PART-XX — <ROLE_NAME> Memory (`<ROLE_FILE>.md`)

> **Part**: `PART-XX` — `<Part Title>`
> **Role**: `<ANTIGRAVITY | KIRO>`
> **Protocol**: MAEOS v1.0

---

## 1. Live Status
- **Workflow State**: `<PENDING | IN_PROGRESS | BLOCKED | READY_FOR_REVIEW | REVIEWED | VERIFIED | DONE>`
- **Current Gate**: `<Phase / Gate Name>`
- **Verification State**: `READ: <Yes/No>` | `REVIEWED: <Yes/No>` | `VERIFIED: <Yes/No>`
- **Active Owner**: `<ANTIGRAVITY | KIRO>`

## 2. Revision Number
- **Revision**: `1`
- **Last Updated**: `<YYYY-MM-DDTHH:MM:SS+TZ>`
- **Updated By**: `<ANTIGRAVITY | KIRO>`

## 3. Read Tracker
> **Manual Tracking Notice**: MAEOS v1.0 read tracking is manual. Do NOT claim reads are automatically tracked. Automatic read capture, content hashing, and staleness enforcement require future tooling (`DEC-010`: `PENDING`).  
> **Illustrative Placeholders Only**: Replace `<CURRENT_REVISION>` below with the actual integer revision observed when reading each file.

| Document / File Path | Revision Read | Reader Role | Read Timestamp | State (`READ` / `STALE`) | Notes |
| :--- | :---: | :--- | :--- | :---: | :--- |
| `AI_MEMORY/MASTER.md` | `<CURRENT_REVISION>` | `<ANTIGRAVITY | KIRO>` | `<ISO-8601>` | `READ` | Mandatory baseline |
| `AI_MEMORY/GLOBAL_RULES.md` | `<CURRENT_REVISION>` | `<ANTIGRAVITY | KIRO>` | `<ISO-8601>` | `READ` | Mandatory baseline |
| `AI_MEMORY/INSTRUCTIONS/<ROLE>_RULES.md` | `<CURRENT_REVISION>` | `<ANTIGRAVITY | KIRO>` | `<ISO-8601>` | `READ` | Role rules |

## 4. Last Session
- **Session Timestamp**: `<ISO-8601 or NONE>`
- **Summary**: `<Concise summary of previous session outcome>`
- **Ending State**: `<Where work stopped and why>`

## 5. Current Work
- **Active Task ID(s)**: `<TASK-ID or NONE>`
- **Focus**: `<Current implementation or contract focus>`
- **UI Reference Links (Antigravity)**: `<UI_IMG/admin/... | UI_IMG/student/... or NONE / N/A for Backend>`
- **Scope Notes**: `<Bounded scope and explicit non-scope>`

## 6. Completed Work
- `<Date / Task ID>`: `<Completed item with reference to evidence or artifact>`

## 7. Modified Files
| File Path | Action (`CREATED` / `MODIFIED` / `DELETED`) | Purpose | Revision / Status |
| :--- | :---: | :--- | :--- |
| `<path/to/file>` | `<ACTION>` | `<Why changed>` | `<Working tree / Commit>` |

## 8. Dependencies
| Dependency ID | Direction (`UPSTREAM` / `DOWNSTREAM`) | Owner | Required Artifact / State | Status |
| :--- | :---: | :--- | :--- | :---: |
| `<DEP-ID>` | `<UPSTREAM/DOWNSTREAM>` | `<ANTIGRAVITY | KIRO>` | `<Contract / Schema / Task>` | `<PENDING / SATISFIED / BLOCKED>` |

## 9. Blockers
| Blocker ID | Severity | Status | Description | Escalation / Owner |
| :--- | :---: | :---: | :--- | :--- |
| `<BLK-ID or NONE>` | `<LOW/MEDIUM/HIGH/CRITICAL>` | `<OPEN/RESOLVED>` | `<Details>` | `<ANTIGRAVITY / KIRO / CHATGPT_CONTROL_CENTER>` |

## 10. Next Actions
1. `<Ordered next step 1>`
2. `<Ordered next step 2>`

## 11. Verification Evidence
> Must distinguish `READ` (inspected), `REVIEWED` (ChatGPT independent review), and `VERIFIED` (executed evidence evaluated and approved by ChatGPT). Never report unrun or extrapolated checks as passing.

| Check / Evidence ID | Type (`BUILD` / `TYPECHECK` / `UNIT` / `INTEGRATION` / `SECURITY` / `SCREENSHOT`) | Command / Procedure | Scope & Conditions | Observed Result | State (`PASS` / `FAIL` / `WARNING` / `NOT VERIFIED`) |
| :--- | :---: | :--- | :--- | :--- | :---: |
| `<EV-01>` | `<TYPE>` | `<Exact command or screenshot ref>` | `<Exact scope / mocked vs real>` | `<Exact counts/output>` | `<STATE>` |

## 12. Handover
- **Handover ID**: `<HO-ID or NONE>`
- **Target Role**: `<ANTIGRAVITY | KIRO | CHATGPT_CONTROL_CENTER | OWNER>`
- **Acknowledgement Status**: `<PENDING_ACK | ACKNOWLEDGED | N/A>`
- **Summary for Next Role**: `<Exact context, open risks, UI visual diffs (if any), and mandatory reads>`
- **Acknowledged By / At**: `<PENDING or Role @ Timestamp>`

## 13. Change History
| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `<ISO-8601>` | `<ANTIGRAVITY | KIRO>` | Initialized `PART-XX/<ROLE_FILE>.md` from `PART_TEMPLATE.md` (`<TEMPLATE_REVISION>`). |
````

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Created `PART_TEMPLATE.md` defining future Part layout and 13-section standard role memory format. |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Updated `PART_TEMPLATE.md` to two-agent blueprint (`ANTIGRAVITY.md` and `KIRO.md` only), added UI reference linking field, and aligned verification states to ChatGPT Project Control Center workflow. |
| `3` | `2026-12-26T22:00:00+05:30` | Senior DX Engineer / Documentation Architect | Reconciled UI reference placeholder to canonical `UI_IMG/` (`P01-09` / `DEC-013`). |
| `4` | `2026-12-26T22:35:00+05:30` | Senior DX Engineer / Documentation Architect | `AUD-04` (`P01-AUDIT-FIX-01`): replaced hardcoded `Rev 2` examples with `<CURRENT_REVISION>` / `<TEMPLATE_REVISION>` illustrative placeholders while preserving the 2-agent 13-section schema. |
