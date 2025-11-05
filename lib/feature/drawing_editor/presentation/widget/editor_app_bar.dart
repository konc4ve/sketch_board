import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sketch_board/theme/custom_colors.dart';

class EditorAppBar extends StatelessWidget {
  const EditorAppBar({
    required this.onSubmit,
    required this.titleController,
    super.key,
    required this.title,
  });

  final TextEditingController titleController;
  final String? title;
  final void Function() onSubmit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      actions: [
        IconButton(
          onPressed: () {
            _showTitleDialog(
              context: context,
              titleController: titleController,
              onSubmit: onSubmit,
            );
          },
          icon: Icon(Icons.check, color: theme.transparentWhite),
        ),
      ],
      leading: IconButton(
        onPressed: () {
          context.pop();
        },
        icon: Icon(Icons.arrow_back, color: theme.transparentWhite),
      ),
      backgroundColor: Colors.transparent,
      title: Text(
        title ?? 'Новое изображение',
        style: theme.textTheme.titleLarge,
      ),
      centerTitle: true,
    );
  }

  void _showTitleDialog({
    required final BuildContext context,
    required final TextEditingController titleController,
    required void Function() onSubmit,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          actions: [
            TextButton(onPressed: () => onSubmit(), child: Text('Сохранить')),
          ],
          title: Text('Введите название рисунка'),
          content: TextField(controller: titleController),
        );
      },
    );
  }
}
