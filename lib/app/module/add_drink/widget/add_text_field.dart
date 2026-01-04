import 'package:flutter/material.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/widgets/button_custom.dart';
import '../../home/widget/text_field_custom.dart';

class AddTextField extends StatefulWidget {
  const AddTextField({
    super.key,
    required this.onIngredientsChanged,
    this.initialIngredients,
  });

  final Function(List<String>) onIngredientsChanged;
  final List<String>? initialIngredients;
  @override
  State<AddTextField> createState() => _AddTextFieldState();
}

class _AddTextFieldState extends State<AddTextField> {
  final List<TextEditingController> _ingredientControllers = [];
  final List<FocusNode> _ingredientFocusNodes = [];
  bool _initialized = false;

  void _notifyIngredientsChanged() {
    final ingredients = _ingredientControllers
        .where((controller) => controller.text.isNotEmpty)
        .map((controller) => controller.text)
        .toList();
    widget.onIngredientsChanged(ingredients);
  }

  void _addIngredientField({String? initialValue}) {
    setState(() {
      final controller = TextEditingController();
      final focusNode = FocusNode();

      if (initialValue != null) {
        controller.text = initialValue;
      }

      controller.addListener(_notifyIngredientsChanged);
      _ingredientControllers.add(controller);
      _ingredientFocusNodes.add(focusNode);
    });

    _notifyIngredientsChanged();

    if (initialValue == null || initialValue.isEmpty) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (_ingredientFocusNodes.isNotEmpty) {
          // ignore: use_build_context_synchronously
          FocusScope.of(context).requestFocus(_ingredientFocusNodes.last);
        }
      });
    }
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
    } else {
      _ingredientControllers[index].clear();
      _notifyIngredientsChanged();
    }
  }

  void _initializeFields() {
    if (_initialized) return;

    for (var controller in _ingredientControllers) {
      controller.dispose();
    }
    for (var focusNode in _ingredientFocusNodes) {
      focusNode.dispose();
    }

    _ingredientControllers.clear();
    _ingredientFocusNodes.clear();

    if (widget.initialIngredients != null &&
        widget.initialIngredients!.isNotEmpty) {
      for (var ingredient in widget.initialIngredients!) {
        _addIngredientField(initialValue: ingredient);
      }
    } else {
      _addIngredientField();
    }
    _initialized = true;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeFields();
      _notifyIngredientsChanged();
    });
  }

  @override
  void didUpdateWidget(AddTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.initialIngredients != oldWidget.initialIngredients) {
      _initialized = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _initializeFields();
        _notifyIngredientsChanged();
      });
    }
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
