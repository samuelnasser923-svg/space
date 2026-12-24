import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import 'arrow_icon.dart';

/// Full-width red pill button with a label on the left and an arrow on the
/// right, as used on the Login and Home screens.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.white,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.transparent,
          elevation: 0,
          padding: const EdgeInsets.fromLTRB(26, 16, 22, 16),
          minimumSize: const Size(0, 60),
          maximumSize: const Size(double.infinity, 60),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.standard,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(29)),
          ),
          textStyle: AppTextStyles.buttonLabel,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.buttonLabel,
              ),
            ),
            const ArrowIcon(length: 16),
          ],
        ),
      ),
    );
  }
}
