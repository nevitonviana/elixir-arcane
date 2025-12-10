import 'package:flutter/material.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/text_styles.dart';

class TextFieldCustom extends StatelessWidget {
  const TextFieldCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      textAlign: TextAlign.center,
      style: AppTextStyles.body,
      keyboardType: TextInputType.webSearch,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.primaryLightColor,
        isDense: true,
        hintStyle: AppTextStyles.titleH3,
        hintText: "Buscar",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
