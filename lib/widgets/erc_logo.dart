import 'package:flutter/material.dart';

// The official ERC logo (assets/images/erc_logo.webp), used with ERC's permission.
class ErcLogo extends StatelessWidget {
  final double size;

  const ErcLogo({super.key, this.size = 72});

  @override
  Widget build(BuildContext context) {
    // ClipOval cuts the image's white square corners, leaving the round logo.
    return ClipOval(
      child: Image.asset(
        'assets/images/erc_logo.webp',
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );
  }
}
