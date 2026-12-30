# Đọc Truyện

Ứng dụng đọc truyện trực tuyến, phát triển bằng **Flutter** — chạy mượt trên Android và Web.

![Màn hình chính](docs/screenshot.png)

## Tính năng

- Đăng nhập / đăng ký tài khoản, khôi phục mật khẩu qua email
- Trang chủ: banner quảng cáo, bộ lọc chuyên mục, truyện mới
- Đọc truyện, tìm kiếm, yêu thích, đánh giá & bình luận
- Chia sẻ truyện
- Quản trị: quản lý truyện và tài khoản (Admin)
- Giao diện song ngữ Việt – Anh

## Công nghệ

Flutter • Firebase (Auth, Realtime Database, Hosting) • Riverpod • go_router

## Kiến trúc

```
lib/
├── main.dart
├── app/                    # Khởi tạo app, router, DI, state, locale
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
