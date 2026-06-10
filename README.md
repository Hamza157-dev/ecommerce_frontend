# Ecommerce User App

A full-featured Flutter e-commerce mobile application with clean architecture, BLoC state management, Stripe payments, and Firebase push notifications.

---

## Features

- **Authentication** — Register, login, email OTP verification, forgot/reset password, JWT refresh tokens
- **Product Catalog** — Browse, search, and filter products with cached image loading
- **Shopping Cart** — Add/remove items, update quantities, checkout flow
- **Orders** — Order history, order details, status tracking, invoice download, cancellation
- **Payments** — Stripe card payments with refund support
- **Reviews** — Create, update, and delete product reviews with ratings
- **Favorites** — Save and manage favorite products
- **Notifications** — Firebase Cloud Messaging with local notification display
- **Profile** — View and edit user profile
- **Offline Awareness** — Network connectivity detection with graceful degradation
- **Role-based UI** — Separate views for regular users and providers/admins

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter 3 / Dart 3 |
| State Management | `flutter_bloc` (BLoC pattern) |
| Networking | `dio` with custom auth, refresh-token, and logging interceptors |
| Routing | `go_router` |
| Code Generation | `freezed` + `json_serializable` |
| Dependency Injection | `get_it` |
| Secure Storage | `flutter_secure_storage` |
| Payments | `flutter_stripe` |
| Push Notifications | `firebase_messaging` + `flutter_local_notifications` |
| Fonts & Images | `google_fonts` + `cached_network_image` |

---

## Architecture

The project follows **Clean Architecture** with a feature-first folder structure:

```
lib/
├── core/                    # Shared infrastructure
│   ├── constants/           # API endpoints, keys, dimensions, text
│   ├── di/                  # GetIt dependency injection setup
│   ├── networking/          # Dio client, interceptors, error handling
│   ├── routes/              # GoRouter configuration
│   ├── services/            # Auth, FCM, notifications, error display
│   ├── storage/             # Secure & local cache abstractions
│   ├── themes/              # Light/dark theme, colors, text styles
│   └── utils/               # Validators, JWT utils, date/string helpers
│
└── features/
    ├── auth/
    ├── products/
    ├── cart/
    ├── orders/
    ├── payments/
    ├── reviews/
    ├── favorites/
    ├── notifications/
    ├── profile/
    ├── manage_products/     # Provider/admin
    └── manage_orders/       # Provider/admin
```

Each feature is self-contained and follows the same layered pattern:

```
feature/
├── data/
│   ├── datasources/         # Remote API calls (Dio)
│   ├── models/              # JSON-serializable data models
│   └── repositories/        # Repository implementations
├── domain/
│   ├── entities/            # Business logic entities
│   └── repositories/        # Abstract repository interfaces
└── presentation/
    ├── bloc/                # BLoC events, states, and logic
    └── pages/               # Screens and widgets
```

---

## Getting Started

### Prerequisites

- Flutter SDK `>=3.10.1`
- Dart SDK `>=3.10.1`
- Android Studio or Xcode (for device targets)
- A Firebase project
- A Stripe account

### 1. Clone the repository

```bash
git clone <repo-url>
cd ecommerce_user
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run code generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Configure Firebase

**Android:**
1. Go to your Firebase console → Project settings → Add Android app
2. Download `google-services.json`
3. Place it at `android/app/google-services.json`

**iOS:**
1. Go to your Firebase console → Project settings → Add iOS app
2. Download `GoogleService-Info.plist`
3. Place it at `ios/Runner/GoogleService-Info.plist`

### 5. Configure Stripe

Copy the example defines file and fill in your keys from the [Stripe Dashboard](https://dashboard.stripe.com/apikeys):

```bash
cp .dart_defines.example .dart_defines
```

Then edit `.dart_defines`:

```json
{
  "STRIPE_PUBLISHABLE_KEY": "pk_test_YOUR_KEY_HERE",
  "STRIPE_MERCHANT_IDENTIFIER": "merchant.com.yourapp"
}
```

> `.dart_defines` is gitignored and never committed. `.dart_defines.example` is the safe placeholder committed to the repo.

### 6. Configure the API base URL

Open [lib/core/constants/api_constants.dart](lib/core/constants/api_constants.dart) and set your backend URL:

```dart
static const String baseUrl = 'https://your-backend.vercel.app/api';
```

---

## Running the App

All run and build commands must pass `.dart_defines` so the Stripe key is injected:

```bash
# Debug
flutter run --dart-define-from-file=.dart_defines

# Release (Android)
flutter build apk --release --dart-define-from-file=.dart_defines

# Release (iOS)
flutter build ipa --release --dart-define-from-file=.dart_defines
```

---

## Security Notes

- Auth tokens are stored using `flutter_secure_storage` (Keychain on iOS, EncryptedSharedPreferences on Android)
- `google-services.json` and `GoogleService-Info.plist` are excluded from version control via `.gitignore`
- API keys and sensitive constants should be injected via `--dart-define` for production builds rather than hardcoded

---

## Backend

This app connects to a REST API backend. The full endpoint reference is defined in [lib/core/constants/api_constants.dart](lib/core/constants/api_constants.dart).
