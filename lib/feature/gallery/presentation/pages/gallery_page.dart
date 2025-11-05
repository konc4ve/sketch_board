import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sketch_board/common/widget/widget.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';

import 'package:sketch_board/feature/gallery/domain/repositories/gallery_repository.dart';
import 'package:sketch_board/feature/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:sketch_board/feature/gallery/presentation/widget/widget.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});
  @override
  Widget build(BuildContext context) {
    final user = (context.read<AuthBloc>().state as AuthAuthenticated).user;
    return BlocProvider(
      create: (context) =>
          GalleryBloc(galleryRepository: context.read<GalleryRepository>())
            ..add(GallerySubscriptionRequested(authorId: user.id)),
      child: GalleryPageView(),
    );
  }
}

class GalleryPageView extends StatelessWidget {
  const GalleryPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final galleryBloc = context.read<GalleryBloc>();

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: SketchBoardAppBar(child: GalleryAppBar()),
        body: GalleryBody(
          onDrawingDelete: (drawing) =>
              galleryBloc.add(GalleryDrawingDeleted(drawing: drawing)),
        ),
      ),
    );
  }
}
