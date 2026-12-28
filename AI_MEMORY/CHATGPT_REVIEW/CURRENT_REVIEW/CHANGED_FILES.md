# Changed Files & SHA-256 Copy Ledger (`AI_MEMORY/CHATGPT_REVIEW/`)

## 1. `P01-CHATGPT-REVIEW-PACKAGE-02` Changes (`+17` Snapshots, `5` Updated Package Files)

> [!IMPORTANT]
> **Immutable Review Snapshot Policy:** The `17` files copied into `CURRENT_REVIEW/SOURCE/` are **immutable review snapshots** so [VERIFICATION_SCRIPT.ps1](VERIFICATION_SCRIPT.ps1) can verify [PHASE_01_AUDIT_BUNDLE.md](PHASE_01_AUDIT_BUNDLE.md) independently from a clean GitHub checkout. They are **not** a second editable governance source. Original repository governance files, `UI_IMG/` PNGs, and `main` remain untouched.

### 1.1 Added Immutable Canonical Source Snapshots (`17` files under `CURRENT_REVIEW/SOURCE/`)

Every file below was copied byte-for-byte via `[System.IO.File]::Copy(..., $true)` from the original workspace source and verified by exact byte size and full 64-character SHA-256 hash:

| # | Original Source Path (Relative to Repo Root) | Snapshot Destination Path (Inside Review Package) | Size (Bytes) | Full 64-Character SHA-256 (`Original == Snapshot`) | Match |
|---:|---|---|---:|---|---|
| 01 | `AI_MEMORY/MASTER.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/MASTER.md` | `10768` | `42134d95063607b2ba7774f8bbc5de17f8955d6a7b1432274254d79a1068c9e0` | `True` |
| 02 | `AI_MEMORY/GLOBAL_RULES.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/GLOBAL_RULES.md` | `29628` | `f20ea532ec06f04f4d0a3f6b86a328290981f1a7a633d6424067a4418fd409a9` | `True` |
| 03 | `AI_MEMORY/DECISIONS.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/DECISIONS.md` | `14507` | `e4fcfd72f7f3f57c44ad3b2c99191772690fafce6f26f816e94b4c443980a91f` | `True` |
| 04 | `AI_MEMORY/TASK_BOARD.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/TASK_BOARD.md` | `13704` | `85b26ca88c9de63fbeeee761266e325c18c0458e531c71fe8c23671380a851cc` | `True` |
| 05 | `AI_MEMORY/HANDOVER.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/HANDOVER.md` | `12056` | `01b338d45c6a2ffc2ea0154a68f8b6daef3468e7c11e36be71f4124a362fa56f` | `True` |
| 06 | `AI_MEMORY/BLOCKERS.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/BLOCKERS.md` | `4522` | `808ee166fd08d2d3f1aafa11b35d0dce367a2d071b46384d38c2f50205e843e8` | `True` |
| 07 | `AI_MEMORY/CHANGELOG.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/CHANGELOG.md` | `15913` | `82abed4b47247f5a0e4c67156e1b48e78e12ab5ddb79a644a58d2d746bd2d45c` | `True` |
| 08 | `AI_MEMORY/RELEASE_STATUS.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/RELEASE_STATUS.md` | `8280` | `74a4f1b959385ff3cb67108eecd4910eed676a11bbc2605414337dd206429b57` | `True` |
| 09 | `AI_MEMORY/ARCHITECTURE_INDEX.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/ARCHITECTURE_INDEX.md` | `8549` | `d1930dbb3d89e7c8ecd7498705fc5354d820c64a53af5c5fdadf6ae4486ff7c8` | `True` |
| 10 | `AI_MEMORY/INSTRUCTIONS/ANTIGRAVITY_RULES.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/INSTRUCTIONS/ANTIGRAVITY_RULES.md` | `10434` | `98c30062f94dd7f26d9db1e97588bef624d8ca7aaa42bc6a5d7f0e62fb84e075` | `True` |
| 11 | `AI_MEMORY/INSTRUCTIONS/KIRO_RULES.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/INSTRUCTIONS/KIRO_RULES.md` | `8840` | `d59a61cf0b6a371d2fd26913af32ac48ddba0595a9af1ac92cf32be160d13a3c` | `True` |
| 12 | `AI_MEMORY/TEMPLATES/PART_TEMPLATE.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/TEMPLATES/PART_TEMPLATE.md` | `7049` | `ff5624c577edc37749a63764deb55b9ba157cb4577cca5ab7f0527519b43cc0d` | `True` |
| 13 | `AI_MEMORY/TEMPLATES/TASK_TEMPLATE.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/TEMPLATES/TASK_TEMPLATE.md` | `2232` | `50a0276b426d36149192e8fc234cc7ac72fe472f688c63856f685f3adf0c01ff` | `True` |
| 14 | `AI_MEMORY/TEMPLATES/HANDOVER_TEMPLATE.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/TEMPLATES/HANDOVER_TEMPLATE.md` | `3271` | `8b6b431fb7e430890daa2fee17b04699d08146bb24ee06c99530a8dc362d5272` | `True` |
| 15 | `AI_MEMORY/TEMPLATES/BUG_REPORT_TEMPLATE.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/TEMPLATES/BUG_REPORT_TEMPLATE.md` | `2454` | `c583407e8f61a4d7658af028337d80726367742454ff8a366b0ccb48fb4aa96a` | `True` |
| 16 | `AI_MEMORY/TEMPLATES/VERIFICATION_TEMPLATE.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/AI_MEMORY/TEMPLATES/VERIFICATION_TEMPLATE.md` | `4245` | `bc168a7abe815599a7311aabf6d6992acb93544f50b4f262891c3f89740a08d4` | `True` |
| 17 | `UI_IMG/UI_REFERENCE_INDEX.md` | `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/UI_IMG/UI_REFERENCE_INDEX.md` | `7619` | `2cb9ce123e37e391ebe9d925dbfb6285a63364865228f858107086ee424dcf5a` | `True` |

### 1.2 Modified Files in `P01-CHATGPT-REVIEW-PACKAGE-02` (`5` files)

| File Path | Action | Summary of Change |
|---|---|---|
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1` | `MODIFIED` | Removed hard-coded `d:\learnhub`; derived `$currentReviewRoot`, `PHASE_01_AUDIT_BUNDLE.md`, and `SOURCE/` strictly from `$PSScriptRoot`; open files read-only; tracked `$unexpectedCount` cleanly; updated to `11,207` bytes (`SHA256=48a0dff229b4e6c9e685bf56248cb5a96923ccc56e78e8b33af04d3dfabc4c23`) |
| `AI_MEMORY/CHATGPT_REVIEW/README.md` | `MODIFIED` | Documented `CURRENT_REVIEW/SOURCE/` immutable snapshots, portable verification command, `30`-file total count, and GitHub review branch workflow |
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/GIT_STATUS.md` | `MODIFIED` | Separated historical pre-push baseline (`0` commits) from current post-push state (`docs/p01-chatgpt-review-package`, commit `3f3438a3cdb07a1783d944c9bfd4722a87a821a7`), documented `main` non-modification, and recorded public commit metadata privacy status |
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/VERIFICATION_REPORT.md` | `MODIFIED` | Recorded `17/17` immutable snapshot ledger, portable verifier output, GitHub post-push sync status, and privacy findings |
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/CHANGED_FILES.md` | `MODIFIED` | This ledger updated for `P01-CHATGPT-REVIEW-PACKAGE-02` (`30` total package files) |

---

## 2. Initial Package Baseline (`P01-CHATGPT-REVIEW-PACKAGE-01`, Commit `3f3438a3cdb07a1783d944c9bfd4722a87a821a7`)

The initial commit published `13` files on branch `docs/p01-chatgpt-review-package`:
- `6` verbatim copied files kept unchanged in `P01-CHATGPT-REVIEW-PACKAGE-02`:
  - `CURRENT_REVIEW/PHASE_01_AUDIT_BUNDLE.md` (`198,110` bytes, `SHA256=bc8d93325fc7e27823ddd783a1fa8bc92d54a78305c5d1ba2a2cc066528c290f`)
  - `CURRENT_REVIEW/UI_REFERENCE_INDEX.md` (`7,619` bytes, `SHA256=2cb9ce123e37e391ebe9d925dbfb6285a63364865228f858107086ee424dcf5a`)
  - `CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-01.md` (`11,486` bytes, `SHA256=f25352e48e87e873e08c2e08ea2ffc516ca1086ebf05e2c2ec7ce4f879e204ca`)
  - `CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-02.md` (`11,318` bytes, `SHA256=e9a105f4a746edb59dd010cf9d4f6e595c08414d5c37f3cfe33df94c9dbae223`)
  - `CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-03.md` (`18,898` bytes, `SHA256=bfd1d51fca49ef4bc9889ba011d9f61a56ef36988419ffd3fe47b1fac7bfee1a`)
  - `CURRENT_REVIEW/EVIDENCE/VER-P01-GIT-GOVERNANCE-04.md` (`54,167` bytes, `SHA256=e559df9cc3928d6b206706a3a9b0d26d0963d88e7bf81014ea1a9b6b79fe9f61`)
- `1` package script updated in `P01-CHATGPT-REVIEW-PACKAGE-02`: `CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1`
- `1` unchanged template (`TEMPLATES/REVIEW_SUBMISSION_TEMPLATE.md`) + `1` archive placeholder (`HISTORY/P01/.gitkeep`)
- `4` package docs updated in `P01-CHATGPT-REVIEW-PACKAGE-02`: `README.md`, `CURRENT_REVIEW/VERIFICATION_REPORT.md`, `CURRENT_REVIEW/GIT_STATUS.md`, `CURRENT_REVIEW/CHANGED_FILES.md`

---

## 3. Pre-Existing Untracked Workspace Files Preserved Uncommitted (`64` files)

All `64` original workspace files (`18` under `AI_MEMORY/`, `7` root `.md` bundle/VER files, and `39` under `UI_IMG/` including `UI_REFERENCE_INDEX.md` and `38` original PNGs) remain unmodified and untracked in the local workspace and were not merged into `main`.
