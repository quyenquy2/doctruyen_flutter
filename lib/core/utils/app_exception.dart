/// Business exception with a stable [code].
///
/// The data layer throws codes (not display strings); the UI layer maps
/// each code to a localized message via [localizedErrorMessage].
class AppException implements Exception {
  final String code;

  /// Optional technical detail for logging.
  final String? detail;

  const AppException(this.code, {this.detail});

  @override
  String toString() => detail ?? code;
}
