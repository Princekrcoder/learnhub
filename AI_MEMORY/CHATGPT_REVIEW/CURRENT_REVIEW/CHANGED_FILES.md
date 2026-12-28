# Changed Files & SHA-256 Copy Ledger (`AI_MEMORY/CHATGPT_REVIEW/`)

## 1. Authoritative Raw-Byte Integrity Ledger (`17` Immutable Source Snapshots)

> [!IMPORTANT]
> **Immutable Review Snapshot Policy:** The `17` files inside `CURRENT_REVIEW/SOURCE/` are **immutable review snapshots**, not a second editable governance source. Their raw bytes on disk (`UTF-8` without BOM, `LF`-only) are preserved across all Git checkouts by [SOURCE/.gitattributes](SOURCE/.gitattributes) (`* -text`). [VERIFICATION_SCRIPT.ps1](VERIFICATION_SCRIPT.ps1) validates the raw SHA-256 hashes of all `17` snapshots directly against this ledger table.

### 1.1 Canonical Source Snapshot Ledger (`Original == Local Snapshot == Git Blob == Clean-Clone Bytes`)

| # | Original Source Path (Relative to Repo Root) | Snapshot Destination Path (Inside Review Package) | Size (Bytes) | Full 64-Character Raw SHA-256 | Match |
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

---

## 2. Raw SHA-256 Integrity Correction Changes (`6` files touched; `31` total package files)

| File Path | Action | Summary of Change |
|---|---|---|
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/.gitattributes` | `CREATED` | Declared `* -text` for immutable source snapshots (`143` bytes, `SHA256=be895359904e8d982efe021b444dc996d2abf0d41a9c142ef6d6ef5569d79005`) so Git preserves exact raw bytes across checkouts |
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/VERIFICATION_SCRIPT.ps1` | `MODIFIED` | Upgraded to read snapshots as raw bytes, validate all `17` raw SHA-256 values against Section 1.1 above, report `RawByteEqual` separately from `NormTextEqual`, verify `SOURCE/.gitattributes`, and return non-zero on any failure (`17,609` bytes, `SHA256=9b62b5c63388e8578bd44868896baf44897872e1cbc17a558f817b353101e6bf`) |
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/VERIFICATION_REPORT.md` | `MODIFIED` | Documented root-cause investigation of `core.autocrlf=true` checkout mismatch on commit `0556d02`, added `.gitattributes` fix, separated Layer 1 raw-byte, Layer 2 normalized, and Layer 3 clean-clone verification |
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/CHANGED_FILES.md` | `MODIFIED` | Updated this ledger with exact `VERIFICATION_SCRIPT.ps1` and `SOURCE/.gitattributes` records (`31` total package files) |
| `AI_MEMORY/CHATGPT_REVIEW/README.md` | `MODIFIED` | Updated navigation with `31`-file count, three-layer verification model, and `SOURCE/.gitattributes` policy |
| `AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/GIT_STATUS.md` | `MODIFIED` | Updated review-package file count from `30` to `31` and documented the `SOURCE/.gitattributes` policy addition alongside historical commit records |

---

## 3. Prior Published Baselines (Preserved Untouched)

- **Commit `3f3438a3cdb07a1783d944c9bfd4722a87a821a7` (`P01-GITHUB-REVIEW-PUBLISH-01`):** Published `13` initial files (`PHASE_01_AUDIT_BUNDLE.md`, `UI_REFERENCE_INDEX.md`, `EVIDENCE/VER-P01-GIT-GOVERNANCE-01..04.md`, `VERIFICATION_SCRIPT.ps1`, `README.md`, `GIT_STATUS.md`, `CHANGED_FILES.md`, `VERIFICATION_REPORT.md`, `TEMPLATES/REVIEW_SUBMISSION_TEMPLATE.md`, `HISTORY/P01/.gitkeep`).
- **Commit `0556d02d163fdfd903defe235c17c4737354f13e` (`P01-CHATGPT-REVIEW-PACKAGE-02`):** Added all `17` canonical snapshots under `CURRENT_REVIEW/SOURCE/` (`30` total files), made `VERIFICATION_SCRIPT.ps1` `$PSScriptRoot`-portable, and switched local commit author email to GitHub noreply. Note: checked-out snapshots under `0556d02` exhibited LF->CRLF conversion on Windows (`core.autocrlf=true`) until `SOURCE/.gitattributes` was added in this correction.
- **Uncommitted Workspace Originals (`64` files):** Original `AI_MEMORY/` governance files (`18`), root bundle/verification docs (`7`), and `UI_IMG/` (`UI_REFERENCE_INDEX.md` + `38` original PNGs = `39`) remain untouched locally (`main` never created or modified).
