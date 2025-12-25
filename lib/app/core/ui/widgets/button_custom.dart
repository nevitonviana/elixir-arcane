import 'package:flutter/material.dart';

import '../themes/colors.dart';
import '../themes/text_styles.dart';

class ButtonCustom extends StatelessWidget {
  const ButtonCustom({
    super.key,
    this.onPressed,
    required this.label,
    this.width = 50,
    this.backgroundColor = AppColors.secondaryAccentColor,
  });

  final VoidCallback? onPressed;
  final String label;

  final double width;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: const BorderSide(color: Colors.transparent),
          padding: EdgeInsets.symmetric(horizontal: width, vertical: 10),
        ),
        child: Text(label, style: AppTextStyles.titleH3),
      ),
    );
  }
}
