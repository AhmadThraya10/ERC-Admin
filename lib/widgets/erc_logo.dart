import 'package:flutter/material.dart';
import '../theme.dart';

// A simple red circle with a medical icon.
// (We don't use ERC's official logo image.)
class ErcLogo extends StatelessWidget {
  final double size;

  const ErcLogo({super.key, this.size = 72});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.red,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.local_hospital, color: Colors.white, size: size * 0.55),
    );
  }
}
