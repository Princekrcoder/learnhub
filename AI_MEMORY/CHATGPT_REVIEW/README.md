# ChatGPT Independent Review Package (`AI_MEMORY/CHATGPT_REVIEW/`)

## 1. Purpose of This Folder

`AI_MEMORY/CHATGPT_REVIEW/` provides a centralized, self-contained, and independently verifiable evidence package for **ChatGPT (Project Control Center)** to audit MAEOS Phase 01 deliverables directly from a clean GitHub checkout on branch `docs/p01-chatgpt-review-package`.

Under MAEOS Phase 01 governance (`Antigravity` Frontend + `Kiro` Backend + `ChatGPT` Project Control Center), agent self-reports (`READY_FOR_REVIEW`) do not grant completion (`VERIFIED` / `DONE`). All audit artifacts, raw-byte immutable canonical source snapshots, Git attribute byte-preservation rules, verification scripts, and SHA-256 ledgers are staged here for independent verification.

> [!IMPORTANT]
> **Canonical Source Governance Notice:** The `17` canonical documents inside [CURRENT_REVIEW/SOURCE/](CURRENT_REVIEW/SOURCE/) (and [SOURCE/.gitattributes](CURRENT_REVIEW/SOURCE/.gitattributes)) are **immutable review snapshots preserved strictly for independent verification**. They are **NOT** a second editable governance source. Authoritative editable governance documents remain `AI_MEMORY/` and `UI_IMG/UI_REFERENCE_INDEX.md` in the local workspace (currently untracked pending `NEXT-01A`).

---

## 2. Verification Model: Three Distinct Layers

1. **Layer 1 — Original-Source Raw-Byte Hash Verification:**
   [SOURCE/.gitattributes](CURRENT_REVIEW/SOURCE/.gitattributes) declares `* -text` so Git stores and checks out all `17` snapshots in exact raw bytes (`LF`, UTF-8 without BOM) across all platforms regardless of `core.autocrlf`. [VERIFICATION_SCRIPT.ps1](CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1) reads each snapshot as raw bytes (`FileStream`/`ReadAllBytes`) and verifies exact byte length and full 64-character SHA-256 against [CHANGED_FILES.md](CURRENT_REVIEW/CHANGED_FILES.md).
2. **Layer 2 — Snapshot-to-Bundle Normalized Content Verification:**
   Separately from raw-byte equality, [VERIFICATION_SCRIPT.ps1](CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1) decodes each snapshot (`UTF-8` strict), strips the single trailing EOL at the Markdown fence boundary, normalizes `CRLF`/`LF` line endings, and compares normalized text SHA-256 against the corresponding embedded block in [PHASE_01_AUDIT_BUNDLE.md](CURRENT_REVIEW/PHASE_01_AUDIT_BUNDLE.md), alongside heading numbering, missing/duplicate/unexpected block checks, and `Revision` metadata checks against [SOURCE/AI_MEMORY/MASTER.md](CURRENT_REVIEW/SOURCE/AI_MEMORY/MASTER.md).
3. **Layer 3 — GitHub Clean-Clone Execution Verification:**
   Verified against a fresh shallow GitHub clone of `docs/p01-chatgpt-review-package` executed from an unrelated working directory (`C:\Windows`), confirming all `17` raw hashes match on checkout (`exit code 0`) and confirming deliberate snapshot modification fails integrity validation (`exit code 1`).

---

## 3. How to Locate & Verify the Latest Review Package

- **GitHub Review Branch:** `docs/p01-chatgpt-review-package` (`origin`: `https://github.com/Princekrcoder/learnhub.git`)
- **Total Package File Count:** `31` files (`13` initial package files at `3f3438a` + `17` immutable canonical source snapshots at `0556d02` + `1` byte-preservation `.gitattributes` policy at `CURRENT_REVIEW/SOURCE/.gitattributes`)
- **Active Review Package (`CURRENT_REVIEW/`):** [CURRENT_REVIEW/](CURRENT_REVIEW/)
  - Package verification summary & entry point: [VERIFICATION_REPORT.md](CURRENT_REVIEW/VERIFICATION_REPORT.md)
  - Consolidated 17-document governance bundle: [PHASE_01_AUDIT_BUNDLE.md](CURRENT_REVIEW/PHASE_01_AUDIT_BUNDLE.md)
  - Immutable 17-document canonical source snapshots & Git policy: [CURRENT_REVIEW/SOURCE/](CURRENT_REVIEW/SOURCE/)
    - Byte-preservation Git policy: [CURRENT_REVIEW/SOURCE/.gitattributes](CURRENT_REVIEW/SOURCE/.gitattributes)
    - Core governance, instructions & templates (`16` files): [CURRENT_REVIEW/SOURCE/AI_MEMORY/](CURRENT_REVIEW/SOURCE/AI_MEMORY/)
    - Canonical UI reference inventory (`1` file): [CURRENT_REVIEW/SOURCE/UI_IMG/UI_REFERENCE_INDEX.md](CURRENT_REVIEW/SOURCE/UI_IMG/UI_REFERENCE_INDEX.md)
  - Portable raw-byte + normalized bundle verifier: [VERIFICATION_SCRIPT.ps1](CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1)
  - Authoritative UI reference inventory copy: [UI_REFERENCE_INDEX.md](CURRENT_REVIEW/UI_REFERENCE_INDEX.md)
  - Git & GitHub publication status snapshot: [GIT_STATUS.md](CURRENT_REVIEW/GIT_STATUS.md)
  - Changed-files & full SHA-256 ledger: [CHANGED_FILES.md](CURRENT_REVIEW/CHANGED_FILES.md)
  - Task-level verification reports:
    - [EVIDENCE/VER-P01-GIT-GOVERNANCE-01.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-01.md)
    - [EVIDENCE/VER-P01-GIT-GOVERNANCE-02.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-02.md)
    - [EVIDENCE/VER-P01-GIT-GOVERNANCE-03.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-03.md)
    - [EVIDENCE/VER-P01-GIT-GOVERNANCE-04.md](CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-04.md)
- **Archived Review Cycles:** [HISTORY/P01/](HISTORY/P01/) (reserved for archiving closed Phase 01 review snapshots)
- **Future Submission Template:** [TEMPLATES/REVIEW_SUBMISSION_TEMPLATE.md](TEMPLATES/REVIEW_SUBMISSION_TEMPLATE.md)

### Independent Clean-Checkout Verification Command
From any clean GitHub clone of `docs/p01-chatgpt-review-package` (run from any unrelated working directory):
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "<clean-clone-path>/AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1"
```
Expected result: `17/17 RAW & NORMALIZED EXACT MATCH` (`exit code 0`).

---

## 4. Revision Progression on `docs/p01-chatgpt-review-package`

1. **`P01-CHATGPT-REVIEW-PACKAGE-01` (`3f3438a3cdb07a1783d944c9bfd4722a87a821a7`):** Published initial `13`-file review package.
2. **`P01-CHATGPT-REVIEW-PACKAGE-02` (`0556d02d163fdfd903defe235c17c4737354f13e`):** Added the `17` canonical source snapshots under `SOURCE/` (`30` total files), made `VERIFICATION_SCRIPT.ps1` `$PSScriptRoot`-portable, and configured GitHub noreply commit metadata. *Known gap identified:* under Windows `core.autocrlf=true` with no `.gitattributes`, clean checkout expanded `LF` snapshots to `CRLF`, altering checked-out raw SHA-256 values while keeping normalized text hashes valid.
3. **Current Raw SHA-256 Integrity Correction:** Added [CURRENT_REVIEW/SOURCE/.gitattributes](CURRENT_REVIEW/SOURCE/.gitattributes) (`* -text`) so clean clones preserve original raw bytes across platforms (`31` total files), upgraded [VERIFICATION_SCRIPT.ps1](CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1) to validate raw SHA-256 hashes against [CHANGED_FILES.md](CURRENT_REVIEW/CHANGED_FILES.md) separately from normalized bundle text hashes, and updated package docs.
4. **Open / Unverified Phase 01 Governance Tasks (`Awaiting ChatGPT Verdict`):** `P01-GIT-GOVERNANCE-01`, `P01-GIT-GOVERNANCE-03`, `P01-GIT-GOVERNANCE-04`, `P01-01`–`P01-05`, `P01-07`–`P01-09` (`P01-GIT-GOVERNANCE-02` remains `CHANGES_REQUESTED`; `P01-06` is `DONE`; `NEXT-01A` remains `PENDING` on `chore/maeos-foundation`).

---

## 5. Preserved Gaps & Unverified Items

- Historical pre-amendment terminal logs (`P01-01`–`P01-09`) remain `NOT AVAILABLE`.
- `38` UI reference PNG visuals remain local untracked assets under `UI_IMG/admin/` (`16`) and `UI_IMG/student/` (`22`); not part of this docs-only review branch (`4` entries remain `NEEDS_IDENTIFICATION`).
- Pending architecture decisions `DEC-004` through `DEC-008` and `DEC-010` remain `PENDING`.
- Exact Gate 5 / Gate 6 approval timestamps remain omitted (`NOT FABRICATED`).
