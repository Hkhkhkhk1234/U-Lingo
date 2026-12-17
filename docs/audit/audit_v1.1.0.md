# Configuration audit: v1.1.0

Complete this checklist after the four CRs are merged and before tagging `v1.1.0`. Use Pass, Fail or N/A, and link the evidence.

| Field | Value |
|---|---|
| Auditor | |
| Date | |
| Commit audited | |

## Functional configuration audit (FCA)

| No. | Check | Result | Evidence or remarks |
|---|---|---|---|
| F1 | CR-01 acceptance condition checked and result recorded | | |
| F2 | CR-02 acceptance condition checked and result recorded | | |
| F3 | CR-03 acceptance condition checked and result recorded | | |
| F4 | CR-04 acceptance condition checked and result recorded | | |
| F5 | `flutter test` exits with code 0 | | |
| F6 | Simulated changes are labelled `SIMULATED CR-NN` | | |

## Physical configuration audit (PCA)

| No. | Check | Result | Evidence or remarks |
|---|---|---|---|
| P1 | Every change has an approved CR | | |
| P2 | Only the files in each CR's scope changed (`git diff --stat BL-0-v1.0.0`) | | |
| P3 | Branches, commits, PRs and tags follow the naming rules | | |
| P4 | Every PR was approved by someone other than its author | | |
| P5 | Frozen items are unchanged: `lib/main.dart`, `lib/firebase_options.dart`, `firebase.json` | | |
| P6 | No real key in tracked files; `.env` is not tracked | | |
| P7 | `pubspec.yaml` version, `CHANGELOG.md` heading and release tag match | | |
| P8 | Traceability matrix is complete | | |

## Discrepancies

| No. | Discrepancy | Corrective action | Closed on |
|---|---|---|---|
| | | | |

## Decision

| Field | Value |
|---|---|
| Release approved (Yes/No) | |
| Approved by | |
| Date | |
