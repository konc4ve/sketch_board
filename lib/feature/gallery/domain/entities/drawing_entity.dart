class DrawingEntity {
  final String id;
  final String authorId;
  final String title;
  final DateTime createdAt;
  final String imageUrl;

  DrawingEntity({
    required this.authorId,
    required this.createdAt,
    required this.id,
    required this.title,
    required this.imageUrl,
  });
}
