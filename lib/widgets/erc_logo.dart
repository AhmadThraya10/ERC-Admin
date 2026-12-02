import 'package:flutter/material.dart';

class ErcLogo extends StatelessWidget {
  final double size;

  const ErcLogo({super.key, this.size = 72});

  @override
  Widget build(BuildContext context) {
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
