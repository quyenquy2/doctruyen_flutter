# Đọc Truyện (Flutter)

> 🇻🇳 **Tiếng Việt**: [README.md](README.md)

A cross-platform online story reading app (Android, Web), **developed with Flutter**, following Clean Architecture and supporting multiple languages (English / Vietnamese).

## ✨ Features

- Login / register, forgot password (reset link sent by email)
- Home: ad banners (tap to open the story), category filter, new stories
- Story reader (title + content), search by title
- Favorites (add/remove, counter), ratings / comments
- Share stories
- **Admin**: add / edit / delete stories, manage accounts (add, edit, delete, roles)
- **i18n** EN/VI: follows the device language + manual switch in the app (remembered)

## 🏗 Architecture (Clean Architecture)

```
lib/
├── main.dart
├── app/                    # App bootstrap, router, DI, state controllers, locale
│   ├── app.dart
│   ├── app_router.dart     # go_router + login / admin guards
│   ├── providers.dart      # Data source selection (Firebase or Demo)
│   ├── auth_controller.dart
│   ├── data_controllers.dart
│   └── locale_controller.dart
├── core/                   # Config, constants, theme, validators, exceptions
├── data/
│   ├── models/             # Account, Story, Rating, Favorite, BannerItem
│   ├── datasources/demo/   # Sample data
│   └── repositories/       # DemoRepository + FirebaseRepository
├── domain/
│   └── repositories/       # Business interfaces (Auth, Story)
├── features/               # Feature-first screens
│   ├── auth/ home/ story/ ratings/ search/ favorites/
│   ├── all_stories/ profile/ admin/ about/
├── l10n/                   # app_en.arb, app_vi.arb (i18n)
└── shared/widgets/         # Shared widgets
```

**Tech:** Flutter • Riverpod (state) • go_router (navigation) • Firebase Auth + Realtime Database + Hosting • intl/gen-l10n (i18n) • share_plus • cached_network_image

## 🚀 Getting started

### Demo mode (default, no Firebase config needed)

```bash
flutter pub get
flutter run -d chrome        # or pick a device in Android Studio
```

**Demo accounts:**

| Role | Email | Password |
|---|---|---|
| Admin | `admin@doctruyen.vn` | `admin123` |
| User | `quyen@doctruyen.vn` | `123456` |

### Firebase mode

1. Create a Firebase project at https://console.firebase.google.com
2. Enable **Authentication** (Email/Password) and **Realtime Database**
3. Configure: `dart pub global activate flutterfire_cli` → `flutterfire configure` (select android + web)
4. Enable Firebase in `lib/core/config/app_config.dart`: `static const bool useFirebase = true;`
5. Run the app again. The **first account** registered in the app becomes **Admin** automatically.

## 🗄 Realtime Database structure (English keys)

`accounts/<username>` • `stories/<title>` • `favorites/<pushId>` • `ratings/<pushId>` • `banners/<key>`

Fields: `username/password/email/role`, `title/content/imageUrl/favoriteCount/createdAt/category`, `storyTitle`, `id`

## 🖼 Managing images (covers / banners)

Images are hosted on the app's **Firebase Hosting**. Working folder: `hosting/` in the project.

- **Story covers**: `hosting/covers/` → URL `https://doctruyenflutter.web.app/covers/<file>`
- **Banners**: `hosting/banners/` → URL `https://doctruyenflutter.web.app/banners/<file>`
- **Replace**: overwrite the same filename then deploy; **add new**: add the file, deploy, paste the URL when adding/editing a story

```bash
cd hosting
firebase deploy --only hosting --project doctruyenflutter
```

> Naming: lowercase, no accents, use `-` instead of spaces. Covers: portrait 3:4. Banners: landscape 597:335.

## 🌐 Internationalization (i18n)

- Source files: `lib/l10n/app_en.arb` (template) and `lib/l10n/app_vi.arb`
- Generate code: `flutter gen-l10n` (runs automatically on build) → `AppLocalizations` class
- Usage: `AppLocalizations.of(context)!.login`
- Add a language: copy `app_en.arb` → `app_xx.arb` (update `@@locale`) → gen-l10n → add an option in the language picker

## 🧪 Checks

```bash
flutter analyze      # 0 issues
flutter build web    # web build succeeds
```
