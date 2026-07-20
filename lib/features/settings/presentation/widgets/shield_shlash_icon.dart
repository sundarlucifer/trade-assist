import 'dart:math' as math;
import 'package:flutter/material.dart';

class ShieldShlashIcon extends StatelessWidget {
  final Color? color;
  final double? size;

  const ShieldShlashIcon({super.key, this.color, this.size});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: .center,
      children: [
        Icon(
          Icons.shield_outlined,
          size: size,
          color: color,
        ),
        Transform.rotate(
          angle: math.pi / 4,
          child: Icon(
            Icons.horizontal_rule,
            size: size,
            color: color,
          ),
        ),
      ],
    );
  }
}

