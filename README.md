# Beauty Write Application

Beauty Write Application is a Flutter-based stationery shopping app built for mobile and desktop platforms. It provides a smooth customer experience for browsing stationery products, managing a wallet, placing orders, and handling user authentication, while also including an admin flow for adding new products to the catalog.

## Overview

This project uses Firebase for authentication, Firestore for cloud data storage, Firebase Storage for product image uploads, and Stripe for wallet top-ups. The app is designed around a simple e-commerce flow for stationery products such as paper items, writing tools, colour products, office supplies, and markers.

## Features

- User sign up and sign in with Firebase Authentication
- Welcome and onboarding flow for first-time users
- Product browsing by category
- Product detail view
- Shopping cart and checkout flow
- Wallet balance management
- Stripe-based wallet top-up
- Firestore-backed product and cart data
- Admin login and product upload panel
- Firebase Storage image upload for new stationery items
- Shared preferences for storing local user session data

## Tech Stack

- Flutter
- Dart
- Firebase Core
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- Stripe
- Shared Preferences
- HTTP

## Project Structure

```text
lib/
|- admin/         # Admin login and product management screens
|- models/        # Data models
|- pages/         # User-facing screens
|- service/       # Firebase, API, local storage, and helper services
|- widget/        # Shared UI constants, themes, and widgets
|- main.dart      # Application entry point
```

## Main Screens

- `Welcome` and onboarding screens
- User authentication screens
- Home screen with stationery categories
- Product details page
- Wallet page
- Order/cart page
- Profile and settings pages
- Admin login and add stationery page

## Firebase Collections Used

The app currently works with Firestore collections similar to the following:

- `users`
- `Admin`
- `Paper Products`
- `Writing Products`
- `Colour Products`
- `School Products`
- `Office Products`
- `Markers`

Each user document also contains a `Cart` subcollection.

## Prerequisites

Before running the project, make sure you have:

- Flutter SDK installed
- Dart SDK installed
- Android Studio or VS Code with Flutter support
- A configured Firebase project
- A Stripe account for payment integration

## Setup Instructions

1. Clone the repository:

```bash
git clone <your-repository-url>
cd beauty_write_application
```

2. Install dependencies:

```bash
flutter pub get
```

3. Configure Firebase:

- Create a Firebase project
- Enable Authentication
- Enable Cloud Firestore
- Enable Firebase Storage
- Add your Android, iOS, or web app to Firebase
- Place the required Firebase config files in the platform folders

Common files include:

- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`

4. Configure Stripe keys:

Update the placeholders in `lib/widget/app_constant.dart`:

```dart
String publishableKey = "YOUR_STRIPE_PUBLISHABLE_KEY";
String secretKey = "YOUR_STRIPE_SECRET_KEY";
```

5. Run the app:

```bash
flutter run
```

## Important Note

The current implementation stores Stripe keys directly in the client project for development convenience. In a production-ready version, the Stripe secret key should never be stored in the app. It should be moved to a secure backend service.

## Sample Admin Login Flow

The admin login checks credentials from the `Admin` Firestore collection. Make sure this collection exists and contains documents with fields like:

- `id`
- `password`

## Assets Included

The app uses:

- Product and UI images from the `images/` folder
- Promotional offers data from `assets/offers.json`
- Custom `Poppins` font from the `fonts/` folder

## Build Commands

```bash
flutter analyze
flutter test
flutter build apk
```

## Future Improvements

- Move Stripe payment intent creation to a secure backend
- Add stronger form validation
- Improve checkout validation for low wallet balance
- Add order history persistence
- Add product search and filtering
- Add better admin role management

## Author

This project was developed as part of a mobile application development assignment.
