# ChatGPT Independent Review Package (`AI_MEMORY/CHATGPT_REVIEW/`)

## 1. Purpose of This Folder

`AI_MEMORY/CHATGPT_REVIEW/` provides a centralized, self-contained, and independently verifiable evidence package for **ChatGPT (Project Control Center)** to audit MAEOS Phase 01 deliverables directly from a clean GitHub checkout on branch `docs/p01-chatgpt-review-package`.

Under MAEOS Phase 01 governance (`Antigravity` Frontend + `Kiro` Backend + `ChatGPT` Project Control Center), agent self-reports (`READY_FOR_REVIEW`) do not grant completion (`VERIFIED` / `DONE`). All audit artifacts, verbatim canonical source snapshots, verification scripts, and SHA-256 ledgers are staged here for independent verification.

> [!IMPORTANT]
> **Canonical Source Governance Notice:** The `17` files inside [CURRENT_REVIEW/SOURCE/](CURRENT_REVIEW/SOURCE/) are **immutable review snapshots copied byte-for-byte for independent verification only**. They are **NOT** a second editable governance source. Authoritative editable governance documents remain `AI_MEMORY/` and `UI_IMG/UI_REFERENCE_INDEX.md` in the main repository tree (currently untracked locally pending `NEXT-01A`).

---

## 2. How to Locate & Verify the Latest Review Package

- **GitHub Review Branch:** `docs/p01-chatgpt-review-package` (`origin`: `https://github.com/Princekrcoder/learnhub.git`)
- **Total Package File Count:** `30` files (`13` initial package files published in commit `3f3438a3cdb07a1783d944c9bfd4722a87a821a7` + `17` immutable canonical source snapshots added in `P01-CHATGPT-REVIEW-PACKAGE-02`)
- **Active Review Package (`CURRENT_REVIEW/`):** [CURRENT_REVIEW/](CURRENT_REVIEW/)
  - Package verification summary & entry point: [VERIFICATION_REPORT.md](CURRENT_REVIEW/VERIFICATION_REPORT.md)
  - Consolidated 17-document governance bundle: [PHASE_01_AUDIT_BUNDLE.md](CURRENT_REVIEW/PHASE_01_AUDIT_BUNDLE.md)
  - Immutable 17-document canonical source snapshots: [CURRENT_REVIEW/SOURCE/](CURRENT_REVIEW/SOURCE/)
    - Core governance & instructions & templates (`16` files): [CURRENT_REVIEW/SOURCE/AI_MEMORY/](CURRENT_REVIEW/SOURCE/AI_MEMORY/)
    - Canonical UI reference inventory (`1` file): [CURRENT_REVIEW/SOURCE/UI_IMG/UI_REFERENCE_INDEX.md](CURRENT_REVIEW/SOURCE/UI_IMG/UI_REFERENCE_INDEX.md)
  - Portable `$PSScriptRoot`-based 17-document integrity verifier: [VERIFICATION_SCRIPT.ps1](CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1)
  - Authoritative UI reference inventory copy: [UI_REFERENCE_INDEX.md](CURRENT_REVIEW/UI_REFERENCE_INDEX.md)
  - Git & GitHub publication status snapshot: [GIT_STATUS.md](CURRENT_REVIEW/GIT_STATUS.md)
  - Changed-files & SHA-256 copy ledger: [CHANGED_FILES.md](CURRENT_REVIEW/CHANGED_FILES.md)
  - Task-level verification reports:
    - [EVIDENCE/VER-P01-GIT-GOVERNANCE-01.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-01.md)
    - [EVIDENCE/VER-P01-GIT-GOVERNANCE-02.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-02.md)
    - [EVIDENCE/VER-P01-GIT-GOVERNANCE-03.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-03.md)
    - [EVIDENCE/VER-P01-GIT-GOVERNANCE-04.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-04.md)
- **Archived Review Cycles:** [HISTORY/P01/](HISTORY/P01/) (reserved for archiving closed Phase 01 review snapshots)
- **Future Submission Template:** [TEMPLATES/REVIEW_SUBMISSION_TEMPLATE.md](TEMPLATES/REVIEW_SUBMISSION_TEMPLATE.md)

### Independent Clean-Checkout Verification Command
From any clean checkout of `docs/p01-chatgpt-review-package` (independent of working directory or external files):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "<checkout-path>/AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1"
```
Expected result: `17/17 EXACT MATCH` (exit code `0`).

---

## 3. Tasks Currently Submitted for Review

1. **`P01-CHATGPT-REVIEW-PACKAGE-02` (Self-Contained GitHub Verifiability Fix):**
   Adds byte-for-byte immutable canonical snapshots of all `17` audited documents under [CURRENT_REVIEW/SOURCE/](CURRENT_REVIEW/SOURCE/), updates [VERIFICATION_SCRIPT.ps1](CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1) to derive all paths strictly from `$PSScriptRoot` (zero hard-coded `d:\learnhub` paths), updates GitHub post-push evidence in [GIT_STATUS.md](CURRENT_REVIEW/GIT_STATUS.md) and [VERIFICATION_REPORT.md](CURRENT_REVIEW/VERIFICATION_REPORT.md), and configures GitHub's noreply commit email for new commits.
2. **`P01-CHATGPT-REVIEW-PACKAGE-01` (Initial Review Package Assembly — Commit `3f3438a3cdb07a1783d944c9bfd4722a87a821a7`):**
   Established `AI_MEMORY/CHATGPT_REVIEW/` (`13` initial files) on `docs/p01-chatgpt-review-package`.
3. **Open / Unverified Phase 01 Governance Submissions (`Awaiting ChatGPT Verdict`):**
   - `P01-GIT-GOVERNANCE-01` (see [VER-P01-GIT-GOVERNANCE-01.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-01.md))
   - `P01-GIT-GOVERNANCE-02` (`CHANGES_REQUESTED` in `TASK_BOARD.md`; corrected by Governance-03 & Governance-04)
   - `P01-GIT-GOVERNANCE-03` (`READY_FOR_REVIEW` in `TASK_BOARD.md`)
   - `P01-GIT-GOVERNANCE-04` (`READY_FOR_REVIEW` in `TASK_BOARD.md`)
   - Core Phase 01 foundation & policy tasks (`P01-01`–`P01-05`, `P01-07`–`P01-09` remain `READY_FOR_REVIEW`; `P01-06` technical review is `DONE`; initial foundation commit `NEXT-01A` remains `PENDING` ChatGPT authorization on branch `chore/maeos-foundation`).

---

## 4. Original Source Locations vs. Immutable Review Snapshots vs. Package Docs

### 4.1 Immutable Canonical Source Snapshots (`17` files — `Source SHA-256 == Snapshot SHA-256`)

All `17` canonical governance, instruction, template, and UI-index documents under [CURRENT_REVIEW/SOURCE/](CURRENT_REVIEW/SOURCE/) mirror their exact pre-commit originals in the local workspace (`AI_MEMORY/...` and `UI_IMG/UI_REFERENCE_INDEX.md`). See [CHANGED_FILES.md](CURRENT_REVIEW/CHANGED_FILES.md) for the complete `17`-file byte-size and 64-character SHA-256 ledger.

### 4.2 Verbatim Copied Package Evidence (`6` unmodified copies + `1` portable script)

| Review Package File | Origin |
|---|---|
| [CURRENT_REVIEW/PHASE_01_AUDIT_BUNDLE.md](CURRENT_REVIEW/PHASE_01_AUDIT_BUNDLE.md) | Byte-for-byte copy of root `PHASE_01_AUDIT_BUNDLE.md` |
| [CURRENT_REVIEW/UI_REFERENCE_INDEX.md](CURRENT_REVIEW/UI_REFERENCE_INDEX.md) | Byte-for-byte copy of `UI_IMG/UI_REFERENCE_INDEX.md` |
| [CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1](CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1) | Updated in `P01-CHATGPT-REVIEW-PACKAGE-02` to use `$PSScriptRoot` and `CURRENT_REVIEW/SOURCE/` |
| [CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-01.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-01.md) | Byte-for-byte copy of root `VER-P01-GIT-GOVERNANCE-01.md` |
| [CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-02.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-02.md) | Byte-for-byte copy of root `VER-P01-GIT-GOVERNANCE-02.md` |
| [CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-03.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-03.md) | Byte-for-byte copy of root `VER-P01-GIT-GOVERNANCE-03.md` |
| [CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-04.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-04.md) | Byte-for-byte copy of root `VER-P01-GIT-GOVERNANCE-04.md` |

### 4.3 Package-Authored Metadata & Reports (`6` files)

- `README.md` (this guide, updated in `P01-CHATGPT-REVIEW-PACKAGE-02`)
- `TEMPLATES/REVIEW_SUBMISSION_TEMPLATE.md`
- `CURRENT_REVIEW/VERIFICATION_REPORT.md` (updated in `P01-CHATGPT-REVIEW-PACKAGE-02`)
- `CURRENT_REVIEW/GIT_STATUS.md` (updated in `P01-CHATGPT-REVIEW-PACKAGE-02`)
- `CURRENT_REVIEW/CHANGED_FILES.md` (updated in `P01-CHATGPT-REVIEW-PACKAGE-02`)
- `HISTORY/P01/.gitkeep`

---

## 5. Preserved Gaps & Unverified Items

- **Pending Independent ChatGPT Verification:** `P01-GIT-GOVERNANCE-01`, `P01-GIT-GOVERNANCE-03`, `P01-GIT-GOVERNANCE-04`, `P01-01`–`P01-05`, `P01-07`–`P01-09`, and this package remain awaiting ChatGPT verdict (`P01-GIT-GOVERNANCE-02` remains `CHANGES_REQUESTED`).
- **Pre-amendment terminal logs (`P01-01`–`P01-09`):** Historical execution transcripts remain `NOT AVAILABLE`; package contents are verified instead by [VERIFICATION_SCRIPT.ps1](CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1).
- **`38` UI reference PNG visuals:** Preserved untouched locally under `UI_IMG/admin/` (`16`) and `UI_IMG/student/` (`22`); not part of this docs-only review branch (`4` entries remain `NEEDS_IDENTIFICATION` in `UI_REFERENCE_INDEX.md`).
- **Pending architecture decisions:** `DEC-004` through `DEC-008` and `DEC-010` remain `PENDING`.
- **Omitted Gate 5 / Gate 6 timestamps:** Exact approval timestamps remain intentionally omitted (`NOT FABRICATED`).
