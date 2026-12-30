// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Đọc Truyện';

  @override
  String get login => 'Đăng nhập';

  @override
  String get loginSubtitle => 'Đăng nhập để tiếp tục';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mật khẩu';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get noAccount => 'Chưa có tài khoản?';

  @override
  String get haveAccount => 'Đã có tài khoản?';

  @override
  String get register => 'Đăng ký';

  @override
  String get backToLogin => 'Quay lại đăng nhập';

  @override
  String get registerTitle => 'Tạo tài khoản';

  @override
  String get registerSubtitle => 'Tham gia cộng đồng đọc truyện';

  @override
  String get username => 'Tên tài khoản';

  @override
  String get confirmPassword => 'Nhập lại mật khẩu';

  @override
  String get registerSuccess => 'Đăng ký thành công, mời bạn đăng nhập';

  @override
  String get forgotTitle => 'Quên mật khẩu';

  @override
  String get forgotSubtitle =>
      'Chúng tôi sẽ gửi link đặt lại mật khẩu về email của bạn';

  @override
  String get sendResetLink => 'Gửi link đặt lại';

  @override
  String get resetLinkSent =>
      'Link đặt lại mật khẩu đã được gửi về email của bạn';

  @override
  String get validRequired => 'Vui lòng nhập thông tin này';

  @override
  String get validEmail => 'Vui lòng nhập email';

  @override
  String get validEmailInvalid => 'Email không hợp lệ';

  @override
  String get validPassword => 'Vui lòng nhập mật khẩu';

  @override
  String get validPasswordMin => 'Mật khẩu tối thiểu 6 ký tự';

  @override
  String get validConfirm => 'Vui lòng nhập lại mật khẩu';

  @override
  String get validConfirmMismatch => 'Mật khẩu không khớp';

  @override
  String get homeNewStories => 'Truyện mới';

  @override
  String get homeTab => 'Trang chủ';

  @override
  String get viewAll => 'Xem tất cả';

  @override
  String get noStoriesInCategory => 'Chưa có truyện trong chuyên mục này';

  @override
  String get storyNotFound => 'Không tìm thấy truyện';

  @override
  String favoriteCount(Object count) {
    return '$count lượt yêu thích';
  }

  @override
  String get contentLabel => 'Nội dung';

  @override
  String get alreadyFavorite => 'Đã yêu thích';

  @override
  String get favorite => 'Yêu thích';

  @override
  String get rate => 'Đánh giá';

  @override
  String get share => 'Chia sẻ';

  @override
  String get favoriteUpdated => 'Đã cập nhật danh sách yêu thích';

  @override
  String get ratingsTitle => 'Đánh giá';

  @override
  String get noRatings => 'Chưa có đánh giá nào';

  @override
  String get writeRating => 'Viết đánh giá';

  @override
  String get ratingHint => 'Nhập đánh giá của bạn...';

  @override
  String get send => 'Gửi';

  @override
  String get ratingSent => 'Đã gửi đánh giá';

  @override
  String get searchTitle => 'Tìm kiếm';

  @override
  String get searchHint => 'Nhập tên truyện...';

  @override
  String get searchEmpty => 'Gõ tên truyện để tìm kiếm';

  @override
  String get searchNoResults => 'Không tìm thấy truyện nào';

  @override
  String get favoritesTitle => 'Yêu thích';

  @override
  String get favoritesEmpty => 'Chưa có truyện yêu thích nào';

  @override
  String get allStoriesTitle => 'Tất cả truyện';

  @override
  String get profileTitle => 'Cá nhân';

  @override
  String get updateInfo => 'Cập nhật thông tin';

  @override
  String get changePassword => 'Đổi mật khẩu';

  @override
  String get manageStories => 'Quản lý truyện';

  @override
  String get manageAccounts => 'Quản lý tài khoản';

  @override
  String get about => 'Thông tin app';

  @override
  String get logout => 'Đăng xuất';

  @override
  String get logoutConfirm => 'Bạn có chắc muốn đăng xuất?';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleUser => 'Người dùng';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get chooseLanguage => 'Chọn ngôn ngữ';

  @override
  String get systemDefault => 'Theo ngôn ngữ máy';

  @override
  String get vietnamese => 'Tiếng Việt';

  @override
  String get english => 'English';

  @override
  String get updateInfoTitle => 'Cập nhật thông tin';

  @override
  String get currentPassword => 'Mật khẩu hiện tại';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get updateSuccess => 'Cập nhật thành công';

  @override
  String get changePasswordTitle => 'Đổi mật khẩu';

  @override
  String get newPassword => 'Mật khẩu mới';

  @override
  String get confirmNewPassword => 'Nhập lại mật khẩu mới';

  @override
  String get changePasswordSuccess => 'Đổi mật khẩu thành công';

  @override
  String get adminStoriesTitle => 'Quản lý truyện';

  @override
  String get addStory => 'Thêm truyện';

  @override
  String get deleteStory => 'Xóa truyện';

  @override
  String deleteStoryConfirm(Object title) {
    return 'Xóa \"$title\"? Toàn bộ yêu thích và đánh giá liên quan cũng bị xóa.';
  }

  @override
  String get delete => 'Xóa';

  @override
  String get uncategorized => 'Chưa phân loại';

  @override
  String get addStoryTitle => 'Thêm truyện';

  @override
  String get editStoryTitle => 'Sửa truyện';

  @override
  String get storyTitleField => 'Tên truyện';

  @override
  String get categoryField => 'Chuyên mục';

  @override
  String get storyTitleRequired => 'Vui lòng nhập tên truyện';

  @override
  String get categoryRequired => 'Vui lòng chọn chuyên mục';

  @override
  String get imageUrlLabel => 'Link ảnh bìa';

  @override
  String get storyContent => 'Nội dung';

  @override
  String get contentRequired => 'Vui lòng nhập nội dung truyện';

  @override
  String get saveStory => 'Lưu truyện';

  @override
  String get storySaved => 'Đã lưu truyện';

  @override
  String get imageHint =>
      'Mẹo: đưa ảnh vào hosting/covers/ rồi deploy, dán URL https://doctruyenflutter.web.app/covers/<tên file>. Xem README.';

  @override
  String get adminAccountsTitle => 'Quản lý tài khoản';

  @override
  String get addAccount => 'Thêm tài khoản';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String deleteAccountConfirm(Object username) {
    return 'Xóa tài khoản \"$username\"?';
  }

  @override
  String get cannotDeleteSelf => 'Không thể xóa tài khoản đang đăng nhập';

  @override
  String get addAccountTitle => 'Thêm tài khoản';

  @override
  String get editAccountTitle => 'Sửa tài khoản';

  @override
  String get accountName => 'Tên tài khoản';

  @override
  String get newPasswordOptional => 'Mật khẩu mới (để trống nếu giữ nguyên)';

  @override
  String get adminAccount => 'Tài khoản Admin';

  @override
  String get adminAccountDesc => 'Có quyền quản lý truyện và tài khoản';

  @override
  String get saveAccount => 'Lưu tài khoản';

  @override
  String get accountSaved => 'Đã lưu tài khoản';

  @override
  String get aboutTitle => 'Thông tin app';

  @override
  String get versionLabel => 'Phiên bản';

  @override
  String get aboutDescription => 'Ứng dụng đọc truyện trực tuyến';

  @override
  String get aboutDeveloped => 'Được phát triển bằng Flutter';

  @override
  String get aboutData => 'Dữ liệu';

  @override
  String get aboutDataValue => 'Firebase Realtime Database hoặc chế độ Demo';

  @override
  String get aboutTech => 'Công nghệ';

  @override
  String get aboutTechValue =>
      'Flutter • Riverpod • go_router • Clean Architecture';

  @override
  String get retry => 'Thử lại';

  @override
  String get cancel => 'Hủy';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get errorInvalidCredentials => 'Email hoặc mật khẩu không đúng';

  @override
  String get errorUsernameTaken => 'Tên tài khoản đã tồn tại';

  @override
  String get errorEmailInUse => 'Email đã được sử dụng';

  @override
  String get errorEmailNotFound => 'Không tìm thấy tài khoản với email này';

  @override
  String get errorAccountNotFound => 'Không tìm thấy tài khoản';

  @override
  String get errorWrongCurrentPassword => 'Mật khẩu hiện tại không đúng';

  @override
  String get errorNotLoggedIn => 'Chưa đăng nhập';

  @override
  String get errorStoryTitleTaken => 'Tên truyện đã tồn tại';

  @override
  String get errorAccountInfoNotFound => 'Không tìm thấy thông tin tài khoản';

  @override
  String get errorWeakPassword => 'Mật khẩu quá yếu';

  @override
  String get errorOperationNotAllowed => 'Thao tác không được phép';

  @override
  String get errorUserDisabled => 'Tài khoản này đã bị vô hiệu hóa';

  @override
  String get errorTooManyRequests => 'Quá nhiều yêu cầu, vui lòng thử lại sau';

  @override
  String get errorNetwork => 'Lỗi mạng, vui lòng kiểm tra kết nối';

  @override
  String get errorGeneric => 'Có lỗi xảy ra, vui lòng thử lại';
}
