# My Books

A small app to manage a list of books: add, view, edit and delete.

## Data option
Option B: Firebase Cloud Firestore (collection `books`, set up with the FlutterFire CLI).
`firebase_options.dart` is generated on your machine and is not part of the repository.

## How to run
1. Create a Firebase project and a Firestore database in test mode (console.firebase.google.com).
2. Install the tools and connect the app:

        dart pub global activate flutterfire_cli
        flutter create .
        flutterfire configure
        flutter pub get
        flutter run -d chrome --web-port 5000

The fixed web port keeps the saved setting between runs. Android and iOS also work.

## Tests
    flutter test

(Tests use `fake_cloud_firestore`, so they need no internet.)

## Structure
Model in `lib/models`, data access in `lib/services`, shared state (`ChangeNotifier` with `provider`, fed by a Firestore stream)
in `lib/state`, screens in `lib/screens`. The sort order is saved with `shared_preferences`.

## Screenshots
| List | Form | Detail |
|---|---|---|
| ![](screenshots/list.png) | ![](screenshots/form.png) | ![](screenshots/detail.png) |

| Error or loading state | Empty state |
|---|---|
| ![](screenshots/error.png) | ![](screenshots/empty.png) |

## Reflection
- Hardest: keeping the list, detail and form in agreement after each change.
- To improve: add search and user accounts with Firestore security rules.

## Database
Screenshot of the Firestore console: `screenshots/firestore.png`
