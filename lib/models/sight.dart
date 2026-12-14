class Sight {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final bool isLiked;
  final int likeCount;

  const Sight({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.isLiked = false,
    required this.likeCount,
  });
}
