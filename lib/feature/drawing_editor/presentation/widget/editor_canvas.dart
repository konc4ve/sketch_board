import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_drawing_board/flutter_drawing_board.dart';
import 'package:sketch_board/feature/drawing_editor/presentation/bloc/drawing_editor_bloc.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';

class EditorCanvas extends StatelessWidget {
  const EditorCanvas({
    super.key,
    this.drawing,
    required this.constraints,
    required GlobalKey<State<StatefulWidget>> canvasKey,
    required DrawingController drawingController,
  }) : _canvasKey = canvasKey,
       _drawingController = drawingController;

  final GlobalKey<State<StatefulWidget>> _canvasKey;
  final DrawingController _drawingController;
  final BoxConstraints constraints;
  final DrawingEntity? drawing;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(20),
      child: RepaintBoundary(
        key: _canvasKey,
        child: BlocBuilder<DrawingEditorBloc, DrawingEditorState>(
          builder: (context, state) {
            return Stack(
              children: [
                if (drawing != null)
                  Hero(
                  tag: drawing!.id,
                    child: Image.network(drawing!.imageUrl, fit: BoxFit.cover),
                  )
                else if (state.backgroundImage != null)
                  Image.memory(
                    state.backgroundImage!,
                    width: constraints.maxWidth,
                    height: 600,
                    fit: BoxFit.cover,
                  )
                else
                  Container(color: Colors.white),
                DrawingBoard(
                  boardPanEnabled: false,
                  boardScaleEnabled: false,
                  panAxis: PanAxis.aligned,
                  controller: _drawingController,
                  background: SizedBox(
                    width: constraints.maxWidth,
                    height: 600,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
