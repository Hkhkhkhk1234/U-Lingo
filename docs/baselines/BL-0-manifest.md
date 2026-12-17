# Baseline BL-0 manifest

| Field | Value |
|---|---|
| Tag | `BL-0-v1.0.0` (annotated) |
| Commit | `6a21c6ed4e144572c9035dc7c822f2426e2a3da0` |
| Commit date | 2026-11-26 |
| Tag date | 2026-12-17 |
| App version | `1.0.0+1` in `pubspec.yaml` |
| Files tracked | 140 |
| Contents | Original U-Lingo code, before any SCM file or CR |

## Controlled files

The blob hash identifies the exact content of each file at the baseline.

| File | CR | Blob hash |
|---|---|---|
| `lib/screens/dashboard_screen.dart` | CR-01 | `981a4da1443a` |
| `lib/screens/chatbot_screen.dart` | CR-02 | `86546e0e2581` |
| `lib/services/elevenlabs_service.dart` | CR-03 | `44cd904c0acd` |
| `test/widget_test.dart` | CR-04 | `26d61bdd453e` |
| `.env.example` | CR-02 | `91830ed780f8` |
| `lib/main.dart` | None (frozen) | `1494abf81429` |
| `lib/firebase_options.dart` | None (frozen) | `f48ebdbd4714` |
| `firebase.json` | None (frozen) | `d02156625c61` |
| `pubspec.yaml` | Release | `033c69c56029` |
| `pubspec.lock` | None | `523663e2058a` |

## Retrieve and verify

```
git checkout BL-0-v1.0.0
git rev-parse BL-0-v1.0.0^{commit}
git ls-tree -r BL-0-v1.0.0
```

## Known issues at this baseline

- Streak counts 24-hour periods instead of calendar days (CR-01).
- Chatbot model is hard-coded (CR-02).
- Every text-to-speech play sends a new request (CR-03).
- The widget test does not compile (CR-04).
- Git history before this commit (`ebe1c2d`, `cfbc76f`) contains old API keys. The group reported them revoked on 2026-12-17.
