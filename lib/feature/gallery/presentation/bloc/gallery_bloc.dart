import 'dart:async';


import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';
import 'package:sketch_board/feature/gallery/domain/repositories/gallery_repository.dart';

part 'gallery_event.dart';
part 'gallery_state.dart';

class GalleryBloc extends Bloc<GalleryEvent, GalleryState> {
  final GalleryRepository _galleryRepository;

  GalleryBloc({required GalleryRepository galleryRepository})
    : _galleryRepository = galleryRepository,
      super(GalleryInitial()) {
    on<GallerySubscriptionRequested>(_onSubscriptionRequested);
    on<GalleryDrawingDeleted>(_onGalleryDrawingDeleted);
  }

  Future<void> _onGalleryDrawingDeleted(
    GalleryDrawingDeleted event,
    Emitter<GalleryState> emit,
  ) async {
    try {
      await _galleryRepository.deleteDrawing(event.drawing);
    } catch (e) {
      throw Exception('Ошибка удаления drawing');
    }
  }

  Future<void> _onSubscriptionRequested(
    GallerySubscriptionRequested event,
    Emitter<GalleryState> emit,
  ) async {
    await emit.forEach(
      _galleryRepository.watchDrawings(event.authorId),
      onData: (data) => GallerySuccess(drawings: data),
      onError: (error, _) => GalleryFailure(error: error.toString()),
    );
  }
  
}
