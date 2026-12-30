/// A favorite entry (user + story title).
class Favorite {
  final String username;
  final String storyTitle;

  const Favorite({required this.username, required this.storyTitle});

  factory Favorite.fromJson(Map<String, dynamic> json) => Favorite(
        username: json['username'] as String? ?? '',
        storyTitle: json['storyTitle'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'username': username,
        'storyTitle': storyTitle,
      };
}
