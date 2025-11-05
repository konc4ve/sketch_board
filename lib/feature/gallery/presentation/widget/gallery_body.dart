import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';
import 'package:sketch_board/feature/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:sketch_board/feature/gallery/presentation/widget/widget.dart';

class GalleryBody extends StatelessWidget {
  const GalleryBody({super.key, required this.onDrawingDelete});
  final void Function(DrawingEntity drawing) onDrawingDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Expanded(
          child: BlocBuilder<GalleryBloc, GalleryState>(
            builder: (context, state) {
              if (state is GalleryFailure) {
                return Text('Не удалось загрузить изображения');
              }
              if (state is GalleryLoading) {
                return CircularProgressIndicator();
              }
              if (state is GallerySuccess) {
                final drawings = state.drawings;

                return GalleryGrid(
                  onDrawingDelete: onDrawingDelete,
                  drawings: drawings,
                );
              }
              return SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
