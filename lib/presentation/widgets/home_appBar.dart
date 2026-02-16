import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Seleccione una opción'),
      centerTitle: false,
      automaticallyImplyLeading: false,
      backgroundColor: Colors.blue,
      elevation: 2,
      toolbarHeight: 60,
      actions: [
        IconButton(
          icon: const Icon(Icons.language),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.cancel),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}