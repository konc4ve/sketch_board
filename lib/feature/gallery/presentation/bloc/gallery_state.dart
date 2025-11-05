part of 'gallery_bloc.dart';

@immutable
sealed class GalleryState {}

final class GalleryInitial extends GalleryState {}

final class GalleryLoading extends GalleryState {}

final class GallerySuccess extends GalleryState {
  final List<DrawingEntity> drawings;
  GallerySuccess({required this.drawings});
}

final class GalleryFailure extends GalleryState {
  final String error;
  GalleryFailure({required this.error});
}
