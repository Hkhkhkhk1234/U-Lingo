# Status accounting

Covers the CRs carried out under the SCM plan approved in PR #10.

Statuses: Proposed → Approved/Rejected → In Progress → Reviewed → Merged/Closed.

## Current status (2026-12-20)

| CR | Status | Remark |
|---|---|---|
| CR-01 | Merged/Closed | Checked by unit test |
| CR-02 | Merged/Closed | Simulated only |
| CR-03 | Merged/Closed | Checked with a fake HTTP client |
| CR-04 | Merged/Closed | Checked by widget test |

Release v1.1.0 is tagged after the release pull request is reviewed and merged.

## Traceability matrix

| CR | Issue | Branch | Commit | PR | Reviewer | Merge commit | Evidence |
|---|---|---|---|---|---|---|---|
| CR-01 | #12 | `fix/CR-01-streak` | `3326b22` | #17 | putrinaq | `7a6960c` | `docs/evidence/CR-01/` |
| CR-02 | #13 | `adapt/CR-02-model-config` | `1ccfe4f`, `8c41018` | #18 | putrinaq | `33950e1` | `docs/evidence/CR-02/` |
| CR-03 | #14 | `perf/CR-03-tts-cache` | `8d492b4` | #19 | putrinaq | `3da8ab5` | `docs/evidence/CR-03/` |
| CR-04 | #11 | `prev/CR-04-smoke-test` | `e7332b0`, `6e78146` | #16 | Shanyan0219 | `b868a52` | `docs/evidence/CR-04/` |

## Status log

Times are in UTC+8, taken from GitHub and Git.

| Date and time | Item | Event | Evidence |
|---|---|---|---|
| 2026-12-17 10:42 | BL-0 | Baseline tagged at `6a21c6e` | Tag `BL-0-v1.0.0` |
| 2026-12-17 17:28 | SCM plan | Reviewed, approved and merged | PR #10, `dabb49e` |
| 2026-12-17 17:40 | CR-04 | Proposed | Issue #11 |
| 2026-12-17 17:41 | CR-01 | Proposed | Issue #12 |
| 2026-12-17 17:41 | CR-02 | Proposed | Issue #13 |
| 2026-12-17 17:42 | CR-03 | Proposed | Issue #14 |
| 2026-12-17 17:45 | CR-04 | Impact analysis recorded | Comment on issue #11 |
| 2026-12-17 17:47 | CR-01 | Impact analysis recorded | Comment on issue #12 |
| 2026-12-17 17:48 | CR-02 | Impact analysis recorded | Comment on issue #13 |
| 2026-12-17 17:50 | CR-03 | Impact analysis recorded | Comment on issue #14 |
| 2026-12-17 17:58 | CR-01 | Approved | Comment on issue #12 |
| 2026-12-17 17:59 | CR-02 | Approved | Comment on issue #13 |
| 2026-12-17 18:00 | CR-03 | Approved | Comment on issue #14 |
| 2026-12-17 18:00 | CR-04 | Approved | Comment on issue #11 |
| 2026-12-17 18:11 | SCM records | Reviewed, approved and merged | PR #15, `127db5a` |
| 2026-12-17 18:16 | CR-04 | In Progress | `e7332b0`, PR #16 |
| 2026-12-17 19:52 | CR-04 | Reviewed | Comment on PR #16 |
| 2026-12-17 19:52 | CR-04 | Merged/Closed | `b868a52`; issue #11 closed |
| 2026-12-20 02:41 | CR-01 | In Progress | `3326b22`, PR #17 |
| 2026-12-20 02:55 | CR-02 | In Progress | `1ccfe4f`, PR #18 |
| 2026-12-20 03:41 | CR-03 | In Progress | `8d492b4`, PR #19 |
| 2026-12-20 11:04 | CR-01 | Reviewed | Approval on PR #17 |
| 2026-12-20 11:04 | CR-01 | Merged/Closed | `7a6960c`; issue #12 closed |
| 2026-12-20 11:04 | CR-03 | Reviewed | Approval on PR #19 |
| 2026-12-20 11:05 | CR-03 | Merged/Closed | `3da8ab5`; issue #14 closed |
| 2026-12-20 11:05 | CR-02 | Changes requested | Review on PR #18 |
| 2026-12-20 11:09 | CR-02 | Reviewed | `8c41018`; approval on PR #18 |
| 2026-12-20 11:09 | CR-02 | Merged/Closed | `33950e1`; issue #13 closed |

## Deviations from the SCM plan

Recorded here when a CR departs from the plan.

| No. | Deviation | Affected | Action |
|---|---|---|---|
| 1 | The approval of PR #16 is a comment, not a GitHub review approval | CR-04 | PRs #17 to #19 use GitHub review approvals |
| 2 | Status changes after 2026-12-17 17:50 were logged on 2026-12-20, not when they happened | All | Times were taken from GitHub |
| 3 | The reviewer of PR #18 also wrote its second commit, `8c41018` | CR-02 | Another member needs to review `8c41018` |
| 4 | Evidence files were saved after the merges, not before | All | Checks were run on the merged code and saved in `docs/evidence/` |
| 5 | CR-01 was checked by unit test, not on a test account. CR-03 was checked with a fake HTTP client, not the real API | CR-01, CR-03 | Recorded as limitations in the CR records |
