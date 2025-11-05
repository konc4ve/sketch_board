import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_drawing_board/flutter_drawing_board.dart';
import 'package:go_router/go_router.dart';

import 'package:sketch_board/common/widget/widget.dart';
import 'package:sketch_board/core/notifications/domain/repositories/notification_repository.dart';
import 'package:sketch_board/core/notifications/domain/usecases/request_permission.dart';
import 'package:sketch_board/core/notifications/domain/usecases/show_notification.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:sketch_board/feature/drawing_editor/domain/repositories/drawing_editor_repository.dart';
import 'package:sketch_board/feature/drawing_editor/domain/use_cases/drawing_submitted.dart';
import 'package:sketch_board/feature/drawing_editor/presentation/bloc/drawing_editor_bloc.dart';
import 'package:sketch_board/feature/drawing_editor/presentation/widget/editor_canvas.dart';

import 'package:sketch_board/feature/drawing_editor/presentation/widget/widget.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';
import 'package:sketch_board/router/router_paths.dart';

class DrawingEditorPage extends StatelessWidget {
  const DrawingEditorPage({this.drawing, super.key});

  final DrawingEntity? drawing;

  @override
  Widget build(BuildContext context) {
    final authorId =
        (context.read<AuthBloc>().state as AuthAuthenticated).user.id;
    return BlocProvider(
      create: (context) => DrawingEditorBloc(
        drawingSubmittedUseCase: DrawingSubmittedUseCase(
          repository: context.read<DrawingEditorRepository>(),
        ),
        drawing: drawing,
        authorId: authorId,
        repository: context.read<DrawingEditorRepository>(),
      ),
      child: BlocListener<DrawingEditorBloc, DrawingEditorState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) async {
          if ((state.status == DrawingEditorStatus.saveSuccess) ||
              (state.status == DrawingEditorStatus.updateSuccess)) {
            context.go(RoutePaths.gallery);
          }
          if (state.status == DrawingEditorStatus.exportSuccess) {
            final requestPermission = RequestPermission(
              repository: context.read<NotificationRepository>(),
            );
            final showNotification = ShowNotification(
              repository: context.read<NotificationRepository>(),
            );
            await requestPermission();
            await showNotification(
              0,
              'Успешно',
              'Изображение сохранено в галерею',
            );
          }
        },
        child: DrawingEditorPageView(drawing: drawing),
      ),
    );
  }
}

class DrawingEditorPageView extends StatefulWidget {
  const DrawingEditorPageView({this.drawing, super.key});

  final DrawingEntity? drawing;

  @override
  State<DrawingEditorPageView> createState() => _DrawingEditorPageViewState();
}

class _DrawingEditorPageViewState extends State<DrawingEditorPageView> {
  late DrawingController _drawingController;
  late DrawingEditorBloc _editorBloc;
  late TextEditingController _titleController;

  final GlobalKey _canvasKey = GlobalKey();

  @override
  void initState() {
    _titleController = TextEditingController(text: widget.drawing?.title ?? '');
    _editorBloc = context.read<DrawingEditorBloc>();
    _drawingController = DrawingController(
      config: DrawConfig(contentType: Type),
    );

    super.initState();
  }

  @override
  void dispose() {
    _drawingController.dispose();
    super.dispose();
  }

  Future<Uint8List?> _captureCanvas() async {
    try {
      final boundary =
          _canvasKey.currentContext!.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) return null;

      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } catch (e) {
      debugPrint('Ошибка при создании скриншота: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: SketchBoardAppBar(
          child: EditorAppBar(
            onSubmit: () async {
              final bytes = await _captureCanvas();
              _editorBloc.add(TitleChanged(title: _titleController.text));
              _editorBloc.add(ImageBytesChanged(imagebytes: bytes));
              _editorBloc.add(DrawingSubmitted());
            },
            titleController: _titleController,
            title: widget.drawing?.title,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              ToolsPanel(
                onDrawingExported: () async {
                  final drawingBytes = await _captureCanvas();
                  _editorBloc.add(DrawingExported(drawingBytes: drawingBytes));
                },
                onImagePicked: () => _editorBloc.add(BackgroundImageChanged()),
                drawingController: _drawingController,
              ),
              SizedBox(
                height: 600,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return EditorCanvas(
                      drawing: widget.drawing,
                      constraints: constraints,
                      canvasKey: _canvasKey,
                      drawingController: _drawingController,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
