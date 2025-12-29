import 'package:flutter/material.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/text_styles.dart';

class Ingredient extends StatelessWidget {
  const Ingredient({super.key, required String ingredient})
    : _ingredient = ingredient;

  final String _ingredient;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [Text(_ingredient, style: AppTextStyles.titleH2)]),
        const Divider(
          color: AppColors.secondaryColor,
          thickness: 0.9,
          height: 15,
          indent: 1,
          endIndent: 150,
        ),
      ],
    );
  }
}
