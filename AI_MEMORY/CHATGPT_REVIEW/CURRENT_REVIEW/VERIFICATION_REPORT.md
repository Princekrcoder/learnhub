# Verification Report — Raw SHA-256 & Clean-Checkout Integrity Correction

| Field | Value |
|---|---|
| **Target Repository / Branch** | `Princekrcoder/learnhub` / `docs/p01-chatgpt-review-package` |
| **Prior Published Commits** | `3f3438a3cdb07a1783d944c9bfd4722a87a821a7` (`13` files) → `0556d02d163fdfd903defe235c17c4737354f13e` (`30` files) |
| **Package Location & Count** | `AI_MEMORY/CHATGPT_REVIEW/` (`31` total files after adding `CURRENT_REVIEW/SOURCE/.gitattributes`) |
| **Submitting Agent** | Antigravity |
| **Independent Reviewer** | ChatGPT (Project Control Center) |

---

## 1. Hash Discrepancy Root-Cause Investigation

During independent clean-clone testing of commit `0556d02d163fdfd903defe235c17c4737354f13e`, `SnapshotCanonSHA256` matched `BundleCanonSHA256` (`17/17`), whereas raw `SnapshotFileSHA256` on the checked-out Windows clone differed from the ledger raw hashes. Root-cause verification (`git ls-files --eol`, `git cat-file blob`, and raw byte inspection) established:

1. **Git Line-Ending Conversion Only (`LF` → `CRLF` on Checkout):** All `17` authoritative workspace files (`AI_MEMORY/...`, `UI_IMG/UI_REFERENCE_INDEX.md`), local `CURRENT_REVIEW/SOURCE/` copies, and Git objects stored in commit `0556d02` are **UTF-8 without BOM (`BOM=False`) with `LF`-only endings (`HasCR=False`)**, and all `17` Git blobs match the original source raw SHA-256 hashes identically (`ALL_17_ORIG_EQ_SNAP_EQ_GITBLOB=True`).
2. **Cause of Working-Tree Divergence:** Windows Git had `core.autocrlf = true` and `0` `.gitattributes` files (`attr/` unset). On `git clone` / `git checkout`, Git automatically converted `LF` → `CRLF` in the working copy of `0556d02` (for example, `MASTER.md` blob raw SHA-256 `42134d95...` became working-copy `080069f3...` with `TrailingEOL=CRLF`).
3. **Labeling Discipline:** Checked-out snapshots in commit `0556d02` were normalized-text equal but **not** raw-byte identical on Windows (`core.autocrlf=true`). With [SOURCE/.gitattributes](SOURCE/.gitattributes) (`* -text`), Git checks out exact stored raw bytes without conversion so both raw-byte and normalized checks succeed.

---

## 2. Explicit Git Attribute Byte-Preservation Policy

Created [CURRENT_REVIEW/SOURCE/.gitattributes](SOURCE/.gitattributes) (`143` bytes, `SHA256=be895359904e8d982efe021b444dc996d2abf0d41a9c142ef6d6ef5569d79005`):
```gitattributes
# Immutable Phase 01 canonical source snapshots.
# Preserve exact raw bytes on checkin and checkout regardless of core.autocrlf or OS.
* -text
```
`git ls-files --eol -- AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/` confirmed `i/lf w/lf attr/-text` recursively across all `17` immutable snapshots (`AI_MEMORY/`, `AI_MEMORY/INSTRUCTIONS/`, `AI_MEMORY/TEMPLATES/`, and `UI_IMG/`). Authoritative source documents were **not** modified.

---

## 3. Distinction Between the Three Verification Layers

### 3.1 Verification 1 — Original-Source Raw-Byte Hash Verification
- **What is checked:** [VERIFICATION_SCRIPT.ps1](VERIFICATION_SCRIPT.ps1) opens each of the `17` files under `CURRENT_REVIEW/SOURCE/` strictly read-only as raw bytes (`[byte[]]`), verifies no UTF-8 BOM, checks exact byte length (`ExpBytes`), computes the full 64-character SHA-256 directly from raw bytes, and asserts exact equality against the authoritative ledger in [CHANGED_FILES.md](CHANGED_FILES.md) (`RawByteEqual=True/False`).
- **Scope:** Authoritative originals in `d:\learnhub\` == local `CURRENT_REVIEW/SOURCE/` == `HEAD` Git blobs == checked-out `CURRENT_REVIEW/SOURCE/` bytes under `* -text` (`17/17` verified).

### 3.2 Verification 2 — Snapshot-to-Bundle Normalized Content Verification
- **What is checked:** Separately from raw-byte equality, [VERIFICATION_SCRIPT.ps1](VERIFICATION_SCRIPT.ps1) decodes each snapshot with strict UTF-8, strips the single trailing EOL (required by the `~~~~~~markdown` fence boundary), normalizes `CRLF`/`LF`, and verifies `Ordinal` string equality and canonical SHA-256 against Section 4 of [PHASE_01_AUDIT_BUNDLE.md](PHASE_01_AUDIT_BUNDLE.md) (`NormTextEqual=True/False`), plus `Revision` alignment against `SOURCE/AI_MEMORY/MASTER.md` and missing/duplicate/unexpected/ledger checks.
- **Why kept distinct:** `PHASE_01_AUDIT_BUNDLE.md` is a normal text bundle (containing mixed EOLs on disk and `CRLF`/`LF` conversions on checkout) and strips one trailing newline at Markdown code fences, whereas `SOURCE/` validates exact raw bytes of every canonical document independently.

### 3.3 Verification 3 — GitHub Clean-Clone Execution & Tamper Verification
- **What is checked after push:**
  1. Shallow clone of `docs/p01-chatgpt-review-package` from `origin` (`Princekrcoder/learnhub`) into a fresh temporary directory outside `d:\learnhub`.
  2. Execution of `VERIFICATION_SCRIPT.ps1` from an unrelated working directory (`C:\Windows`), confirming `17/17` raw SHA-256 ledger matches and `NormTextEqual=True` (`exit code 0`).
  3. Tamper test modifying one byte of a cloned snapshot in the temporary directory, confirming the verifier detects the raw hash mismatch (and/or normalized mismatch) and exits non-zero (`exit code 1`).
- *(Complete post-push clean-clone and tamper outputs are supplied verbatim in the task submission report after pushing the updated commit.)*

---

## 4. Synchronized GitHub Publication & Privacy Summary

- **Branch & Historical Baseline:** Branch `docs/p01-chatgpt-review-package` previously published `3f3438a` (`13` files) and `0556d02` (`30` files; `17` snapshots added). Adding `SOURCE/.gitattributes` brings the review package to **`31` files**.
- **`main` Branch Status:** `main` has **not** been created or modified locally or on `origin` (`git rev-parse --verify main` exits `128`).
- **Privacy & Integrity:** Commit `3f3438a` is not rewritten; commit `0556d02` and subsequent commits use `190056997+Princekrcoder@users.noreply.github.com`; private email addresses remain omitted.
