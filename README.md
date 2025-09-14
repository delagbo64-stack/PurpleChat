# PurpleChat (Flutter) - Starter Project

This is a ready-to-configure Flutter project skeleton for **PurpleChat** including:
- Firebase Auth, Firestore, Storage, Cloud Messaging integration (placeholders)
- Text messaging, image sharing
- Voice messaging (record & playback via flutter_sound)
- Group chats (Firestore-based)
- Group video calls using Agora (placeholders for App ID and token)
- PurpleBot AI integration (placeholder for OpenAI API key)

***Important:*** This is a skeleton with working code structure and implementation points.
You MUST add your Firebase `google-services.json`, Agora App ID (and token implementation), and OpenAI API key.

## How to use

1. Extract the zip and open the folder in your IDE (Android Studio or VS Code).
2. Run `flutter pub get`.
3. Add your Firebase `google-services.json` into `android/app/`.
4. Put your Agora App ID in `lib/config.dart`.
5. Put your OpenAI API key in `lib/config.dart` (or use environment variables).
6. Run on a device: `flutter run`.

Files of interest:
- `lib/main.dart` - app entry
- `lib/screens/` - UI screens
- `lib/services/` - Firebase, call, PurpleBot services
- `lib/widgets/` - reusable widgets
- `pubspec.yaml` - dependencies

See in-code comments for places to add keys and configure platform native files (Android/iOS).
