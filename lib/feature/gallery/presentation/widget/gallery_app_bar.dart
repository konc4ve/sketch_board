import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:sketch_board/router/router_paths.dart';

class GalleryAppBar extends StatelessWidget {
  const GalleryAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      centerTitle: true,
      backgroundColor: Colors.transparent,
      title: Text('Галерея', style: theme.textTheme.titleLarge),
      actionsPadding: EdgeInsetsGeometry.zero,
      actions: [
        IconButton(
          onPressed: () {
            context.push(RoutePaths.imageEditor);
          },
          icon: Image.asset('assets/images/new.png'),
        ),
      ],
      leading: IconButton(
        onPressed: () {
          _showLogoutDialog(context);
        },
        icon: Image.asset('assets/images/logout.png'),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Вы точно хотите выйти из аккаунта?'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: Text('Отмена')),
          TextButton(
            onPressed: () {
              context.read<AuthBloc>().add(AuthSignOutRequested());
              context.pop();
            },
            child: Text('Подтвердить'),
          ),
        ],
      ),
    );
  }
}
