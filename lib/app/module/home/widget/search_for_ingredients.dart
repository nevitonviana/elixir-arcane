import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../core/helpers/arguments.dart';
import '../../../core/helpers/constants.dart';
import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/text_styles.dart';
import '../../../core/ui/widgets/loader_and_message.dart';
import 'menu_ingredients.dart';
import 'text_field_custom.dart';

class SearchForIngredients extends StatefulWidget {
  const SearchForIngredients({super.key});

  @override
  State<SearchForIngredients> createState() => _SearchForIngredientsState();
}

class _SearchForIngredientsState extends State<SearchForIngredients> {
  var _ingredients = <String>[];

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.accent),
        title: Text(
          'Buscar por Ingredimentes',
          style: AppTextStyles.titleH2.copyWith(color: AppColors.accent),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              if (_ingredients.isEmpty) {
                LoaderAndMessage.messageInfo(
                  'Adicione ao menos um ingrediente',
                );
                return;
              }
              Modular.to.popAndPushNamed(
                Constants.SEARCHRESULTS,
                arguments: Arguments.searchDrinks(ingredientsSearch: _ingredients),
              );
            },
            icon: const Icon(Icons.search_rounded, size: 35),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 15, bottom: 35),
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsetsGeometry.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      flex: 14,
                      child: TextFieldCustom(
                        text: 'Nome do Ingrediente',
                        controller: controller,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: IconButton(
                        onPressed: () {
                          _ingredients.add(controller.text);
                          controller.clear();
                          setState(() {});
                        },
                        icon: const Icon(
                          Icons.add,
                          size: 45,
                          color: AppColors.secondaryAccentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Indredientes Adicionados',
                style: AppTextStyles.titleH3.copyWith(
                  color: AppColors.lightBeige,
                ),
              ),
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _ingredients.length,
                  itemBuilder: (_, index) {
                    final ingredient = _ingredients[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Chip(
                        elevation: 3,
                        label: Text(
                          ingredient,
                          style: AppTextStyles.body.copyWith(
                            fontSize: 18,
                            color: AppColors.mutedBrownColor,
                          ),
                        ),
                        onDeleted: () {
                          _ingredients.removeAt(index);
                          setState(() {});
                        },
                      ),
                    );
                  },
                ),
              ),
              Text(
                "Ingredientes",
                style: AppTextStyles.titleH2.copyWith(
                  color: AppColors.lightBeige,
                ),
              ),
              const SizedBox(height: 10),
              MenuIngredients(
                onIngredientsChanged: (value) {
                  setState(() {
                    _ingredients = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
