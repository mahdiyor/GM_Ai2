# GM AI

Android AI assistant (Persian and English). Flutter app in `app/`, FastAPI server in `backend/`.

## Status: Phase 2 (UI)
The interface is built. No AI provider is connected and chats are not saved. See `docs/ARCHITECTURE.md`.

## Build the APK with GitHub Actions
1. Create a GitHub repository and upload the contents of this folder, including the hidden `.github` folder.
2. Open the Actions tab and wait for the "CI" run to finish.
3. Download the `gm-ai-debug-apk` artifact, unzip it and install the APK.

## Build on your computer
Needs Flutter 3.47.x, Android SDK and JDK 17.

    cd app
    flutter create --platforms=android --org com.gmai --project-name gm_ai .
    flutter pub get
    flutter test
    flutter build apk --debug --dart-define=API_BASE_URL=https://your-server.example

## Run the backend (Python 3.12)

    cd backend
    python -m venv .venv && source .venv/bin/activate
    pip install -r requirements.txt
    cp .env.example .env
    uvicorn app.main:app --reload
    pytest
