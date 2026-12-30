/// App-wide configuration.
class AppConfig {
  const AppConfig._();

  static const String appName = 'Đọc Truyện';
  static const String version = '1.0.0';

    /// Set to `true` when the Firebase project and config files are ready
    /// (after running `flutterfire configure`).
  ///
    /// - `false`: uses local demo data, no configuration required.
    /// - `true`: uses Firebase Auth + Realtime Database.
  static const bool useFirebase = true;
}
