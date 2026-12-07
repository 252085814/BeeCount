import 'package:flutter/material.dart';

class BeeIcon extends StatelessWidget {
  const BeeIcon({super.key, required this.color, this.size = 256});

  /// Accent supplied by existing callers (also used by surrounding controls).
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Image.asset('assets/logo2.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
      filterQuality: FilterQuality.medium);
}
