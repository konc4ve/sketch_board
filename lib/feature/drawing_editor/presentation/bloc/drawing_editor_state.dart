part of 'drawing_editor_bloc.dart';

enum DrawingEditorStatus { initial, inProgress, saveSuccess, updateSuccess, exportSuccess, failure }

enum Tool { eraser, pen }

final class DrawingEditorState extends Equatable {
  final Tool tool;
  final Uint8List imageBytes;
  final DrawingEntity? initDrawing;
  final String title;
  final Color paletteColor;
  final Uint8List? backgroundImage;
  final double eraserStrokeWidth;
  final double penStrokeWidth;
  final DrawingEditorStatus status;

  DrawingEditorState({
    this.tool = Tool.pen,
    Uint8List? imageBytes,
    this.initDrawing,
    this.title = '',
    this.paletteColor = Colors.red,
    this.backgroundImage,
    this.eraserStrokeWidth = 4,
    this.penStrokeWidth = 4,
    this.status = DrawingEditorStatus.initial,
  }) : imageBytes = imageBytes ?? Uint8List(0);

  @override
  List<Object?> get props => [
    tool,
    imageBytes,
    initDrawing ?? '',
    title,
    paletteColor,
    backgroundImage ?? '',
    eraserStrokeWidth,
    penStrokeWidth,
    status,
  ];
  DrawingEditorState copyWith({
    Tool? tool,
    DrawingEntity? initDrawing,
    String? title,
    Color? paletteColor,
    Uint8List? backgroundImage,
    double? eraserStrokeWidth,
    double? penStrokeWidth,
    DrawingEditorStatus? status,
    Uint8List? imageBytes,
  }) {
    return DrawingEditorState(
      tool: tool ?? this.tool,
      imageBytes: imageBytes ?? this.imageBytes,
      initDrawing: initDrawing ?? this.initDrawing,
      title: title ?? this.title,
      paletteColor: paletteColor ?? this.paletteColor,
      backgroundImage: backgroundImage ?? this.backgroundImage,
      eraserStrokeWidth: eraserStrokeWidth ?? this.eraserStrokeWidth,
      penStrokeWidth: penStrokeWidth ?? this.penStrokeWidth,
      status: status ?? this.status,
    );
  }
}
