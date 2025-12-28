import 'package:flutter/material.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/widgets/button_custom.dart';
import '../../home/widget/text_field_custom.dart';

class AddTextField extends StatefulWidget {
  const AddTextField({super.key});

  @override
  State<AddTextField> createState() => _AddTextFieldState();
}

class _AddTextFieldState extends State<AddTextField> {
  final List<TextEditingController> _ingredientControllers = [];
  final List<FocusNode> _ingredientFocusNodes = [];

  void _addIngredientField() {
    setState(() {
      final controller = TextEditingController();
      final focusNode = FocusNode();

      _ingredientControllers.add(controller);
      _ingredientFocusNodes.add(focusNode);
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_ingredientFocusNodes.isNotEmpty) {
        // ignore: use_build_context_synchronously
        FocusScope.of(context,).requestFocus(_ingredientFocusNodes.last);
      }
    });
  }

  void _removeIngredientField(int index) {
    if (_ingredientControllers.length > 1) {
      setState(() {
        _ingredientControllers[index].dispose();
        _ingredientFocusNodes[index].dispose();

        _ingredientControllers.removeAt(index);
        _ingredientFocusNodes.removeAt(index);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _addIngredientField();
  }

  @override
  void dispose() {
    for (var controller in _ingredientControllers) {
      controller.dispose();
    }

    for (var focusNode in _ingredientFocusNodes) {
      focusNode.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        ...List.generate(_ingredientControllers.length, (index) {
          return TextFieldCustom(
              controller: _ingredientControllers[index],
              validator: Validatorless.required('Campo Obrigatório!'),
              text: '50ml De Rum',
              onPressed: ()
          {
            _removeIngredientField(index);
          },);
        }),
        const SizedBox(height: 10),
        SizedBox(
          child: ButtonCustom(
            label: 'Adicionar Ingrediente',
            onPressed: _addIngredientField,
            backgroundColor: AppColors.mutedBrownColor.withValues(alpha: 0.3),
          ),
        ),
      ],
    );
  }
}
