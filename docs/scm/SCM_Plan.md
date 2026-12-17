# SCM Plan: U-Lingo

Rules for controlling changes to U-Lingo from baseline `BL-0-v1.0.0` to release `v1.1.0`.

## 1. Scope

| CR | Category | Change |
|---|---|---|
| CR-01 | Corrective | Compare calendar dates when updating the streak |
| CR-02 | Adaptive | Read the chatbot model from `.env` |
| CR-03 | Perfective | Cache text-to-speech audio in memory |
| CR-04 | Preventive | Replace the broken template test with a smoke test |

The four CRs are simulated. Placeholder code is labelled `SIMULATED CR-NN` and is placed in the real file the change would affect.

## 2. Roles

| Role | Responsibility |
|---|---|
| Group | Discusses each CR and comments Approved or Rejected on its issue |
| CR author | Creates the branch, makes the change and opens the PR |
| Reviewer | A member other than the author; reviews and approves the PR |

## 3. Configuration items

Items marked * are created after this plan is approved.

| Item | Location | CR | Control |
|---|---|---|---|
| Streak logic | `lib/screens/dashboard_screen.dart` | CR-01 | Changed only in a CR branch, with PR review |
| AI chatbot | `lib/screens/chatbot_screen.dart` | CR-02 | Changed only in a CR branch, with PR review |
| Text-to-speech | `lib/services/elevenlabs_service.dart` | CR-03 | Changed only in a CR branch, with PR review |
| Test suite | `test/` | CR-04, CR-01 | Must pass before merge |
| Firestore schema * | `docs/data/firestore_schema.md` | CR-01 | Field names and types must not change |
| Firebase configuration | `firebase.json`, `lib/firebase_options.dart` | None | Frozen at baseline |
| App entry point | `lib/main.dart` | CR-04 (reference only) | Frozen at baseline |
| Environment template | `.env.example` | CR-02 | Placeholders only; the real `.env` is gitignored |
| App version | `pubspec.yaml` | Release | Changed only at release |
| Change log * | `CHANGELOG.md` | Release | Updated only at release |
| SCM records * | `docs/`, `.github/` | All | Tracked in Git |

## 4. Naming

| Item | Convention | Example |
|---|---|---|
| Change request | `CR-NN`, never reused | `CR-01` |
| Issue title | `[CR-NN] <short title>` | `[CR-01] Streak not updating` |
| CR branch | `<category>/CR-NN-<description>` | `fix/CR-01-streak` |
| CR commit | `CR-NN <type>(<scope>): <summary>`, max 72 characters | `CR-01 fix(streak): compare calendar dates` |
| Pull request | `[CR-NN] <summary>`, with `Closes #<issue>` in the body | `[CR-01] Fix streak` |
| SCM housekeeping | Branch `chore/<description>`; commit and PR title `chore(<scope>): <summary>` | `chore/scm-plan` |
| Baseline tag | `BL-<n>-v<X>.<Y>.<Z>` | `BL-0-v1.0.0` |
| Release tag | `v<MAJOR>.<MINOR>.<PATCH>` | `v1.1.0` |
| CR record | `docs/cr/CR-NN.md` | `docs/cr/CR-03.md` |
| Evidence | `docs/evidence/CR-NN/<YYYY-MM-DD>_<description>.<ext>` | `docs/evidence/CR-01/2026-12-18_review.png` |

- Branch categories: `fix` (corrective), `adapt` (adaptive), `perf` (perfective), `prev` (preventive).
- Commit types: `fix`, `perf`, `test`, `docs`, `chore`.

## 5. Baseline

- `BL-0-v1.0.0` marks commit `6a21c6e`, the original code before any SCM file or CR.
- Retrieve it with `git checkout BL-0-v1.0.0`.

## 6. Workflow for each CR

| Step | Action | Status |
|---|---|---|
| 1 | Raise an issue with problem, scope and acceptance condition | Proposed |
| 2 | Record the impact analysis in the issue | Proposed |
| 3 | Group discusses and comments Approved or Rejected | Approved or Rejected |
| 4 | Create the CR branch from the latest `main` and commit the change | In Progress |
| 5 | Run `flutter analyze` and `flutter test`; open a PR | In Progress |
| 6 | Reviewer checks the PR and approves it | Reviewed |
| 7 | Check the acceptance condition and save the evidence | Reviewed |
| 8 | Merge to `main`; `Closes #n` closes the issue | Merged/Closed |

- No CR branch is created before step 3 is complete.
- If the reviewer requests changes, return to step 4.
- CR-04 merges first because the other CRs rely on the test suite.

## 7. Traceability

Each CR is linked as CR → issue → branch → commit → pull request → evidence. The matrix is kept in `docs/status/status_accounting.md`.

## 8. Release and audit

1. Merge all four CRs.
2. Audit before tagging: approved CR, correct files, naming, non-author review, test result and complete traceability.
3. Set the version in `pubspec.yaml` and add the `CHANGELOG.md` entry.
4. Tag `v1.1.0` and record it as baseline BL-1.

## 9. Status accounting

Every status change is logged in `docs/status/status_accounting.md` with its date and evidence. Departures from this plan are recorded there as deviations.
