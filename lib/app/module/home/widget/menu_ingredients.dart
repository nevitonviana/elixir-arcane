import 'package:flutter/material.dart';

import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/text_styles.dart';
import 'card_Ingredient.dart';
import 'list_ingredients.dart';

class MenuIngredients extends StatefulWidget {
  const MenuIngredients({super.key});

  @override
  State<MenuIngredients> createState() => _MenuIngredientsState();
}

class _MenuIngredientsState extends State<MenuIngredients> {
  var ingredients = <String>[];
  bool selecida = false;

  @override
  Widget build(BuildContext context) {
    print(ingredients);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          "Destilados",
          style: AppTextStyles.body.copyWith(color: AppColors.mutedBrownColor),
        ),
        SizedBox(
          height: 80,
          child: ListView.builder(
            itemCount: ListIngredients.DISTILLED.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final ingredient = ListIngredients.DISTILLED[index];
              return CardIngredient(
                label: ingredient,
                onSelected: (value) {
                  setState(() {
                    selecida = value;
                    if (!false) ingredients.add(ingredient);
                    if (!value) {
                      ingredients.remove(ingredient);
                    }
                  });
                },
                selected: selecida,
              );
            },
          ),
        ),
        Text(
          "Frutas",
          style: AppTextStyles.body.copyWith(color: AppColors.mutedBrownColor),
        ),
        SizedBox(
          height: 80,
          child: ListView.builder(
            itemCount: ListIngredients.FRUITS.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final ingredient = ListIngredients.FRUITS[index];
              return CardIngredient(
                label: ingredient,
                onSelected: (value) {
                  setState(() {
                    selecida = value;
                    if (!false) ingredients.add(ingredient);
                    if (!value) {
                      ingredients.remove(ingredient);
                    }
                  });
                },
                selected: selecida,
              );
            },
          ),
        ),
        Text(
          "Sucos",
          style: AppTextStyles.body.copyWith(color: AppColors.mutedBrownColor),
        ),
        SizedBox(
          height: 80,
          child: ListView.builder(
            itemCount: ListIngredients.JUICES.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final ingredient = ListIngredients.JUICES[index];
              return CardIngredient(
                label: ingredient,
                onSelected: (value) {
                  setState(() {
                    selecida = value;
                    if (!false) ingredients.add(ingredient);
                    if (!value) {
                      ingredients.remove(ingredient);
                    }
                  });
                },
                selected: selecida,
              );
            },
          ),
        ),
        Text(
          "Especiarias",
          style: AppTextStyles.body.copyWith(color: AppColors.mutedBrownColor),
        ),
        SizedBox(
          height: 80,
          child: ListView.builder(
            itemCount: ListIngredients.SPICES.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final ingredient = ListIngredients.SPICES[index];
              return CardIngredient(
                label: ingredient,
                onSelected: (value) {
                  setState(() {
                    selecida = value;
                    if (!false) ingredients.add(ingredient);
                    if (!value) {
                      print('$ingredients');
                      ingredients.removeAt(index);
                    }
                  });
                },
                selected: selecida,
              );
            },
          ),
        ),
      ],
    );
  }
}
