import 'package:flutter/material.dart';
import '../theme.dart';

// A light red circle with the person's initials, used instead of a photo.
class InitialsAvatar extends StatelessWidget {
  final String text;
  final double radius;

  const InitialsAvatar({super.key, required this.text, this.radius = 24});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.red.withValues(alpha: 0.1),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.red,
          fontWeight: FontWeight.bold,
          fontSize: radius * 0.65,
        ),
      ),
    );
  }
}
