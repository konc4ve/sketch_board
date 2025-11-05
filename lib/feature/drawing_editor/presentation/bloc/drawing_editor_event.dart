part of 'drawing_editor_bloc.dart';

@immutable
sealed class DrawingEditorEvent extends Equatable {
  const DrawingEditorEvent();

  @override
  List<Object?> get props => [];
}

// Изменение названия рисунка
final class TitleChanged extends DrawingEditorEvent {
  final String title;
  const TitleChanged({required this.title});

  @override
  List<Object?> get props => [title];
}

// Изменение толщины пера
final class PenWidthChanged extends DrawingEditorEvent {
  final double penWidth;
  const PenWidthChanged({required this.penWidth});

  @override
  List<Object?> get props => [penWidth];
}

// Изменение толщины ластика
final class EraserWidthChanged extends DrawingEditorEvent {
  final double eraserWidth;
  const EraserWidthChanged({required this.eraserWidth});

  @override
  List<Object?> get props => [eraserWidth];
}

// Изменение фонового изображения
final class BackgroundImageChanged extends DrawingEditorEvent {
  const BackgroundImageChanged();
}

final class ImageBytesChanged extends DrawingEditorEvent {
  final Uint8List? imagebytes;
  const ImageBytesChanged({this.imagebytes});
}

final class DrawingExported extends DrawingEditorEvent {
  final Uint8List? drawingBytes;
  const DrawingExported({this.drawingBytes});
}

// Изменение цвета палитры
final class PaletteColorChanged extends DrawingEditorEvent {
  final Color paletteColor;
  const PaletteColorChanged({required this.paletteColor});

  @override
  List<Object?> get props => [paletteColor];
}

final class ToolChanged extends DrawingEditorEvent {
  final Tool tool;
  const ToolChanged({required this.tool});
}

// Сохранение рисунка
final class DrawingSubmitted extends DrawingEditorEvent {
  const DrawingSubmitted();
}
