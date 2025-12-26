import 'package:flutter/material.dart';

import '../../../core/ui/themes/colors.dart';

class TextFormFieldCustom extends StatefulWidget {
  const TextFormFieldCustom({
    super.key,
    required this.label,
    this.obscureText = false,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.icon,
    this.controller,
  });

  final String label;
  final bool obscureText;

  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final IconData? icon;

  @override
  State<TextFormFieldCustom> createState() => _TextFormFieldCustomState();
}

class _TextFormFieldCustomState extends State<TextFormFieldCustom> {
  bool isObscure = false;

  @override
  void initState() {
    super.initState();
    setState(() {
      isObscure = !widget.obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.primaryColor,
        border: InputBorder.none,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        labelText: widget.label,
        labelStyle: const TextStyle(color: Colors.white),
        prefixIcon: InkWell(
          onTap: () {
            setState(() {
              isObscure = !isObscure;
            });
          },
          child: Icon(
            widget.obscureText
                ? isObscure
                      ? Icons.lock_open_outlined
                      : widget.icon
                : widget.icon,
            color: AppColors.accent,
            size: 27,
          ),
        ),
      ),
      style: const TextStyle(color: Colors.white),
      obscureText: isObscure ? false : widget.obscureText,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
    );
  }
}
