import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import 'arrow_icon.dart';

/// Circular red action button with a white arrow icon (43 x 43).
class CircleArrowButton extends StatelessWidget {
  const CircleArrowButton({
    super.key,
    required this.onPressed,
    this.pointingLeft = false,
    this.semanticLabel,
  });

  static const double diameter = 43;

  final VoidCallback onPressed;
  final bool pointingLeft;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final Widget button = SizedBox(
      width: diameter,
      height: diameter,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.white,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          minimumSize: const Size(diameter, diameter),
          fixedSize: const Size(diameter, diameter),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.standard,
          shape: const CircleBorder(),
        ),
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: Center(
              child: ArrowIcon(
                pointingLeft: pointingLeft,
                length: 15,
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );

    if (semanticLabel == null) {
      return button;
    }
    return Semantics(
      button: true,
      label: semanticLabel,
      child: button,
    );
  }
}
