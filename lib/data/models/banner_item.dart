/// A story banner: image + the story it links to.
class BannerItem {
  final String imageUrl;
  final String storyTitle;

  const BannerItem({required this.imageUrl, required this.storyTitle});

  factory BannerItem.fromJson(Map<String, dynamic> json) => BannerItem(
        imageUrl: json['imageUrl'] as String? ?? '',
        storyTitle: json['storyTitle'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'imageUrl': imageUrl,
        'storyTitle': storyTitle,
      };
}
