# MAEOS v1.0 — UI Reference Inventory (`UI_REFERENCE_INDEX.md`)

> **Protocol**: MAEOS v1.0  
> **Task ID**: `P01-09` (`DEC-013`)  
> **Revision**: `1`  
> **Last Updated**: `2026-12-26T22:00:00+05:30`  
> **Canonical Directory**: `UI_IMG/` (`UI_IMG/admin/` and `UI_IMG/student/`)

---

## 1. Governance Rules for UI References

1. **`UI_IMG/` is the canonical and authoritative UI reference directory** for LearnHub (`DEC-013`).
2. **Do NOT create `docs/ui-references/`**; all references reside under `UI_IMG/admin/` and `UI_IMG/student/`.
3. **Preserve Original Images Untouched**: Do not move, rename, delete, modify, or duplicate any PNG files inside `UI_IMG/`.
4. **Mandatory Pre-Implementation Inspection**: **Antigravity** must inspect the relevant original image in `UI_IMG/` before implementing its corresponding page.
5. **No Guessing Rule**: Items marked `NEEDS_IDENTIFICATION` below indicate filenames that do not unambiguously identify a single page or differentiate a numbered variant; inspect the original image and confirm intent before implementation.
6. **Current Scope**: Phase 01 documentation inventory only — all implementation statuses start as `NOT_STARTED`.

---

## 2. Inventory Summary

| Category | Directory | File Count | Identifiable by Filename | `NEEDS_IDENTIFICATION` | Implementation Status |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **Admin** | `UI_IMG/admin/` | `16` | `14` | `2` | `NOT_STARTED` (`16`) |
| **Student** | `UI_IMG/student/` | `22` | `20` | `2` | `NOT_STARTED` (`22`) |
| **Total** | `UI_IMG/` | **`38`** | **`34`** | **`4`** | **`NOT_STARTED` (`38`)** |

---

## 3. Admin UI References (`UI_IMG/admin/` — 16 Images)

| # | Image Filename | Category | Intended Page or Module | Implementation Status | Notes |
| :---: | :--- | :---: | :--- | :---: | :--- |
| 1 | `UI_IMG/admin/LearnHub Admin Control Center.png` | Admin | Admin Control Center | `NOT_STARTED` | `—` |
| 2 | `UI_IMG/admin/LearnHub Analytics Dashboard Overview.png` | Admin | Admin Analytics Dashboard Overview | `NOT_STARTED` | `—` |
| 3 | `UI_IMG/admin/LearnHub Exam Management Dashboard.png` | Admin | Exam Management Dashboard | `NOT_STARTED` | `—` |
| 4 | `UI_IMG/admin/LearnHub Infrastructure Monitoring Dashboard.png` | Admin | Infrastructure Monitoring Dashboard | `NOT_STARTED` | `—` |
| 5 | `UI_IMG/admin/LearnHub Mock Test Management Dashboard.png` | Admin | Mock Test Management Dashboard | `NOT_STARTED` | Primary file name |
| 6 | `UI_IMG/admin/LearnHub Mock Test Management Dashboard-2.png` | Admin | `NEEDS_IDENTIFICATION` | `NOT_STARTED` | Suffix `-2`: verify exact sub-view, state, or alternate layout vs #5 before use |
| 7 | `UI_IMG/admin/LearnHub Notifications Dashboard.png` | Admin | Admin Notifications Dashboard | `NOT_STARTED` | `—` |
| 8 | `UI_IMG/admin/LearnHub Question Bank Dashboard.png` | Admin | Question Bank Dashboard | `NOT_STARTED` | `—` |
| 9 | `UI_IMG/admin/LearnHub Question Creation Dashboard (2).png` | Admin | `NEEDS_IDENTIFICATION` | `NOT_STARTED` | Suffix `(2)` without unnumbered pair: verify exact Question Creation view/state before use |
| 10 | `UI_IMG/admin/LearnHub Question Publishing Dashboard.png` | Admin | Question Publishing Dashboard | `NOT_STARTED` | `—` |
| 11 | `UI_IMG/admin/LearnHub Review & Approval Dashboard.png` | Admin | Review & Approval Dashboard | `NOT_STARTED` | `—` |
| 12 | `UI_IMG/admin/LearnHub Subjects Management Dashboard.png` | Admin | Subjects Management Dashboard | `NOT_STARTED` | `—` |
| 13 | `UI_IMG/admin/LearnHub Super Admin Dashboard.png` | Admin | Super Admin Dashboard | `NOT_STARTED` | `—` |
| 14 | `UI_IMG/admin/LearnHub Support & Community Dashboard.png` | Admin | Admin Support & Community Dashboard | `NOT_STARTED` | `—` |
| 15 | `UI_IMG/admin/LearnHub Test Results Dashboard.png` | Admin | Admin Test Results Dashboard | `NOT_STARTED` | `—` |
| 16 | `UI_IMG/admin/LearnHub User Management Dashboard.png` | Admin | User Management Dashboard | `NOT_STARTED` | `—` |

---

## 4. Student UI References (`UI_IMG/student/` — 22 Images)

| # | Image Filename | Category | Intended Page or Module | Implementation Status | Notes |
| :---: | :--- | :---: | :--- | :---: | :--- |
| 1 | `UI_IMG/student/LearnHub Aptitude Mock Test Interface.png` | Student | Aptitude Mock Test Interface | `NOT_STARTED` | `—` |
| 2 | `UI_IMG/student/LearnHub Arrays Notes Dashboard.png` | Student | Arrays Notes Dashboard | `NOT_STARTED` | `—` |
| 3 | `UI_IMG/student/LearnHub Bookmarks Dashboard.png` | Student | Bookmarks Dashboard | `NOT_STARTED` | `—` |
| 4 | `UI_IMG/student/LearnHub Campus Placement Dashboard.png` | Student | Campus Placement Dashboard | `NOT_STARTED` | `—` |
| 5 | `UI_IMG/student/LearnHub Campus Placement Study Plan Dashboard.png` | Student | Campus Placement Study Plan Dashboard | `NOT_STARTED` | `—` |
| 6 | `UI_IMG/student/LearnHub Community Dashboard.png` | Student | Student Community Dashboard | `NOT_STARTED` | `—` |
| 7 | `UI_IMG/student/LearnHub Curated Resources Dashboard.png` | Student | Curated Resources Dashboard | `NOT_STARTED` | `—` |
| 8 | `UI_IMG/student/LearnHub Exam Prep Dashboard.png` | Student | Exam Prep Dashboard | `NOT_STARTED` | `—` |
| 9 | `UI_IMG/student/LearnHub Exam Preparation Signup Dashboard.png` | Student | Exam Preparation Signup / Registration | `NOT_STARTED` | `—` |
| 10 | `UI_IMG/student/LearnHub Help & Support Dashboard (1).png` | Student | `NEEDS_IDENTIFICATION` | `NOT_STARTED` | Suffix `(1)` (same file size `1,688,308` B as #11): verify whether duplicate or distinct state; do not delete |
| 11 | `UI_IMG/student/LearnHub Help & Support Dashboard.png` | Student | Student Help & Support Dashboard | `NOT_STARTED` | Primary file name |
| 12 | `UI_IMG/student/LearnHub Login and Learning Dashboard.png` | Student | `NEEDS_IDENTIFICATION` | `NOT_STARTED` | Filename combines "Login" and "Learning Dashboard": inspect original image to confirm whether login, learning home, or composite view |
| 13 | `UI_IMG/student/LearnHub Mock Tests Dashboard.png` | Student | Mock Tests Dashboard | `NOT_STARTED` | `—` |
| 14 | `UI_IMG/student/LearnHub My Preparation Dashboard.png` | Student | My Preparation Dashboard | `NOT_STARTED` | `—` |
| 15 | `UI_IMG/student/LearnHub My Tests Dashboard.png` | Student | My Tests Dashboard | `NOT_STARTED` | `—` |
| 16 | `UI_IMG/student/LearnHub Notification Center Dashboard.png` | Student | Student Notification Center Dashboard | `NOT_STARTED` | `—` |
| 17 | `UI_IMG/student/LearnHub Password Reset Flow Mockup.png` | Student | Password Reset Flow | `NOT_STARTED` | `—` |
| 18 | `UI_IMG/student/LearnHub Practice Dashboard.png` | Student | Practice Dashboard | `NOT_STARTED` | `—` |
| 19 | `UI_IMG/student/LearnHub Progress & Analytics Dashboard.png` | Student | Student Progress & Analytics Dashboard | `NOT_STARTED` | `—` |
| 20 | `UI_IMG/student/LearnHub Settings Dashboard.png` | Student | Student Settings Dashboard | `NOT_STARTED` | `—` |
| 21 | `UI_IMG/student/LearnHub Test Instructions Dashboard.png` | Student | Test Instructions Page | `NOT_STARTED` | `—` |
| 22 | `UI_IMG/student/LearnHub Test Results Dashboard.png` | Student | Student Test Results Dashboard | `NOT_STARTED` | `—` |

---

## Change History

| Revision | Timestamp | Author / Role | Summary |
| :---: | :--- | :--- | :--- |
| `1` | `2026-12-26T22:00:00+05:30` | Senior DX Engineer / Documentation Architect | Created initial `UI_IMG/UI_REFERENCE_INDEX.md` for `P01-09` cataloging all 38 approved PNG references (16 Admin, 22 Student; 4 marked `NEEDS_IDENTIFICATION`). |
