# MAEOS v1.0 — Global Engineering Rules (`GLOBAL_RULES.md`)

> **Protocol**: MAEOS v1.0  
> **Status**: `APPROVED_PENDING_INITIAL_COMMIT` (Phase 01 Foundation + Amendments; `P01-06` `APPROVED`, `HO-004` `ACKNOWLEDGED`, `DEC-002`/`003` `ACCEPTED`)  
> **Revision**: `9`  
> **Last Updated**: `2026-12-27T09:55:00+05:30`  
> **Scope**: Mandatory rules for all agents and contributors in LearnHub

---

## 1. Agent Responsibilities and Boundaries

MAEOS v1.0 operates with **two active engineering agents** overseen by **ChatGPT as Project Control Center**:

1. **Antigravity — Frontend Engineer**:
   - Owns frontend architecture, UI/UX implementation, pages, routes and components, responsive layouts, state management, backend API integration, frontend validation and testing, build and type checking, screenshots and implementation evidence, and updating `PART-XX/ANTIGRAVITY.md`.
   - Must NOT modify backend application files, database schemas/migrations, or server-side auth enforcement.
2. **Kiro — Backend Engineer**:
   - Owns backend architecture, API design and implementation, database schema and migrations, authentication and authorization, business logic and validation, backend security, backend unit and integration testing, API documentation and contracts, and updating `PART-XX/KIRO.md`.
   - Must NOT modify frontend UI, components, client routing, or frontend state code.
3. **ChatGPT — Project Control Center**:
   - Owns project architecture and technical decisions, Part planning and task assignment, dependency and integration coordination, reviewing Antigravity and Kiro reports, independent technical review of implementation evidence, QA assessment and release-gate approval, identifying security/performance/reliability issues, checking whether OOP is meaningful vs over-engineered, identifying design smells and architectural risks, and approving or rejecting task/phase completion.
   - ChatGPT approval MUST be based on actual recorded evidence. An agent's claim of completion is never equivalent to verification.

---

## 2. Parallel Development, Ownership, and Task Dependencies

MAEOS preserves parallel development across **Antigravity** and **Kiro** under strict ownership rules:

- **Clear File Ownership**: Antigravity owns frontend application files; Kiro owns backend application files.
- **Shared Contracts & Shared Files**: Shared API contracts and shared files require explicit single ownership documented in `AI_MEMORY/DECISIONS.md` or `AI_MEMORY/ARCHITECTURE_INDEX.md`.
- **No Silent Overwrites**: Neither agent may silently overwrite the other's work. Cross-agent changes require a documented handover in `AI_MEMORY/HANDOVER.md`.
- **Conflict Reporting**: Integration conflicts must be reported explicitly (in `AI_MEMORY/BLOCKERS.md` / `HANDOVER.md` and to ChatGPT Project Control Center) rather than silently resolved.
- **Task Ownership & Dependencies**:
  - Every task on `AI_MEMORY/TASK_BOARD.md` (and future `PART-XX` plans) uses `AI_MEMORY/TEMPLATES/TASK_TEMPLATE.md` fields and has **one** primary development owner (`ANTIGRAVITY` or `KIRO`), explicit upstream/downstream dependencies visible in `TASK_BOARD.md`, and testable acceptance criteria.
  - Frontend and backend API contracts must be agreed before dependent parallel implementation.
  - A task cannot be marked `VERIFIED` until all upstream dependencies are `VERIFIED` and approved.

---

## 3. Verification States: `READ` vs `REVIEWED` vs `VERIFIED`

These three states are strictly distinct and **not interchangeable**:

| State | Definition | What It Proves | What It Does NOT Prove | Who Records / Approves |
| :--- | :--- | :--- | :--- | :--- |
| **`READ`** | An agent opened and inspected a file/document at a specific revision. | Awareness of document content at that revision. | Accuracy, compliance, or runtime correctness. | Antigravity / Kiro in Read Tracker. |
| **`REVIEWED`** | **ChatGPT (Project Control Center)** independently inspected the implementation report, available code/diffs, specs, and memory artifacts against rules. | Structural soundness, rule adherence, and inspection coverage. | Runtime execution or passing integration/regression checks. | ChatGPT (Project Control Center). |
| **`VERIFIED`** | Objective, reproducible execution evidence (tests, builds, API/integration/regression/security checks, screenshots where applicable) proves acceptance criteria pass and is approved by ChatGPT. | Implemented behavior actually passes within the stated execution scope. | Unchecked edge cases outside stated scope. | Responsible agent records evidence; **ChatGPT approves** via `VERIFICATION_TEMPLATE.md`. |

### Read Tracking Honesty & Future Automation
- **Manual Tracking in MAEOS v1.0**: MAEOS v1.0 does **NOT** perform automatic read tracking. Every `READ` entry in `AI_MEMORY/` or future `PART-XX/*.md` Read Trackers is **manually self-reported** by the reading agent.
- **Prohibition**: Agents must never claim that reads are automatically verified or tracked by the system.
- **Future Automation Scope (`PENDING` — `DEC-010`)**: Automatic read tracking will require future tooling outside Phase 01, specifically:
  1. Intercepting or logging file-read operations with exact file paths, content hashes, and timestamps.
  2. Comparing the read revision/hash against the current file revision to automatically flag stale reads (`STALE_READ`).
  3. Enforcing a pre-gate check blocking task/PR transitions if mandatory reads are missing or stale.

---

## 4. Memory Revision Tracking

- Every `AI_MEMORY/` governance document and every future `PART-XX/{ANTIGRAVITY,KIRO}.md` file must maintain:
  - **`Revision`** (monotonically increasing integer: `1`, `2`, `3`, ...).
  - **`Last Updated`** (ISO-8601 timestamp with timezone).
  - **`Change History`** table recording revision, timestamp, author/role, and summary of changes.
- **Increment Rule**: Any meaningful content edit must increment `Revision` by `+1` and append a row to `Change History`.
- **Staleness Rule**: If a dependency document's `Revision` increases after an agent logged a `READ` on it, that prior `READ` is stale. The agent must re-read the updated revision and log a new `READ` entry before making dependent changes.
- **Standard Role Memory Format**: Every future `PART-XX/` folder contains **exactly two** agent-specific memory files (`ANTIGRAVITY.md` and `KIRO.md`), each implementing all 13 mandatory sections defined in `AI_MEMORY/TEMPLATES/PART_TEMPLATE.md`:
  1. `Live Status`
  2. `Revision Number`
  3. `Read Tracker`
  4. `Last Session`
  5. `Current Work`
  6. `Completed Work`
  7. `Modified Files`
  8. `Dependencies`
  9. `Blockers`
  10. `Next Actions`
  11. `Verification Evidence`
  12. `Handover`
  13. `Change History`

---

## 5. Handover Acknowledgement

- Whenever work stops, switches sessions, completes a deliverable for review, or transfers between **Antigravity** and **Kiro**, the outgoing agent must create or update a handover entry in `AI_MEMORY/HANDOVER.md` (and in the relevant `PART-XX` role memory `Handover` section once Parts exist) following `AI_MEMORY/TEMPLATES/HANDOVER_TEMPLATE.md`.
- Outgoing handover status must be set to **`PENDING_ACK`**.
- **Acknowledgement Requirement**: Each receiving party must genuinely complete its own action before its status changes; never fabricate ChatGPT or Project Owner signatures.
- **Strict Separation of Governance Actions**:
  1. **ChatGPT Technical Review (`ChatGPT — Project Control Center`)**: Determines whether the Phase/Part deliverable meets its documented requirements based on actual evidence (`REVIEWED` / `VERIFIED` / `APPROVED` or `NEEDS_CORRECTIONS`). Documentation-only Phase 01 technical review does **not** require ratifying future implementation decisions (`DEC-004`..`DEC-008`, `DEC-010`).
  2. **Project Owner Handover Acknowledgement (`Project Owner` or receiving agent)**: Confirms receipt and awareness of the handover and referenced revisions (`PENDING_ACK` -> `ACKNOWLEDGED`).
  3. **Project Owner Decision Ratification / Git Authorization (`Project Owner`)**: Resolves decisions requiring Project Owner authorization. `DEC-002` and `DEC-003` are **`ACCEPTED`** via Project Owner explicit authorization, establishing Antigravity & Kiro commit permissions within ownership boundaries, isolated worktrees, branch naming (`chore/maeos-foundation` for initial Phase 01), Conventional Commits, and protected `main`. ChatGPT technical review (`P01-06`) is **`APPROVED`** and Owner `HO-004` is **`ACKNOWLEDGED`**, while initial Phase 01 commit execution on `chore/maeos-foundation` remains tracked separately as pending execution (`NEXT-01A`); `DEC-004`..`DEC-008` and `DEC-010` remain `PENDING` until their dependent implementation work requires resolution.
- Unacknowledged handovers block downstream tasks that depend on them.

---

## 6. Git Commit and Branch Policies (`DEC-002` & `DEC-003` — `ACCEPTED`)

### Branching & Workspace Policy (`DEC-002`)
1. **`main` Is Protected**: `main` is the protected, stable branch. **No agent may commit directly to `main`.**
2. **Isolated Worktrees & Dedicated Branches**: Each development agent (**Antigravity** and **Kiro**) works in an **isolated Git worktree and dedicated branch**.
3. **Ownership Isolation**: **Antigravity** owns frontend-related changes; **Kiro** owns backend-related changes; shared documentation changes require clear single-task ownership.
4. **No Overwriting Uncommitted Work**: No agent may overwrite or discard another agent's uncommitted work.
5. **Branch Naming Convention**:
   - `feat/<task-or-feature>`
   - `fix/<issue>`
   - `docs/<documentation-task>`
   - `chore/<maintenance-task>`
6. **Initial Phase 01 Foundation Branch**: The initial Phase 01 foundation must use the dedicated branch **`chore/maeos-foundation`**.
7. **Branch Isolation & Integration**: Preserve branch isolation throughout development and follow the integration approval gate below before merging into `main`.

### Commit & Integration Policy (`DEC-003`)
- **Commit Permissions**: Both **Antigravity** and **Kiro** are authorized to commit their assigned and reviewed implementation work within their ownership boundaries.
- **Commit Message Format (Conventional Commits)**:
  - Allowed prefixes: `feat:`, `fix:`, `docs:`, `test:`, `refactor:`, `chore:` (example: `docs: finalize MAEOS git governance policy`).
- **Before Every Commit**:
  - Check `git status`.
  - Review the complete diff.
  - Ensure only task-related files are included.
  - Run relevant validation and tests.
  - Never stage unrelated files or secrets.
- **After Every Commit**:
  - Verify commit success.
  - Record commit hash.
  - Verify branch name.
  - Verify working tree status.
  - Include changed-file list and test evidence in the report.
- **Integration & Merge**:
  - Agent commits do not automatically constitute merge approval.
  - **ChatGPT (Project Control Center)** independently reviews the changes.
  - Integration and merge into `main` require the agreed review and release approval.
  - Never bypass protected-branch rules.
- **Initial Phase 01 Commit Execution Separation**: Following ChatGPT approval of `P01-06`, Owner acknowledgement of `HO-004`, and ratification of `DEC-002`/`DEC-003`, executing the initial foundation commit on dedicated branch **`chore/maeos-foundation`** remains tracked separately as pending execution (`NEXT-01A` in `TASK_BOARD.md`), subject to protected-branch rules (never direct to `main`) and independent review of `P01-GIT-GOVERNANCE-03`.

---

## 7. QA, Verification Workflow, and Merge Gates

### Standard 8-Step QA & Approval Workflow
1. **Implement**: Antigravity or Kiro implements the assigned task within its ownership boundaries in an isolated Git worktree and dedicated branch (`DEC-002`).
2. **Test**: The responsible agent runs all applicable tests (build, type check, lint, unit, integration, security checks).
3. **Report**: The agent submits a structured implementation report (and verification evidence using `AI_MEMORY/TEMPLATES/VERIFICATION_TEMPLATE.md`) listing modified files, commands executed, observed results, evidence, and UI screenshots where applicable.
4. **Independent Review**: **ChatGPT (Project Control Center)** independently reviews the report and available code/evidence.
5. **Fix**: If issues are found, the responsible agent corrects them without crossing ownership boundaries.
6. **Re-Review**: ChatGPT independently reviews the corrections and updated execution evidence.
7. **Approve or Reject**: ChatGPT explicitly approves or rejects the task/phase.
8. **Commit & Controlled Integration**: Authorized agent commits assigned/reviewed work on its dedicated branch using Conventional Commits (`DEC-003`), completes post-commit verification (hash, branch, `git status`, changed files, test evidence), and integrates into `main` only after agreed review and release approval.

### Integration & Gate Rules
- **Gate Progression**: `PENDING` -> `IN_PROGRESS` -> `READY_FOR_REVIEW` -> `REVIEWED` -> `VERIFIED` -> `DONE` (or `CHANGES_REQUESTED` / `BLOCKED`).
- **Contract-First Parallelism**: Frontend and backend API contracts must be agreed before dependent parallel implementation.
- **Dual Integration Evidence**: Both Antigravity and Kiro must provide integration evidence for cross-layer features.
- **Comprehensive Check Coverage**: Build, API, integration, regression, and security checks must be evaluated according to task scope.
- **Fail-Closed Verification**: Failed mandatory checks block approval. Do not claim any test passed without recorded execution evidence.
- **Open Defects**: Zero unresolved `CRITICAL` or `HIGH` defects may remain in `AI_MEMORY/BLOCKERS.md` or bug reports prior to approval.

### `PENDING` Quantitative Thresholds
- Automated CI checks, test coverage thresholds, lint/static-analysis rules, and performance SLAs: **`PENDING`** (`DEC-006`, `DEC-008`).

---

## 8. Security and Secret-Management Rules

- **Zero Secrets in Git or Memory**: Never write API keys, passwords, database URLs with credentials, JWT secrets, private keys, certificates, or user PII into source files, configs, `AI_MEMORY/*.md`, logs, or templates.
- **Environment Isolation**: Local environment files (e.g., `.env`) must never be committed. (Formal `.gitignore` and environment template creation are `PENDING` project initialization — `DEC-007`.)
- **Least Privilege & Defense in Depth**: Backend routes must enforce server-side authentication and authorization regardless of frontend checks; all external inputs must be validated at boundaries.
- **Secret Exposure Protocol**: If a secret is ever discovered in the working tree or logs, **stop immediately**, log a `CRITICAL` entry in `AI_MEMORY/BLOCKERS.md` (without quoting the secret value), and escalate to the repository owner for rotation and git history cleanup.
- **Secret-Management Tooling**: Specific secret vault/provider is **`PENDING`** (`DEC-007`).

---

## 9. Error Reporting and Recovery Procedures

1. **Defect Reporting**: Any bug, regression, security vulnerability, or performance issue discovered during implementation or QA must be logged using `AI_MEMORY/TEMPLATES/BUG_REPORT_TEMPLATE.md` and linked in `AI_MEMORY/BLOCKERS.md` if it halts progress.
2. **Blocker Escalation**: If an agent hits a missing decision, environment failure, broken dependency, or conflicting requirement, it must stop guessing, record the blocker in `AI_MEMORY/BLOCKERS.md`, and flag it in `AI_MEMORY/HANDOVER.md`.
3. **Evidence Preservation**: Never delete logs, test failures, or reproduction evidence to appear green.
4. **Safe Recovery**: Never run destructive git commands (`git reset --hard`, force-push, discarding unbacked local work) without explicit approval. Document root cause, affected revisions/files, and recovery verification before resuming normal flow.

---

## 10. Documentation Update Responsibilities

| Event | Required Documentation Updates | Responsible Role |
| :--- | :--- | :--- |
| Task started / status changed | `TASK_BOARD.md` + future `PART-XX/<ROLE>.md` | Task Owner |
| Technical/policy decision proposed or ratified | `DECISIONS.md` (and `ARCHITECTURE_INDEX.md` if structural) | Proposing Role / Owner |
| Cross-agent or end-of-session pause/transfer | `HANDOVER.md` + future `PART-XX/<ROLE>.md` | Outgoing Role |
| Blocker encountered or resolved | `BLOCKERS.md` + future `PART-XX/<ROLE>.md` | Discovering / Resolving Role |
| QA review / independent verification & approval | `TASK_BOARD.md`, `RELEASE_STATUS.md`, verification record | **ChatGPT (Project Control Center)** |
| Verified change ready for release/changelog | `CHANGELOG.md`, `RELEASE_STATUS.md` | Approving / Releasing Authority |
| Part fully verified and closed | `ARCHIVE/COMPLETED_PARTS.md` + `ARCHIVE/HISTORICAL_LOGS/` | ChatGPT / Maintainer |

- **Archive Integrity**: Entries moved to `AI_MEMORY/ARCHIVE/` are immutable historical records; do not rewrite closed Part logs retroactively (append an errata/amendment if a factual correction is ever required).

---

## 11. UI Image Reference Policy

The following rules govern visual reference fidelity for all UI work (mirrored in `AI_MEMORY/INSTRUCTIONS/ANTIGRAVITY_RULES.md`):

- **`UI_IMG/` Is Canonical**: **`UI_IMG/`** (preserving `UI_IMG/admin/` and `UI_IMG/student/`, indexed in `UI_IMG/UI_REFERENCE_INDEX.md`) is the canonical and authoritative UI reference directory (`DEC-013`). **Do not create `docs/ui-references/`.**
- Approved UI images in `UI_IMG/` (Student Portal, Registration, and Admin reference designs) are the primary visual references.
- **Mandatory Pre-Implementation Inspection**: **Antigravity must inspect the relevant original image in `UI_IMG/` before implementing its corresponding page.** For any reference marked `NEEDS_IDENTIFICATION` in `UI_IMG/UI_REFERENCE_INDEX.md`, inspect the image and confirm its exact scope before coding.
- Reproduce layout, spacing, typography, colours, cards, navigation, forms, buttons, icons, and component hierarchy as closely as practical.
- Implement real, accessible, functional components — never static screenshots or mocked images pretending to be UI.
- Support **desktop, tablet, and mobile** responsive viewports.
- Do not independently redesign or remove approved visual elements without explicit approval from **ChatGPT (Project Control Center)** / **Project Owner**.
- **Preserve Original Images Untouched**: Do not move, rename, delete, modify, or duplicate any existing UI images inside `UI_IMG/`.
- **Do not assume images are available unless they actually exist in `UI_IMG/`.**
- Link relevant `UI_IMG/` reference images from Part memory (`PART-XX/ANTIGRAVITY.md`).
- Provide implementation screenshots in submission reports and document any significant visual differences.
- **Do not invent or generate replacement reference images.**

---

## 12. Production Engineering Principles

LearnHub must be engineered as a real-world, **production-oriented** education platform — never as a demo, throwaway prototype, or academic exercise. All architectural and implementation decisions must consider these ten principles from the design stage:

1. **Maintainability**: Clear module boundaries, readable structure, low coupling, explicit contracts, and up-to-date documentation.
2. **Security by Design**: Threat-aware architecture from inception, fail-closed server-side authorization, least privilege, boundary validation, and secret isolation.
3. **Scalability**: Intentional capacity for growth in concurrent learners, assessments, question banks, media assets, and asynchronous jobs.
4. **Reliability and Fault Tolerance**: Graceful degradation, explicit error handling, bounded timeouts/retries, idempotency where applicable, and safe recovery paths.
5. **Testability**: Decoupled units, clean dependency boundaries, and reproducible unit, integration, contract, and regression tests.
6. **Observability**: Structured logging, contextual error telemetry, audit trails for sensitive operations, and actionable runtime diagnostics.
7. **Performance Efficiency**: Efficient queries, pagination, bounded payloads, strategic caching, and non-blocking background execution.
8. **Data Integrity**: Transactional consistency, schema constraints, invariant enforcement, and safe reversible migrations.
9. **Separation of Concerns**: Strict separation between UI presentation, transport/API handlers, domain business logic, persistence, and background workers.
10. **Backward Compatibility Where Required**: Non-breaking API, schema, and client contract evolution once active consumers or persisted production data exist.

---

## 13. Practical OOP Implementation Policy

Object-Oriented Programming (OOP) must be applied **meaningfully wherever appropriate**, aligned strictly with the project's approved language and technology stack (`DEC-004`, `DEC-005`: `PENDING`). **Agents must NOT introduce additional programming languages or frameworks merely to demonstrate OOP.**

### Required OOP Concepts
- **Encapsulation**: Hide internal state and protect domain invariants behind clear methods and module boundaries.
- **Abstraction**: Expose focused, minimal contracts where multiple implementations or clear decoupling are genuinely needed.
- **Inheritance**: Use sparingly and only for genuine *is-a* specialization; never as a shortcut for code reuse across unrelated types.
- **Polymorphism**: Interchange implementations cleanly behind shared contracts (e.g., strategy/handler dispatch).
- **Composition**: Assemble complex behavior from small, focused collaborating units.
- **SOLID Principles**: Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, and Dependency Inversion applied pragmatically.
- **Appropriate Design Patterns**: Strategy, Repository, Adapter, Factory/Builder, or Command/Handler patterns only where complexity genuinely warrants them.

### Practical LearnHub Module Applications
- **Authentication & Session Management**: Encapsulated token/session lifecycle services and authentication policy guards.
- **Assessment Engine**: Cohesive attempt state transitions and grading orchestration built via composition.
- **Question Evaluation**: Polymorphic evaluation strategies per question type (e.g., single/multiple choice, numerical, structured/manual rubric).
- **Question Bank**: Clear domain/repository boundaries for tagging, difficulty indexing, filtering, and question versioning.
- **Mock Test Generation**: Strategy/builder composition for rule-based, weighted, or randomized test paper assembly.
- **User & Role Management**: Encapsulated user lifecycle and RBAC/permission policy enforcement.
- **Notification Services**: Channel adapter abstraction for email, in-app, or push delivery behind a unified dispatcher contract.
- **File & Object Storage**: Storage provider abstraction decoupling application logic from local vs cloud object storage.
- **Background Jobs**: Encapsulated job/command handlers for async notifications, exports, analytics aggregation, and heavy evaluation tasks.

### Practical OOP Guardrails (Mandatory)
- **Prefer composition over unnecessary inheritance.**
- **Avoid giant classes ("God objects") and tightly coupled modules.**
- **Avoid unnecessary interfaces and speculative abstractions.**
- **Do not force design patterns where simple functions or modules are better.**
- **Follow language-specific conventions** of the ratified frontend and backend stack.
- **Justify significant abstractions**: Every significant architectural abstraction must have a clear documented justification in `AI_MEMORY/DECISIONS.md` or active `PART-XX/` memory.

### Role Responsibilities for Production Engineering & OOP
- **Antigravity (Frontend)**: Apply appropriate OOP principles in frontend TypeScript/JavaScript (within the ratified `DEC-004` stack), use component composition and clean separation of responsibilities, avoid unnecessary component/class complexity, and document significant design decisions.
- **Kiro (Backend)**: Apply OOP and SOLID principles in backend implementation (within the ratified `DEC-005` stack), use clean service boundaries, dependency injection, and appropriate design patterns, maintain secure business logic and data access boundaries, and document significant design decisions.
- **ChatGPT (Project Control Center)**: Review architecture and code quality, evaluate whether OOP is meaningful or over-engineered, audit security/scalability/maintainability/testability, identify design smells and architectural risks, and approve or reject implementation based on recorded evidence.

---

## 14. Security & Scalability Controls Beyond OOP

> **Critical Rule**: **OOP alone does NOT guarantee application security or scalability.** Clean classes and design patterns never substitute for dedicated security and infrastructure engineering.

### Required Security Controls (In Addition to OOP)
- **Authentication & Authorization**: Fail-closed server-side verification and fine-grained RBAC/resource ownership checks on every protected operation.
- **Input Validation**: Strict schema validation, type coercion limits, and sanitization at all trust boundaries.
- **Secure Session Management**: Secure token/cookie attributes, rotation, expiration, and explicit revocation support.
- **Rate Limiting**: Endpoint throttling and brute-force/abuse protection on auth, assessment, and public routes.
- **Secure Secrets Management**: Runtime-only secret injection (`DEC-007`: `PENDING`), zero credentials in git or client bundles.
- **Database Access Controls**: Least-privilege DB credentials, parameterized queries, and strict tenant/user scoping.
- **Audit Logging**: Immutable, traceable logs for authentication, role changes, publishing, grading overrides, and admin actions.
- **Web Vulnerability Protections**: Explicit defenses against OWASP vulnerabilities (XSS, CSRF, SQL/NoSQL injection, IDOR, SSRF, broken access control).

### Required Scalability Controls (In Addition to OOP)
- **Database Indexing & Query Optimization**: Intentional indexes, selective projections, and elimination of N+1 query patterns.
- **Caching**: Targeted caching for read-heavy catalogs, permissions, or metadata with explicit invalidation strategies.
- **Queue-Based Background Processing**: Offloading slow or bursty work (notifications, batch processing, media handling) to background workers.
- **Stateless API Design**: Avoiding server-local sticky state on API handlers where horizontal scaling is needed.
- **Connection Pooling**: Bounded DB and cache connection pools tuned for concurrency.
- **Horizontal Scaling**: Ensuring services and workers can scale out cleanly without single-node assumptions.
- **Load & Stress Testing**: Measuring throughput, latency, and bottleneck behavior under realistic concurrent assessment loads before production release.

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Initialized MAEOS v1.0 `GLOBAL_RULES.md` covering all master rules, state definitions, memory standards, and `PENDING` policy markers. |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Applied Two-Agent Amendment (`DEC-011`): replaced third QA agent with ChatGPT Project Control Center 8-step workflow, codified parallel ownership rules, enforced `main` protection rule, and added Section 11 UI Image Reference Policy. |
| `3` | `2026-12-26T21:55:00+05:30` | Senior DX Engineer / Documentation Architect | Applied Production Engineering & OOP Policy Amendment (`P01-08` / `DEC-012`): added Sections 12–14 covering 10 production principles, practical OOP/SOLID rules & examples, language alignment, and security/scalability controls beyond OOP. |
| `4` | `2026-12-26T22:00:00+05:30` | Senior DX Engineer / Documentation Architect | Reconciled UI Image Reference Policy (`P01-09` / `DEC-013`): declared `UI_IMG/` canonical, removed `docs/ui-references/` requirement, prohibited moving/modifying existing PNGs, and mandated pre-implementation image inspection by Antigravity. |
| `5` | `2026-12-26T22:35:00+05:30` | Senior DX Engineer / Documentation Architect | `AUD-03` (`P01-AUDIT-FIX-01`): clarified strict separation in Section 5 between ChatGPT technical review, Project Owner handover acknowledgement, and Project Owner decision ratification. |
| `6` | `2026-12-27T08:55:00+05:30` | Senior DX Engineer / Documentation Architect | `P01-AUDIT-FIX-02`: clarified in Sections 5–6 that Phase 01 technical review does not require `DEC-004`..`DEC-008`/`DEC-010`, while initial Git commit remains blocked until `DEC-002` and `DEC-003` (or documented bootstrap exception) are authorized. |
| `7` | `2026-12-27T09:15:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-01`) | Incorporated ratified `DEC-002` and `DEC-003` policies in Sections 5–7 (isolated worktrees, branch naming, `chore/maeos-foundation`, Conventional Commits, pre/post-commit verification, protected `main` merge gate). |
| `8` | `2026-12-27T09:25:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-02`) | Synchronized Phase 01 status (`APPROVED_PENDING_INITIAL_COMMIT`), updated §5.3 and §6 to reflect `P01-06` `APPROVED` and `HO-004` `ACKNOWLEDGED` while separating initial commit execution (`chore/maeos-foundation`) into `NEXT-01A`. |
| `9` | `2026-12-27T09:55:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-03`) | Aligned §6 Initial Phase 01 Commit Execution Separation reference with `P01-GIT-GOVERNANCE-03` independent review. |
