# Đọc Truyện (Flutter)

> 🌐 **English**: [README.en.md](README.en.md)

Ứng dụng đọc truyện trực tuyến đa nền tảng (Android, Web), được **phát triển bằng Flutter** với kiến trúc sạch (Clean Architecture) và đa ngôn ngữ (Tiếng Việt / English).

## ✨ Tính năng

- Đăng nhập / đăng ký tài khoản, quên mật khẩu (gửi link reset về email)
- Trang chủ: banner quảng cáo (bấm vào nhảy tới truyện), bộ lọc chuyên mục, truyện mới
- Đọc truyện (tiêu đề + nội dung), tìm kiếm theo tên
- Yêu thích truyện (thêm/bỏ, đếm lượt), đánh giá / bình luận
- Chia sẻ truyện
- **Admin**: thêm / sửa / xóa truyện, quản lý tài khoản (thêm, sửa, xóa, phân quyền)
- **Đa ngôn ngữ** EN/VI: tự theo ngôn ngữ máy + đổi thủ công trong app (có nhớ lựa chọn)

## 🏗 Kiến trúc (Clean Architecture)

```
lib/
├── main.dart
├── app/                    # Khởi tạo app, router, DI, state controllers, locale
│   ├── app.dart
│   ├── app_router.dart     # go_router + guard đăng nhập / phân quyền Admin
│   ├── providers.dart      # Chọn nguồn dữ liệu (Firebase hoặc Demo)
│   ├── auth_controller.dart
│   ├── data_controllers.dart
│   └── locale_controller.dart
├── core/                   # Cấu hình, hằng số, theme, validator, exception
├── data/
│   ├── models/             # Account, Story, Rating, Favorite, BannerItem
│   ├── datasources/demo/   # Dữ liệu mẫu
│   └── repositories/       # DemoRepository + FirebaseRepository
├── domain/
│   └── repositories/       # Interface nghiệp vụ (Auth, Story)
├── features/               # Mỗi màn hình theo feature
│   ├── auth/ home/ story/ ratings/ search/ favorites/
│   ├── all_stories/ profile/ admin/ about/
├── l10n/                   # app_en.arb, app_vi.arb (i18n)
└── shared/widgets/         # Widget dùng chung
```

**Công nghệ:** Flutter • Riverpod (state) • go_router (điều hướng) • Firebase Auth + Realtime Database + Hosting • intl/gen-l10n (i18n) • share_plus • cached_network_image

## 🚀 Chạy ứng dụng

### Chế độ Demo (mặc định khi chưa cấu hình Firebase)

```bash
flutter pub get
flutter run -d chrome        # hoặc chọn thiết bị trong Android Studio
```

**Tài khoản demo:**

| Vai trò | Email | Mật khẩu |
|---|---|---|
| Admin | `admin@doctruyen.vn` | `admin123` |
| Người dùng | `quyen@doctruyen.vn` | `123456` |

### Chế độ Firebase

1. Tạo Firebase project tại https://console.firebase.google.com
2. Bật **Authentication** (Email/Password) và **Realtime Database**
3. Cấu hình: `dart pub global activate flutterfire_cli` → `flutterfire configure` (chọn android + web)
4. Bật Firebase trong `lib/core/config/app_config.dart`: `static const bool useFirebase = true;`
5. Chạy lại app. Tài khoản đầu tiên đăng ký từ app sẽ tự động là **Admin**.

## 🗄 Cấu trúc Realtime Database (key tiếng Anh)

`accounts/<username>` • `stories/<title>` • `favorites/<pushId>` • `ratings/<pushId>` • `banners/<key>`

Field: `username/password/email/role`, `title/content/imageUrl/favoriteCount/createdAt/category`, `storyTitle`, `id`

## 🖼 Quản lý ảnh (bìa truyện / banner)

Ảnh host trên **Firebase Hosting** của chính ứng dụng. Thư mục làm việc: `hosting/` trong dự án.

- **Bìa truyện**: `hosting/covers/` → URL `https://doctruyenflutter.web.app/covers/<tên file>`
- **Banner**: `hosting/banners/` → URL `https://doctruyenflutter.web.app/banners/<tên file>`
- **Thay ảnh**: đè đúng tên file cũ rồi deploy; **thêm ảnh mới**: thêm file, deploy, dán URL vào app khi thêm/sửa truyện

```bash
cd hosting
firebase deploy --only hosting --project doctruyenflutter
```

> Tên file: chữ thường không dấu, dùng `-` thay khoảng trắng. Bìa khổ dọc 3:4, banner khổ ngang 597:335.

## 🌐 Đa ngôn ngữ (i18n)

- File nguồn: `lib/l10n/app_en.arb` (mẫu) và `lib/l10n/app_vi.arb`
- Sinh code: `flutter gen-l10n` (tự chạy khi build) → class `AppLocalizations`
- Dùng: `AppLocalizations.of(context)!.login`
- Thêm ngôn ngữ mới: copy `app_en.arb` → `app_xx.arb` (sửa `@@locale`) → gen-l10n → thêm lựa chọn trong màn hình chọn ngôn ngữ

## 🧪 Kiểm tra

```bash
flutter analyze      # 0 issues
flutter build web    # build web thành công
```
