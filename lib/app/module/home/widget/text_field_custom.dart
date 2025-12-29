import 'package:flutter/material.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/text_styles.dart';

class TextFieldCustom extends StatelessWidget {
  const TextFieldCustom({
    super.key,
    required this.controller,
    required this.text,
    this.validator,
    this.onPressed,
    this.minLines = 1,
    this.onChanged,  this.autofocus = false,
  });

  final String text;

  final String? Function(String?)? validator;

  final Function(String)? onChanged;

  final VoidCallback? onPressed;
  final int minLines;

  final bool autofocus;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: autofocus,
      validator: validator,
      textAlignVertical: TextAlignVertical.center,
      onChanged: onChanged,
      textAlign: TextAlign.center,
      style: AppTextStyles.body,
      keyboardType: TextInputType.webSearch,
      controller: controller,
      minLines: minLines,
      maxLines: null,
      decoration: InputDecoration(
        suffixIcon: onPressed != null
            ? IconButton(
                onPressed: onPressed,
                icon: const Icon(
                  Icons.close,
                  color: AppColors.redColor,
                  size: 25,
                ),
              )
            : null,

        floatingLabelBehavior: FloatingLabelBehavior.never,
        floatingLabelAlignment: FloatingLabelAlignment.center,
        filled: true,
        fillColor: AppColors.primaryLightColor,
        isDense: true,
        hintStyle: AppTextStyles.titleH3,
        hintText: text,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
