import '../../core/utils/json_reader.dart';

/// A story.
///
/// Stories are stored under `stories/<title>` in Firebase, so `title` is
/// also the unique key.
class Story {
  final String title;
  final String content;
  final String imageUrl;
  final int favoriteCount;
  final int createdAt; // millisecondsSinceEpoch

  /// Category label (used by the home screen filter).
  final String category;

  const Story({
    required this.title,
    required this.content,
    required this.imageUrl,
    this.favoriteCount = 0,
    required this.createdAt,
    this.category = '',
  });

  factory Story.fromJson(Map<String, dynamic> json) => Story(
        title: json['title'] as String? ?? '',
        content: json['content'] as String? ?? '',
        imageUrl: json['imageUrl'] as String? ?? '',
        favoriteCount: JsonReader.asInt(json['favoriteCount']),
        createdAt: JsonReader.asInt(json['createdAt']),
        category: json['category'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'content': content,
        'imageUrl': imageUrl,
        'favoriteCount': favoriteCount,
        'createdAt': createdAt,
        'category': category,
      };

  Story copyWith({
    String? title,
    String? content,
    String? imageUrl,
    int? favoriteCount,
    int? createdAt,
    String? category,
  }) =>
      Story(
        title: title ?? this.title,
        content: content ?? this.content,
        imageUrl: imageUrl ?? this.imageUrl,
        favoriteCount: favoriteCount ?? this.favoriteCount,
        createdAt: createdAt ?? this.createdAt,
        category: category ?? this.category,
      );

  @override
  bool operator ==(Object other) => other is Story && other.title == title;

  @override
  int get hashCode => title.hashCode;
}
