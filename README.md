TodoList App (Flutter + Firebase)

This is a simple and efficient TodoList application built using Flutter and Firebase.
It supports real-time task management with Firebase Authentication and Cloud Firestore for data storage.

Features:-
* User authentication (sign-in and sign-up)
* Add, edit, and delete tasks
* Mark tasks as completed
* Firebase-backed real-time updates
* Clean UI built with Flutter
* Cross-platform support (Android, iOS, Web, Desktop)
  
Tech Stack:-
* Frontend: Flutter (Dart)
* Backend: Firebase
* State Management: Provider / Riverpod (if applicable)
* Database: Cloud Firestore


Project Structure:-

todolist/
│
├── lib/
│   ├── main.dart
│   ├── pages/
│   ├── models/
│   └── services/
│
├── android/
├── ios/
├── web/
└── README.md

Firebase Configuration
Firebase configuration files are intentionally excluded from this repository for security purposes:
android/app/google-services.json
ios/Runner/GoogleService-Info.plist

To run this project locally:
* Create a Firebase project.
* Enable Firebase Authentication and Firestore Database.
* Add your Android and iOS apps to Firebase.
* Download the required config files and place them in:
* android/app/google-services.json
* ios/Runner/GoogleService-Info.plist


Getting Started:-

Prerequisites:-
* Flutter SDK installed
* Firebase CLI (optional)
* Dart enabled editor (VS Code or Android Studio)
* Installation
* Clone the repository
* Install dependencies:
* flutter pub get
* Run the project:
* flutter run
* Build and Release

  
To generate a release build:-
flutter build apk
flutter build ios
