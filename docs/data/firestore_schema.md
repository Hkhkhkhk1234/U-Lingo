# Firestore schema

Collections and fields used by the code at baseline `BL-0-v1.0.0`. This was derived from the source code, not from the live database. Field names and types must not change without an approved CR.

## `users/{uid}`

| Field | Type | Notes |
|---|---|---|
| `name` | string | |
| `email` | string | |
| `role` | string | `student`; set at sign-up only |
| `selectedLanguage` | string | Set on the language selection screen |
| `streak` | number (integer) | Starts at 0. **CR-01** |
| `lastAccessDate` | string (ISO 8601, local time) | Not a Timestamp. **CR-01** |
| `currentLevel` | number (integer) | Starts at 1 |
| `completedLevels` | array of integers | Holds `levelId` values |
| `achievements` | array of strings | |
| `createdAt` | timestamp | |

`streak` and `lastAccessDate` are written by `login_screen.dart`, `language_selection_screen.dart`, `dashboard_screen.dart` and `profile_screen.dart`. `streak` is also read by `reports_screen.dart` and `students_management_screen.dart`.

## `admins/{uid}`

| Field | Type | Notes |
|---|---|---|
| `name` | string | |
| `email` | string | |
| `role` | string | `admin` |
| `createdAt` | timestamp | |

## `levels/{autoId}`

| Field | Type | Notes |
|---|---|---|
| `levelId` | number (integer) | Level number shown to users |
| `title` | string | |
| `description` | string | |
| `quizzes` | array of maps | `audio`, `question`, `options` (array), `correct` |
| `pronunciations` | array of maps | `word`, `pinyin`, `translation`, `tips` |
| `createdAt` | timestamp | Set when the level is created |
| `updatedAt` | timestamp | |
