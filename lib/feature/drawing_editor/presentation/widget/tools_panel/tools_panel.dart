import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_drawing_board/flutter_drawing_board.dart';
import 'package:flutter_drawing_board/paint_contents.dart';
import 'package:go_router/go_router.dart';

import 'package:sketch_board/feature/drawing_editor/presentation/bloc/drawing_editor_bloc.dart';
import 'package:sketch_board/feature/drawing_editor/presentation/widget/tools_panel/color_grid_picker.dart';
import 'package:sketch_board/feature/drawing_editor/presentation/widget/tools_panel/svg_circle_button.dart';
import 'package:popover/popover.dart';

class ToolsPanel extends StatefulWidget {
  const ToolsPanel({
    required this.onDrawingExported,
    required this.onImagePicked,
    required this.drawingController,
    super.key,
  });

  final DrawingController drawingController;
  final VoidCallback onImagePicked;
  final VoidCallback onDrawingExported;

  @override
  State<ToolsPanel> createState() => _ToolsPanelState();
}

class _ToolsPanelState extends State<ToolsPanel> {
  late final DrawingEditorBloc _editorBloc;

  @override
  void initState() {
    _editorBloc = context.read<DrawingEditorBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DrawingEditorBloc, DrawingEditorState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SvgCircleButton(
                assetName: 'assets/icons/download.svg',
                onPressed: widget.onDrawingExported
              ),
              SvgCircleButton(
                onPressed: widget.onImagePicked,
                size: 45,
                assetName: 'assets/icons/gallery.svg',
              ),
              Builder(
                builder: (context) {
                  return SvgCircleButton(
                    onPressed: () {
                      if (state.tool == Tool.pen) {
                        _showThicknessPopover(context, _editorBloc);
                      } else {
                        widget.drawingController
                          ..setPaintContent(SimpleLine())
                          ..setStyle(strokeWidth: state.penStrokeWidth);
                        _editorBloc.add(ToolChanged(tool: Tool.pen));
                      }
                    },
                    isActive: state.tool == Tool.pen,
                    assetName: 'assets/icons/pen.svg',

                    size: 45,
                  );
                },
              ),
              Builder(
                builder: (context) {
                  return SvgCircleButton(
                    onPressed: () {
                      if (state.tool == Tool.eraser) {
                        _showThicknessPopover(context, _editorBloc);
                      } else {
                        widget.drawingController
                          ..setPaintContent(Eraser())
                          ..setStyle(strokeWidth: state.eraserStrokeWidth);
                        _editorBloc.add(ToolChanged(tool: Tool.eraser));
                      }
                    },
                    isActive: state.tool == Tool.eraser,
                    size: 45,
                    assetName: 'assets/icons/eraser.svg',
                  );
                },
              ),
              Builder(
                builder: (context) {
                  return SvgCircleButton(
                    iconColor: state.paletteColor,
                    onPressed: () {
                      showPopover(
                        contentDyOffset: 5,
                        direction: PopoverDirection.bottom,
                        backgroundColor: const Color.fromARGB(
                          255,
                          162,
                          161,
                          161,
                        ),
                        arrowHeight: 0,
                        arrowWidth: 0,
                        context: context,
                        bodyBuilder: (context) => Padding(
                          padding: EdgeInsetsGeometry.all(10),
                          child: SizedBox(
                            width: 300,
                            child: ColorGridPicker(
                              selectedColor: widget.drawingController.getColor,
                              onColorSelect: (color) {
                                widget.drawingController.setStyle(color: color);
                                _editorBloc.add(
                                  PaletteColorChanged(paletteColor: color),
                                );
                                context.pop();
                              },
                            ),
                          ),
                        ),
                      );
                    },
                    size: 45,
                    assetName: 'assets/icons/pallete.svg',
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showThicknessPopover(
    BuildContext buttonContext,
    DrawingEditorBloc editorBloc,
  ) {
    final isPen = editorBloc.state.tool == Tool.pen;
    showPopover(
      contentDyOffset: 10,
      arrowHeight: 0,
      arrowWidth: 0,
      backgroundColor: const Color.fromARGB(255, 162, 161, 161),
      context: buttonContext,
      bodyBuilder: (context) => SizedBox(
        width: 200,
        height: 50,
        child: BlocBuilder<DrawingEditorBloc, DrawingEditorState>(
          bloc: editorBloc,
          builder: (context, state) {
            double strokeValue;
            if (isPen) {
              strokeValue = state.penStrokeWidth;
            } else {
              strokeValue = state.eraserStrokeWidth;
            }

            return Slider(
              min: 1,
              max: 30,
              value: strokeValue,
              onChanged: (value) {
                strokeValue = value;
                if (isPen) {
                  editorBloc.add(PenWidthChanged(penWidth: strokeValue));
                } else {
                  editorBloc.add(EraserWidthChanged(eraserWidth: strokeValue));
                }
                widget.drawingController.setStyle(strokeWidth: strokeValue);
              },
            );
          },
        ),
      ),
    );
  }
}
