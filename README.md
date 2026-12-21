# CheapCarParts SA — Android + Website starter

A Flutter starter marketplace UI for South African car-part documents. One codebase can target Android phones and web browsers on phones/PCs.

## Current demo
- Responsive marketplace page and search/filter
- Example manuals, wiring diagrams, catalogues and checklist
- Example prices in ZAR
- Upload/download buttons explain what needs connecting

**This is a starter prototype, not a live store yet.** The sample listings are not actual files and payment/download actions are not active.

## Run locally
1. Install Flutter SDK and Android Studio (for Android) or Chrome (for web).
2. In this folder run: `flutter pub get`
3. Website: `flutter run -d chrome`
4. Android: connect a phone with USB debugging enabled, then `flutter run` (or create an emulator).

## Build releases
- Android APK: `flutter build apk --release`
- Android Play Store bundle: `flutter build appbundle --release`
- Website: `flutter build web --release`
  Upload the generated `build/web` folder to a web host such as Firebase Hosting.

## To make it production-ready
1. Create a Firebase project and enable Authentication, Firestore and Storage.
2. Add platform Firebase configuration with FlutterFire CLI (`flutterfire configure`).
3. Implement sign-in, seller profiles, metadata records, secure PDF/image upload, and access-controlled download URLs.
4. Set Firebase Storage/Firestore security rules so sellers can edit only their own listings and paid files cannot be accessed without purchase.
5. Connect a South African-supported payment provider (for example PayFast) and verify payment server-side before releasing paid files.
6. Add admin moderation, document copyright checks, reporting, refunds and privacy/terms pages.
7. Test, then publish the Android app through Google Play Console and deploy the web build to hosting.

## Suggested document fields
`title`, `make`, `model`, `yearRange`, `engine`, `category`, `description`, `priceZar`, `sellerUid`, `storagePath`, `createdAt`, `approved`, `isFree`.
