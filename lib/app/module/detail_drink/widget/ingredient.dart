import 'package:flutter/material.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/text_styles.dart';

class Ingredient extends StatelessWidget {
  const Ingredient({super.key, required this.ml, required this.name});

  final String ml;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("${ml} ml", style: AppTextStyles.titleH2),
            const SizedBox(width: 18),
            Text(name, style: AppTextStyles.titleH2),
          ],
        ),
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
