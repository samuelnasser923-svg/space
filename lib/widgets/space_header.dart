import 'package:flutter/material.dart';

import '../core/app_theme.dart';

/// The stacked app bar of the Home and Details screens: the flipped space
/// image on the bottom layer, a dark gradient above it and screen content
/// on top.
class SpaceHeader extends StatelessWidget {
  const SpaceHeader({super.key, required this.height, required this.child});

  static const String imageAsset = 'assets/images/header_space.jpg';

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Transform.flip(
            flipY: true,
            child: Image.asset(imageAsset, fit: BoxFit.cover),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x000E0E0E), AppColors.black],
                stops: [0.0, 0.815],
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
