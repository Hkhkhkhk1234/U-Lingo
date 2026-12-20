# Configuration audit: v1.1.0

Complete this checklist after the four CRs are merged and before tagging `v1.1.0`. Use Pass, Fail or N/A, and link the evidence.

| Field | Value |
|---|---|
| Auditor | Shanyan0219 |
| Date | 2026-12-20 (draft results) |
| Commit audited | `33950e1`, plus this release branch |

## Functional configuration audit (FCA)

| No. | Check | Result | Evidence or remarks |
|---|---|---|---|
| F1 | CR-01 acceptance condition checked and result recorded | Pass | Three date cases pass in `streak_logic_test.dart`. Not checked on a test account |
| F2 | CR-02 acceptance condition checked and result recorded | N/A | Simulated only. The expected behaviour is recorded; nothing was tested |
| F3 | CR-03 acceptance condition checked and result recorded | Pass | 3 plays sent 1 request; a failure was not cached. Fake HTTP client, not the real API |
| F4 | CR-04 acceptance condition checked and result recorded | Pass | Exit code 0, with the smoke test passing |
| F5 | `flutter test` exits with code 0 | Pass | 4 tests passed: `docs/evidence/CR-01/2026-12-20_flutter_test.txt` |
| F6 | Simulated changes are labelled `SIMULATED CR-NN` | Pass | `SIMULATED CR-02` in `chatbot_screen.dart`. The other three CRs are real changes |

## Physical configuration audit (PCA)

| No. | Check | Result | Evidence or remarks |
|---|---|---|---|
| P1 | Every change has an approved CR | Pass | Approval comments on issues #11 to #14 |
| P2 | Only the files in each CR's scope changed (`git diff --stat BL-0-v1.0.0`) | Pass | App and test changes match the CR scopes. The other changes are SCM and release files |
| P3 | Branches, commits, PRs and tags follow the naming rules | Pass | CR branches, commits and PR titles follow section 4 of the SCM plan |
| P4 | Every PR was approved by someone other than its author | Pass | See discrepancy 1 |
| P5 | Frozen items are unchanged: `lib/main.dart`, `lib/firebase_options.dart`, `firebase.json` | Pass | No difference from `BL-0-v1.0.0` |
| P6 | No real key in tracked files; `.env` is not tracked | Pass | Only `.env.example` is tracked. Old keys remain in the Git history (see discrepancy 2) |
| P7 | `pubspec.yaml` version, `CHANGELOG.md` heading and release tag match | Pending | `pubspec.yaml` and `CHANGELOG.md` both say 1.1.0. Check the tag after it is created |
| P8 | Traceability matrix is complete | Pass | `docs/status/status_accounting.md` |

## Discrepancies

| No. | Discrepancy | Corrective action | Closed on |
|---|---|---|---|
| 1 | The last commit of PR #18 (`8c41018`) was written by the member who approved it | Another member reviews `8c41018` and comments on PR #18 | 2026-12-20 |
| 2 | Commits `ebe1c2d` and `cfbc76f` contain old API keys | The group confirmed that the keys are revoked | 2026-12-20 |

## Decision

| Field | Value |
|---|---|
| Release approved (Yes/No) | Yes |
| Approved by | Shanyan0219 |
| Date | 2026-12-20 |
