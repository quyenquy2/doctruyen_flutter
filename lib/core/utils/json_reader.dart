/// Helpers to read values leniently (numbers may come as strings in Firebase).
class JsonReader {
  const JsonReader._();

  static int asInt(dynamic value, [int fallback = 0]) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim()) ?? fallback;
    return fallback;
  }
}
