# ChatGPT Independent Review Submission Template

> **Usage:** Copy this template when preparing a Phase/Part or governance task package under `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/` (and archive completed submissions under `AI_MEMORY/CHATGPT_REVIEW/HISTORY/<PHASE_OR_PART>/`).
> **Governance Baseline:** MAEOS Two-Agent Architecture (`Antigravity` Frontend + `Kiro` Backend; `ChatGPT` Project Control Center / Independent Technical Review & Integration Authority). Protected `main` policy (`DEC-002`, `DEC-003`): never commit directly to `main`; commit only reviewed/authorized work on the designated branch.

---

## 1. Submission Metadata

| Field | Value |
|---|---|
| **Task ID(s) Submitted** | `<TASK-ID>` |
| **Phase / Part** | `<Phase XX / PART-XX or Governance>` |
| **Submitting Agent** | `<Antigravity | Kiro | Joint (explicit split)>` |
| **Target Branch / Worktree** | `<feat/... | fix/... | docs/... | chore/...>` |
| **Submission Status** | `READY_FOR_CHATGPT_REVIEW` |
| **Requested Reviewer** | `ChatGPT (Project Control Center)` |
| **Original Source Paths Listed?** | `<YES / NO>` |

---

## 2. Objective & Scope

State the exact task objective, bounded scope, and what is explicitly **out of scope** (including any no-commit, no-merge, or no-code restrictions).

- **Objective:** `<Describe task goal>`
- **Scope Boundaries:** `<List strict boundaries and preserved baseline rules>`

---

## 3. Original Source Files vs. Copied Review Artifacts

Explicitly separate authoritative original repository files from verbatim copies or package-specific reports inside `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/`. Never edit original files to force consistency while packaging.

| Artifact Role | Original Source Path | Review Package Path | Status (`COPIED` / `GENERATED` / `NOT_FOUND`) | Size (Bytes) | Full 64-Character SHA-256 (`Source == Destination`) |
|---|---|---|---|---:|---|
| `<e.g., Audit Bundle>` | `<repo-relative/path>` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/<file>` | `<COPIED>` | `<bytes>` | `<sha256>` (`Match=<True/False>`) |
| `<e.g., Verification Script>` | `<path>` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/<script>` | `<COPIED>` | `<bytes>` | `<sha256>` (`Match=<True/False>`) |

- **Missing Source Files (`NOT_FOUND`):** `<List exact missing paths or "None">`

---

## 4. Changed Files Inventory

Record every file created, modified, deleted, or verified untouched for the submitted task(s).

### 4.1 Created / Modified Files
| Path | Action (`CREATED` / `MODIFIED` / `DELETED`) | Owner (`Antigravity` / `Kiro`) | Purpose |
|---|---|---|---|
| `<path>` | `<action>` | `<owner>` | `<summary>` |

### 4.2 Explicitly Preserved / Untouched Files
- Confirm whether protected assets (e.g., original `AI_MEMORY/` governance sources if packaging-only, `UI_IMG/` original PNGs, `main` branch, application source code) remain unmodified, with command evidence.

---

## 5. Verification Evidence

> **Rule:** `READ != REVIEWED != VERIFIED`. Do not claim `VERIFIED` or `DONE` without independent ChatGPT confirmation. Record exact commands executed **after the final edit** and paste verbatim outputs. If historical evidence is unavailable, mark it `NOT AVAILABLE`.

### 5.1 Automated / Scripted Checks
```powershell
# Exact command(s) executed:
<command>
```
```text
# Verbatim exit code & output:
<output>
```

### 5.2 Hash Integrity & Non-Modification Checks
- **SHA-256 Copy Match Count:** `<X/Y Match=True>`
- **Sensitive Content / Secret Scan:** `<Command run and result — never print actual secret values>`

---

## 6. Git & Remote Synchronization State

Record the exact local and remote Git state measured after package completion.

| Check | Command | Observed Result |
|---|---|---|
| Current Branch | `git branch --show-current` | `<branch>` |
| Local Commits (`HEAD`) | `git log --oneline -5` | `<commits or 0 commits>` |
| Working Tree | `git status --short` | `<summary + file counts>` |
| Staged / Unstaged Diff | `git diff --cached --stat` / `git diff --stat` | `<output>` |
| Configured Remote | `git remote -v` | `<sanitized remote URL>` |
| Remote Sync Check | `git ls-remote origin` | `<refs present or 0 refs; local vs remote delta>` |
| Package Presence on Remote | `N/A` / remote inspection | `<YES / NO with basis>` |

---

## 7. Unresolved Issues, Pending Decisions & Verification Limitations

List items that remain open, unverified locally, or out of scope for agent resolution:
- **Open Blockers:** `<None or list BLOCKER IDs>`
- **Pending Owner/Architecture Decisions:** `<List PENDING DEC-XXX items preserved unchanged>`
- **Missing / Unverified Evidence:** `<e.g., visual pixel inspection not yet performed, external CI not run>`

---

## 8. Requested ChatGPT Decision

Specify the exact decision(s) requested from ChatGPT (Project Control Center):
1. `<Review decision requested for Task ID(s)>`
2. `<Authorization requested next (e.g., branch creation / commit execution / merge gate / Part progression)>`

**Agent Verdict Declaration (Non-Authoritative):** `<READY_FOR_CHATGPT_REVIEW | NEEDS_CORRECTIONS>`
*(Final approval authority remains exclusively with ChatGPT.)*
