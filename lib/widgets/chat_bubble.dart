import 'package:flutter/material.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/theme_manjari/appColors.dart';

class AnimatedChatBubble extends StatefulWidget {
  final VoidCallback onTap;

  const AnimatedChatBubble({super.key, required this.onTap});

  @override
  State<AnimatedChatBubble> createState() => _AnimatedChatBubbleState();
}

class _AnimatedChatBubbleState extends State<AnimatedChatBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.0, end: 6.0)
        .chain(CurveTween(curve: Curves.easeInOut))
        .animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -_animation.value),
          child: child,
        );
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          height: 58,
          width: 58,
          decoration: BoxDecoration(
            color: Common.isThemeApplied ? AppColors.redPrimary : const Color.fromARGB(255, 146, 68, 255),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                blurRadius: 12,
                color: Common.isThemeApplied ? AppColors.redPrimary.withOpacity(0.4) : const Color.fromARGB(255, 158, 68, 255).withOpacity(0.4),
                spreadRadius: 2,
              )
            ],
          ),
          child: const Icon(Icons.chat_bubble_outline,
              color: Colors.white, size: 26),
        ),
      ),
    );
  }
}
