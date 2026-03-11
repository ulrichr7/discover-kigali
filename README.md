# discover-kigaliDiscover Kigali

A Flutter mobile app for Kigali residents to find essential services, leisure spots, and lifestyle locations with real-time CRUD, maps, and user authentication.

Features

Firebase email/password authentication with email verification

User profiles stored in Firestore

Create, read, update, and delete location listings in real-time

Search and filter listings by name or category

Detailed listing pages with Google Maps integration and navigation

Bottom navigation: Directory, My Listings, Map, Settings

State management using Provider / Riverpod / Bloc

Setup

Clone the repo:

git clone <repo_url>
cd discover_kigali
flutter pub get

Configure Firebase:

Enable Email/Password Auth

Add Android/iOS apps and download google-services.json / GoogleService-Info.plist

Enable Cloud Firestore

Run the app:

flutter run
App Structure
lib/
 ├── main.dart
 ├── models/      # Listing & User models
 ├── services/    # Firebase Auth & Firestore
 ├── providers/   # State management
 ├── screens/     # Directory, My Listings, Map, Settings
 └── widgets/     # Reusable UI components
Listings (CRUD)

Each listing includes:

Name, Category, Address, Contact, Description, Coordinates, CreatedBy UID, Timestamp

Users can create, update, delete, and view listings in real-time. Changes reflect automatically through state management.

Navigation & Settings

BottomNavigationBar: Directory, My Listings, Map, Settings

Settings: View profile & toggle location notifications

Future Improvements

Ratings & reviews

Push notifications

Offline support

Advanced filtering