import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import 'package:sketch_board/feature/drawing_editor/domain/repositories/drawing_editor_repository.dart';
import 'package:sketch_board/feature/drawing_editor/domain/use_cases/drawing_submitted.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';

part 'drawing_editor_event.dart';
part 'drawing_editor_state.dart';

class DrawingEditorBloc extends Bloc<DrawingEditorEvent, DrawingEditorState> {
  DrawingEditorBloc({
    required this.drawingSubmittedUseCase,
    required this.authorId,
    this.drawing,
    required DrawingEditorRepository repository,
  }) : _repository = repository,

       super(
         DrawingEditorState(
           status: DrawingEditorStatus.initial,
           initDrawing: drawing,
           title: drawing?.title ?? '',
         ),
       ) {
    on<TitleChanged>(_onTitleChanged);
    on<BackgroundImageChanged>(_onBackgroundImageChanged);
    on<PaletteColorChanged>(_onPaletteColorChanged);
    on<EraserWidthChanged>(_onEraserWidthChanged);
    on<PenWidthChanged>(_onPenWidthChanged);
    on<DrawingSubmitted>(_onDrawingSubmitted);
    on<ImageBytesChanged>(_onImageBytesChanged);
    on<ToolChanged>(_onToolChanged);
    on<DrawingExported>(_onDrawingExported);
  }

  final DrawingEntity? drawing;
  final DrawingEditorRepository _repository;
  final String authorId;
  final DrawingSubmittedUseCase drawingSubmittedUseCase;

  void _onToolChanged(ToolChanged event, Emitter<DrawingEditorState> emit) {
    emit(state.copyWith(tool: event.tool));
  }

  void _onDrawingExported(
    DrawingExported event,
    Emitter<DrawingEditorState> emit,
  ) async {
    try {
      emit(state.copyWith(status: DrawingEditorStatus.inProgress));
      await _repository.exportDrawing(drawingBytes: event.drawingBytes);
      emit(state.copyWith(status: DrawingEditorStatus.exportSuccess));
    } catch (e) {
      emit(state.copyWith(status: DrawingEditorStatus.failure));
      throw Exception(e.toString());
    }
  }

  void _onImageBytesChanged(
    ImageBytesChanged event,
    Emitter<DrawingEditorState> emit,
  ) {
    emit(state.copyWith(imageBytes: event.imagebytes));
  }

  void _onTitleChanged(TitleChanged event, Emitter<DrawingEditorState> emit) {
    emit(state.copyWith(title: event.title));
  }

  void _onBackgroundImageChanged(
    BackgroundImageChanged event,
    Emitter<DrawingEditorState> emit,
  ) async {
    final backgroundImage = await _repository.loadBackgroundImage();
    emit(state.copyWith(backgroundImage: backgroundImage));
  }

  void _onPaletteColorChanged(
    PaletteColorChanged event,
    Emitter<DrawingEditorState> emit,
  ) {
    emit(state.copyWith(paletteColor: event.paletteColor));
  }

  void _onEraserWidthChanged(
    EraserWidthChanged event,
    Emitter<DrawingEditorState> emit,
  ) {
    emit(state.copyWith(eraserStrokeWidth: event.eraserWidth));
  }

  void _onPenWidthChanged(
    PenWidthChanged event,
    Emitter<DrawingEditorState> emit,
  ) {
    emit(state.copyWith(penStrokeWidth: event.penWidth));
  }

  void _onDrawingSubmitted(
    DrawingSubmitted event,
    Emitter<DrawingEditorState> emit,
  ) async {
    try {
      final result = await drawingSubmittedUseCase(
        authorId: authorId,
        drawing: drawing,
        drawingBytes: state.imageBytes,
        title: state.title,
      );
      if (result == DrawingResult.saveSuccess) {
        emit(state.copyWith(status: DrawingEditorStatus.saveSuccess));
      } else {
        emit(state.copyWith(status: DrawingEditorStatus.updateSuccess));
      }
    } catch (e) {
      emit(state.copyWith(status: DrawingEditorStatus.failure));
    }
  }
}
