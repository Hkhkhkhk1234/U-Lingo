# Baseline BL-1 manifest

| Field | Value |
|---|---|
| Tag | `v1.1.0` (annotated), created after the release pull request is merged |
| Commit | The commit that `v1.1.0` points to |
| App version | `1.1.0+2` in `pubspec.yaml` |
| Previous baseline | `BL-0-v1.0.0` |
| Contents | BL-0 plus CR-01, CR-02 (simulated), CR-03 and CR-04 |

## Controlled files

The blob hash identifies the exact content of each file.

| File | CR | Blob hash |
|---|---|---|
| `lib/screens/dashboard_screen.dart` | CR-01 | `ffd149b163ef` |
| `test/streak_logic_test.dart` | CR-01 | `83b40b7a6227` |
| `lib/screens/chatbot_screen.dart` | CR-02 | `c954c82312d9` |
| `.env.example` | CR-02 | `b0fe2de29ddf` |
| `lib/services/elevenlabs_service.dart` | CR-03 | `cac447b8bac2` |
| `test/widget_test.dart` | CR-04 | `b9358ed3dcd3` |
| `lib/main.dart` | None (frozen) | `1494abf81429` |
| `lib/firebase_options.dart` | None (frozen) | `f48ebdbd4714` |
| `firebase.json` | None (frozen) | `d02156625c61` |
| `pubspec.yaml` | Release | `abd19717ce27` |
| `pubspec.lock` | None | `523663e2058a` |

## Retrieve and verify

```
git checkout v1.1.0
git rev-parse v1.1.0^{commit}
git ls-tree -r v1.1.0
```

## Known issues at this baseline

- CR-02 is simulated. The hard-coded chatbot model was no longer in OpenRouter's public list on 2026-12-17, so the chatbot may not reply.
- Git history before BL-0 (`ebe1c2d`, `cfbc76f`) contains old API keys. The group reported them revoked on 2026-12-17.
