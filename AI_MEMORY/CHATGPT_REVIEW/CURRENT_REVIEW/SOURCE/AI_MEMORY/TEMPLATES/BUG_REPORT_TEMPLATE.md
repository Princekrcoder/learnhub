# MAEOS v1.0 — Bug & Audit Defect Report Template (`BUG_REPORT_TEMPLATE.md`)

> **Protocol**: MAEOS v1.0  
> **Revision**: `2`  
> **Last Updated**: `2026-12-26T21:45:00+05:30`

---

## Usage
Used by **ChatGPT (Project Control Center)** during independent review/QA assessment or by **Antigravity** / **Kiro** when reporting bugs, regressions, security issues, or integration conflicts without silently modifying the other agent's files. Link `CRITICAL` or `HIGH` blocking bugs in `AI_MEMORY/BLOCKERS.md`.

---

```markdown
## Bug Report: `<BUG-XXX>` — `<Concise Defect Title>`

| Field | Value |
| :--- | :--- |
| **Bug ID** | `<BUG-XXX>` |
| **Severity** | `<CRITICAL | HIGH | MEDIUM | LOW>` |
| **Category** | `<FUNCTIONAL | REGRESSION | SECURITY | PERFORMANCE | UI | API | DATA | DOCS>` |
| **Status** | `<OPEN | TRIAGED | IN_PROGRESS | FIXED_PENDING_REVIEW | VERIFIED_CLOSED | WONT_FIX>` |
| **Reported By** | `<CHATGPT_CONTROL_CENTER | ANTIGRAVITY | KIRO | OWNER>` |
| **Assigned Owner** | `<ANTIGRAVITY | KIRO>` |
| **Part / Task** | `<PART-XX / TASK-ID>` |
| **Reported At** | `<YYYY-MM-DDTHH:MM:SS+TZ>` |

### 1. Affected Location & Target State
- **Files / Endpoints / Components**: `<exact paths or symbols>`
- **Commit / Working Tree Ref**: `<branch / SHA / uncommitted>`
- **Environment**: `<local / CI / staging / etc.>`

### 2. Reproduction Steps
1. `<Step 1>`
2. `<Step 2>`
3. `<Step 3>`

### 3. Expected vs Actual Behavior
- **Expected**: `<Requirement or contract reference>`
- **Actual**: `<Observed failure>`

### 4. Evidence
- **Command / Test Run**: `<Exact command>`
- **Observed Output / Log Snippet**: `<Sanitized output — NEVER include secrets or credentials>`

### 5. Root Cause (Completed by Assigned Owner)
- `<Diagnosis once investigated>`

### 6. Fix & Re-Verification Criteria
- **Required Fix**: `<What must change>`
- **Re-Verification Command(s)**: `<Commands/evidence owner must re-run for ChatGPT re-review>`
- **Verification Record**: `<VER-XXX once approved by ChatGPT>`
```

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Created `BUG_REPORT_TEMPLATE.md` for MAEOS v1.0. |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Updated `BUG_REPORT_TEMPLATE.md` for two-agent model and ChatGPT Project Control Center re-review flow. |
