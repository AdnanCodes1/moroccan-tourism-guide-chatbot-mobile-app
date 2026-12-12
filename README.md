# Morocco Travel Assistant

Flutter mobile client for the existing Moroccan tourism chatbot API. The
backend is not included in this project.

## Source tree

```text
lib/
  core/
    config/       API config, app dependencies, and guarded router
    l10n/         locale persistence, en/fr/ar ARBs, generated localizations
    network/      Dio client, auth interceptor, typed failures
    storage/      secure access-token storage
    theme/        light/dark Moroccan palette and persisted theme mode
    widgets/      shared language, theme, empty, and error views
  features/
    auth/         data, domain, and login/register/session presentation
    chat/         chat, paged messages, source links, and feedback
    conversations/ paged history, rename/delete, and summaries
    profile/      account details, language/theme settings, and confirmed logout
    admin/        role-guarded admin dashboard, users, conversations, feedback,
                  analytics, settings, documents, and ingestion
test/
  admin_ingestion_widget_test.dart
  admin_route_guard_test.dart
  admin_test_support.dart
  admin_users_widget_test.dart
  auth_interceptor_test.dart
  chat_retry_widget_test.dart
  conversation_history_widget_test.dart
  message_merge_test.dart
  phase2_widget_test_support.dart
  profile_screen_test.dart
  theme_contrast_test.dart
android/app/src/debug/
  AndroidManifest.xml
  res/xml/network_security_config.xml
```

## Run

1. Install Flutter stable (Dart 3) and an Android emulator or iOS simulator.
2. Resolve packages and generate model/localization sources:

   ```sh
   flutter pub get
   dart run build_runner build
   flutter gen-l10n
   ```

3. Run with the emulator default API address:

   ```sh
   flutter run
   ```

   Override the API root when needed (the client appends `/api/v1`):

   ```sh
   flutter run --dart-define=API_BASE_URL=http://192.168.1.20:8080
   ```

   Android debug builds allow cleartext HTTP for emulator and LAN development.
   Release builds do not enable that debug network policy.

4. Run checks:

   ```sh
   flutter analyze
   flutter test
   ```

## Current features

- `lib/core`: API configuration, networking, secure token persistence,
  localization, themes, and shared widgets.
- `lib/features/auth`: user/auth models, API/repository, session state, and
  login/register/restore screens.
- `lib/features/chat`: single-response chat, paged message recovery, source
  links, and session-local feedback.
- `lib/features/conversations`: paged history, rename/delete, and summaries.
- `lib/features/admin`: role-guarded admin area (`/admin/dashboard`,
  `/admin/users`, `/admin/users/:userId`, `/admin/conversations`,
  `/admin/conversations/:conversationId/messages`, `/admin/feedback`,
  `/admin/analytics`, `/admin/settings`, `/admin/documents`,
  `/admin/ingestion`), accessible only when `roles` contains `ROLE_ADMIN`.
  Includes dashboard counters/charts, user search/filters/status & role
  updates (blocking self-disable/self-demotion), filtered conversation &
  message inspection, feedback list, analytics & AI usage breakdown, read-only
  settings, document filters/reindex/delete, and `.jsonl` ingestion (20 MiB
  limit, upload progress, 3s polling, and job history).
- Locale and theme selections persist in app preferences; only the access token
  is stored in secure storage. Refresh cookies persist in the app documents
  directory.

Chat uses single JSON responses (not streaming). Conversation history is
paginated; messages load newest pages first while remaining oldest-first in the
display. If generation fails, the app warns that the user message may already
have been saved and checks recent messages before retrying an existing
conversation. Feedback is available on persisted assistant messages only.
