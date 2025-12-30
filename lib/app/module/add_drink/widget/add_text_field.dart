import 'package:flutter/material.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/widgets/button_custom.dart';
import '../../home/widget/text_field_custom.dart';

class AddTextField extends StatefulWidget {
  const AddTextField({super.key, required this.onIngredientsChanged});

  final Function(List<String>) onIngredientsChanged;

  @override
  State<AddTextField> createState() => _AddTextFieldState();
}

class _AddTextFieldState extends State<AddTextField> {
  final List<TextEditingController> _ingredientControllers = [];
  final List<FocusNode> _ingredientFocusNodes = [];

  void _notifyIngredientsChanged() {
    final ingredients = _ingredientControllers
        .map((controller) => controller.text)
        .toList();
    widget.onIngredientsChanged(ingredients);
  }

  void _addIngredientField() {
    setState(() {
      final controller = TextEditingController();
      final focusNode = FocusNode();

      _ingredientControllers.add(controller);
      _ingredientFocusNodes.add(focusNode);
    });

    _notifyIngredientsChanged();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_ingredientFocusNodes.isNotEmpty) {
        // ignore: use_build_context_synchronously
        FocusScope.of(context).requestFocus(_ingredientFocusNodes.last);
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

      _notifyIngredientsChanged();
    }
  }

  @override
  void initState() {
    super.initState();
    // Adiciona o primeiro campo
    setState(() {
      final controller = TextEditingController();
      final focusNode = FocusNode();

      controller.addListener(_notifyIngredientsChanged);
      _ingredientControllers.add(controller);
      _ingredientFocusNodes.add(focusNode);
    });

    // Notifica após o frame ser renderizado
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyIngredientsChanged();
    });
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
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: TextFieldCustom(
              autofocus: true,
              controller: _ingredientControllers[index],
              validator: Validatorless.required('Campo Obrigatório!'),
              text: '50ml De Rum',
              onChanged: (_) => _notifyIngredientsChanged(),
              onPressed: () {
                _removeIngredientField(index);
              },
            ),
          );
        }),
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
