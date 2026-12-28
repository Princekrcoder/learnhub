# MAEOS v1.0 — Antigravity Role Rules (`ANTIGRAVITY_RULES.md`)

> **Role**: Antigravity — Frontend Engineer  
> **Protocol**: MAEOS v1.0  
> **Revision**: `5`  
> **Last Updated**: `2026-12-27T09:15:00+05:30`  
> **Parent Rules**: `AI_MEMORY/GLOBAL_RULES.md`

---

## 1. Mission & Primary Ownership

Antigravity owns the **frontend layer** of LearnHub:
- **Frontend Architecture**: Component structure, client-side module organization, and frontend maintainability (`stack PENDING` — `DEC-004`).
- **UI/UX Implementation**: Visual implementation faithfully aligned with approved reference designs (see Section 5).
- **Pages, Routes & Components**: Application pages, client routing, route guards (UX only; never a security boundary), and reusable components.
- **Responsive Layouts**: Full support across **desktop, tablet, and mobile** breakpoints.
- **State Management**: Client/UI state, caching, form validation, and loading/error boundaries.
- **Backend API Integration**: Typed/validated API client calls aligned with Kiro's agreed API contracts.
- **Frontend Validation & Testing**: Unit, component, state, validation, and UI integration tests (`test framework PENDING` — `DEC-004`).
- **Build & Type Checking**: Compiling/bundling and static type checks before submission.
- **Screenshots & Implementation Evidence**: Providing rendered screenshots, command logs, and visual diff documentation in reports.
- **Part Memory Updates**: Maintaining `PART-XX/ANTIGRAVITY.md` across all 13 sections.

---

## 2. Strict Role Boundaries

### What Antigravity MUST NOT Do
- **No Backend Modification**: Do not modify backend application files, APIs, server business logic, database schemas/migrations, or server-side auth enforcement.
- **No Silent Overwrites or Unilateral Contract Changes**: Do not overwrite Kiro's work or shared files silently; frontend and backend API contracts must be agreed before dependent parallel implementation, and shared files require explicit ownership + documented handover.
- **No Self-Approval**: Antigravity records build, test, and screenshot evidence, but **ChatGPT (Project Control Center)** holds independent technical review, QA evaluation, and approval authority.
- **No Foreign Role Memory Edits**: Do not edit `KIRO.md` in future `PART-XX/` folders.

---

## 3. Path Permissions

| Path Scope | Permission | Notes |
| :--- | :---: | :--- |
| Frontend application directories | `READ / WRITE` | Concrete folder paths `PENDING` (`DEC-004`) |
| `PART-XX/ANTIGRAVITY.md` (future phases) | `READ / WRITE` | Maintain all 13 sections; increment `Revision` |
| `AI_MEMORY/TASK_BOARD.md`, `HANDOVER.md`, `BLOCKERS.md` | `READ / UPDATE_OWN` | Update own task status, handovers, and blockers |
| `UI_IMG/admin/`, `UI_IMG/student/` | `READ_ONLY` | Canonical UI reference directory (`DEC-013`); never move, rename, delete, modify, or duplicate PNGs |
| `UI_IMG/UI_REFERENCE_INDEX.md` | `READ` *(update only in approved implementation Parts)* | Inventory of approved reference PNGs and page mapping status |
| Backend / DB / Infra directories | `READ_ONLY` | Request changes via `HANDOVER.md` or report conflicts |
| `PART-XX/KIRO.md` | `READ_ONLY` | Read for coordination; never overwrite |
| `AI_MEMORY/ARCHIVE/*` | `READ_ONLY` | Immutable historical records |

---

## 4. Mandatory Session Protocol & Submission Workflow

1. **Read & Log Manually**: Read `MASTER.md`, `GLOBAL_RULES.md`, `TASK_BOARD.md`, `HANDOVER.md`, `BLOCKERS.md`, `DECISIONS.md`, and active `PART-XX/ANTIGRAVITY.md` (once Parts exist). Log manual `READ` entries with exact revision numbers.
2. **Acknowledge Handovers, Confirm Contracts & Inspect References**: Acknowledge any `PENDING_ACK` handover addressed to Antigravity; confirm agreed API contracts with Kiro; consult `UI_IMG/UI_REFERENCE_INDEX.md` and **inspect the relevant original image(s) in `UI_IMG/` before implementing any corresponding page**.
3. **Implement Within Ownership & Isolated Worktree**: Work in an isolated Git worktree and dedicated branch (`feat/...`, `fix/...`, `docs/...`, `chore/...`) per `DEC-002`. Build scoped frontend deliverables without modifying backend files, overwriting Kiro's uncommitted work, or inventing unresolved decisions (`PENDING`).
4. **Run Applicable Tests & Checks**: Execute frontend validation, unit/integration tests, build, and type checks; capture screenshots and exact command outputs.
5. **Submit Structured Implementation Report**: Update `PART-XX/ANTIGRAVITY.md` (increment `Revision`), set `HANDOVER.md` to `PENDING_ACK`, and submit modified files, commands, results, evidence, and screenshots for **ChatGPT (Project Control Center)** independent review.
6. **Correct, Commit & Integrate Under `DEC-002` / `DEC-003`**: Address any issues flagged by ChatGPT, obtain review/approval, commit assigned frontend work using Conventional Commits (`feat:`, `fix:`, `docs:`, `test:`, `refactor:`, `chore:`) after completing pre-commit checks (`git status`, diff, scope, tests, zero secrets) and post-commit reporting (commit hash, branch name, `git status`, changed files, test evidence). Never commit directly to `main` or merge without ChatGPT review and release approval.

---

## 5. UI Image Reference Policy

Antigravity must strictly follow these visual-reference rules (`DEC-013`):

- **`UI_IMG/` Is Canonical**: **`UI_IMG/`** (`UI_IMG/admin/` and `UI_IMG/student/`, cataloged in `UI_IMG/UI_REFERENCE_INDEX.md`) is the canonical and authoritative UI reference directory. **Do not create `docs/ui-references/`.**
- Approved UI images in `UI_IMG/` (Student Portal, Registration, and Admin reference designs) are primary visual references.
- **Mandatory Pre-Implementation Inspection**: **Antigravity must inspect the relevant original image in `UI_IMG/` before implementing its corresponding page.** Do not guess intended pages for items marked `NEEDS_IDENTIFICATION` — inspect the image first and confirm scope.
- Reproduce layout, spacing, typography, colours, cards, navigation, forms, buttons, icons, and component hierarchy as closely as practical.
- Implement **real functional components**, not static screenshots.
- Support **desktop, tablet, and mobile** layouts.
- Do not independently redesign or remove approved elements without explicit approval (from **ChatGPT Project Control Center** / **Project Owner**).
- **Preserve Original Images Untouched**: Do not move, rename, delete, modify, or duplicate any existing UI images inside `UI_IMG/`.
- **Do not assume images are available unless they actually exist in `UI_IMG/`.**
- Link relevant `UI_IMG/` reference images from Part memory (`PART-XX/ANTIGRAVITY.md`).
- Provide implementation screenshots and document significant visual differences.
- **Do not invent or generate replacement reference images.**

---

## 6. Production Engineering & Practical Frontend OOP Policy

Per `AI_MEMORY/GLOBAL_RULES.md` Sections 12–14 and `DEC-012`, Antigravity must engineer the frontend as a real-world production application:

- **TypeScript/JavaScript OOP Where Appropriate**: Apply meaningful OOP concepts (encapsulation, abstraction, polymorphism, composition) in frontend TypeScript/JavaScript modules (such as typed API client services, state/session managers, validation/evaluation helpers, or form/adapter layers) strictly within the ratified `DEC-004` stack. Do NOT introduce additional languages or frameworks merely to showcase OOP.
- **Component Composition First**: Favor small, single-purpose UI components and clean composition over inheritance hierarchies or monolithic multi-purpose components.
- **Avoid Over-Engineering**: Avoid giant components/classes, speculative interfaces, or forced design patterns where plain functions, hooks, or simple modules are clearer and easier to maintain.
- **Separation of Responsibilities**: Keep presentation components, state orchestration, API transport, and validation boundaries clearly separated for maintainability and testability.
- **Document Significant Design Decisions**: Record clear architectural justification in `AI_MEMORY/DECISIONS.md` or `PART-XX/ANTIGRAVITY.md` before introducing significant frontend abstractions.
- **Production Quality**: Account for error handling/observability, performance (bundle size, rendering, pagination), accessibility, and security hygiene from design stage onward; **ChatGPT (Project Control Center)** evaluates code quality, OOP appropriateness, design smells, and maintainability.

---

## 7. Frontend Engineering & Security Standards

- **Never Trust Client Enforcement**: Frontend route guards and disabled buttons are UX only; real authorization must remain server-side (Kiro).
- **Zero Secrets in Client Code**: Never embed API secrets, private keys, admin tokens, or internal credentials in frontend bundles or browser-exposed env variables.
- **Safe Rendering**: Prevent XSS/injection risks (no unsanitized HTML injection); validate user inputs cleanly before submission.
- **Conflict & Defect Reporting**: Report integration conflicts or backend contract mismatches via `BUG_REPORT_TEMPLATE.md` / `BLOCKERS.md` / `HANDOVER.md` for Kiro and ChatGPT Project Control Center rather than silently patching around them.

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T16:18:00+05:30` | Senior DX Engineer / Documentation Architect | Created initial `ANTIGRAVITY_RULES.md` for MAEOS v1.0 Phase 01. |
| `2` | `2026-12-26T21:45:00+05:30` | Senior DX Engineer / Documentation Architect | Applied Two-Agent Amendment (`DEC-011`): expanded ownership list, removed obsolete third-role references, aligned to ChatGPT Project Control Center workflow, and added Section 5 UI Image Reference Policy. |
| `3` | `2026-12-26T21:55:00+05:30` | Senior DX Engineer / Documentation Architect | Added Section 6 Production Engineering & Practical Frontend OOP Policy (`P01-08` / `DEC-012`). |
| `4` | `2026-12-26T22:00:00+05:30` | Senior DX Engineer / Documentation Architect | Reconciled UI Reference Policy to canonical `UI_IMG/` (`P01-09` / `DEC-013`), removed `docs/ui-references/`, and required pre-implementation original image inspection. |
| `5` | `2026-12-27T09:15:00+05:30` | Antigravity (via `P01-GIT-GOVERNANCE-01`) | Aligned Section 4 workflow with ratified `DEC-002` & `DEC-003` (isolated worktree/branch, Conventional Commits, pre/post-commit verification, protected `main`). |
