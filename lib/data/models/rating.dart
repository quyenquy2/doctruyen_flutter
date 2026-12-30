/// A user rating / comment on a story.
class Rating {
  final String id;
  final String content;
  final String username;
  final String storyTitle;

  const Rating({
    required this.id,
    required this.content,
    required this.username,
    required this.storyTitle,
  });

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
        id: json['id'] as String? ?? '',
        content: json['content'] as String? ?? '',
        username: json['username'] as String? ?? '',
        storyTitle: json['storyTitle'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'content': content,
        'username': username,
        'storyTitle': storyTitle,
      };
}
