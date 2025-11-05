part of 'gallery_bloc.dart';

@immutable
sealed class GalleryEvent {}

final class GallerySubscriptionRequested extends GalleryEvent {
  final String authorId;
  GallerySubscriptionRequested({required this.authorId});
}

final class GalleryDrawingDeleted extends GalleryEvent {
  final DrawingEntity drawing;
  GalleryDrawingDeleted({required this.drawing});
}
