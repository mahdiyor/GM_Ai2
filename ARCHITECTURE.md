# Architecture

    Flutter app                         FastAPI backend
    presentation -> application         API -> services -> AIProvider -> vendor
          |             |                          |
          +--> domain <-+                       PostgreSQL
                 ^
               data (Dio, local DB)

- `domain` is plain Dart with no Flutter imports.
- `ChatRepository` is the only way the UI gets replies. A future local inference
  engine is another implementation of it. The app does not work offline today.
- AI vendor keys exist only in the backend environment.
- The app knows one setting: `API_BASE_URL`. Release builds require HTTPS.

## Phases
1. Architecture (this one)
2. UI/UX
3. Navigation, localization, saved settings
4. Chat, local history
5. Backend: auth, database, rate limits, streaming
6. AI provider
7. Testing and fixes
8. APK and release signing
