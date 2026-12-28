# MAEOS v1.0 — Verification Evidence Template (`VERIFICATION_TEMPLATE.md`)

> **Protocol**: MAEOS v1.0  
> **Revision**: `3`  
> **Last Updated**: `2026-12-27T09:15:00+05:30`

---

## Usage
Required before submitting any task, Part, or phase deliverable for **ChatGPT (Project Control Center)** independent review and approval.

**Strict Truthfulness & QA Gate Rules**:
- `READ` != `REVIEWED` != `VERIFIED`.
- **An agent's claim of completion is not equivalent to verification.** Agents must never declare a phase or commit approved themselves.
- Only classify findings as `PASS` for checks actually executed after the final edit with observed passing output.
- Failed mandatory checks block approval; disclose filtered runs, mocks, skipped tests, or unverified items as `WARNING` or `NOT VERIFIED`.

---

```markdown
## Verification Record: `<VER-XXX>`

| Field | Value |
| :--- | :--- |
| **Verification ID** | `<VER-XXX>` |
| **Target Scope** | `<Phase XX | PART-XX | TASK-ID>` |
| **Prepared By** | `<ANTIGRAVITY | KIRO | DX_ARCHITECT>` |
| **Review / Approval Authority** | `ChatGPT (Project Control Center)` |
| **Target Ref / State** | `<Branch / Commit SHA or Uncommitted Working Tree>` |
| **Branch Name (`DEC-002`)** | `<feat/... | fix/... | docs/... | chore/... | main (uncommitted)>` |
| **Commit Hash (`DEC-003`)** | `<SHA or UNCOMMITTED>` |
| **Working Tree Status** | `<CLEAN | UNCOMMITTED_CHANGES>` |
| **Timestamp** | `<YYYY-MM-DDTHH:MM:SS+TZ>` |
| **Submission Verdict** | `<APPROVED FOR CHATGPT REVIEW | NEEDS CORRECTIONS>` |
| **ChatGPT Control Center Decision** | `<PENDING | APPROVED | REJECTED>` |

### 1. Pre-Verification Read Confirmation (Manual Log)
- Confirmed target specs, `DECISIONS.md` (`Rev <N>`), and role memory files (`Rev <N>`) were manually read.

### 2. State Distinction Assessment
- **`READ`**: `<Yes/No — documents inspected>`
- **`REVIEWED`**: `<Pending ChatGPT Review / Completed by ChatGPT>`
- **`VERIFIED`**: `<Recorded execution evidence attached / Approved by ChatGPT>`

### 3. Findings & Checks Executed
> Classify every finding strictly as: `PASS`, `FAIL`, `WARNING`, or `NOT VERIFIED`.

| Check ID | Type (`BUILD` / `TYPECHECK` / `UNIT` / `INTEGRATION` / `REGRESSION` / `SECURITY` / `UI_REF` / `DOCS`) | Exact Command / Procedure | Scope & Caveats (Mocks/Filters) | Observed Output / Evidence | Classification (`PASS` / `FAIL` / `WARNING` / `NOT VERIFIED`) |
| :--- | :---: | :--- | :--- | :--- | :---: |
| `CHK-01` | `<TYPE>` | `<exact command or audit check>` | `<full vs subset>` | `<exact result / screenshot ref>` | `<CLASSIFICATION>` |

### 4. Boundary, Security, UI Reference & Documentation Audit
- **Role Boundary & Parallel Ownership Compliance**: `<PASS | FAIL | WARNING | NOT VERIFIED — details>`
- **Secrets / Security Hygiene**: `<PASS | FAIL | WARNING | NOT VERIFIED — details>`
- **UI Reference Fidelity & Screenshots (if Frontend)**: `<PASS | FAIL | WARNING | NOT VERIFIED | N/A — details>`
- **Memory & Revision Updates**: `<PASS | FAIL | WARNING | NOT VERIFIED — details>`

### 5. Findings, Defects & Residual Risks
- Linked Bug Reports: `<BUG-XXX or NONE>`
- Linked Blockers / Unresolved `PENDING` Decisions: `<BLK-XXX / DEC-XXX or NONE>`
- Residual Risks / Unchecked Areas: `<Explicit list or NONE>`

### 6. Sign-Off
- **Submitted By**: `<Role>` (`<Timestamp>`)
- **ChatGPT Control Center Decision**: `<PENDING | APPROVED | REJECTED>` (`<Timestamp>`)
```

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Created `VERIFICATION_TEMPLATE.md` enforcing `READ`/`REVIEWED`/`VERIFIED` evidence rigor. |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Updated `VERIFICATION_TEMPLATE.md` for two-agent + ChatGPT Project Control Center workflow, `PASS`/`FAIL`/`WARNING`/`NOT VERIFIED` classification, and `APPROVED FOR CHATGPT REVIEW` / `NEEDS CORRECTIONS` submission verdicts. |
| `3` | `2026-12-27T09:15:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-01`) | Added `Branch Name`, `Commit Hash`, and `Working Tree Status` fields to support `DEC-002` and `DEC-003` post-commit reporting. |
