# Đọc Truyện

An online story reading app built with **Flutter** — runs smoothly on Android and the Web.

![Home screen](docs/screenshot.png)

## Features

- Sign in / sign up, password recovery via email
- Home: ad banners, category filter, new stories
- Story reader, search, favorites, ratings & comments
- Share stories
- Administration: manage stories and accounts (Admin)
- Bilingual UI (Vietnamese – English)

## Tech stack

Flutter • Firebase (Auth, Realtime Database, Hosting) • Riverpod • go_router

## Architecture

```
lib/
├── main.dart
├── app/                    # App bootstrap, router, DI, state, locale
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
