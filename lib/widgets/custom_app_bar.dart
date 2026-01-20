import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF1EFEC),
      elevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: Image.asset(
        'assets/logo.png',
        width: 100,
        height: 100,
      ),
      actions: [
        IconButton(
          onPressed: () {
            // Navigate to the notifications screen
            Navigator.pushNamed(context, '/notifications');
          },
          icon: const Icon(Icons.notifications, color: Colors.black54, size: 28),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
