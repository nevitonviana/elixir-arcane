import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/text_styles.dart';
import '../../core/ui/widgets/image_cache.dart';
import '../../core/ui/widgets/loader_and_message.dart';
import '../../models/recipe_model.dart';
import 'detail_drink_controller.dart';
import 'widget/ingredient.dart';

class DetailDrinkPage extends StatefulWidget {
  const DetailDrinkPage({super.key, required RecipeModel recipeModel})
    : _recipeModel = recipeModel;

  final RecipeModel _recipeModel;

  @override
  State<DetailDrinkPage> createState() => _DetailDrinkPageState();
}

class _DetailDrinkPageState extends State<DetailDrinkPage> {
  final _controller = Modular.get<DetailDrinkController>();

  String _isNotNull(String? decoration) {
    if (decoration != null && decoration.isNotEmpty) {
      return decoration;
    } else {
      return "Nenhuma descrição informada";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.accent),
        centerTitle: true,
        title: Text(
          "Detalher do drink",
          style: AppTextStyles.titleH2.copyWith(color: AppColors.accent),
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsGeometry.only(right: 5),
            child: IconButton(
              icon: const Icon(
                Icons.delete_rounded,
                color: AppColors.redColor,
                size: 30,
              ),
              onPressed: () {
                LoaderAndMessage.deleteConfirm(
                  onDelete: () => _controller.deleteDrink(widget._recipeModel),
                  message: widget._recipeModel.name,
                  context: context,
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 15),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: ImageCaches(imageUrl: widget._recipeModel.image),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(vertical: 20),
                child: Text(
                  widget._recipeModel.name,
                  style: AppTextStyles.titleH2.copyWith(
                    fontSize: 30,
                    color: AppColors.accent,
                  ),
                ),
              ),
              Text(
                'Indredientes',
                style: AppTextStyles.titleH3.copyWith(
                  color: AppColors.lightBeige,
                  fontSize: 18,
                ),
              ),
              ListView.builder(
                physics: const ScrollPhysics(parent: BouncingScrollPhysics()),
                shrinkWrap: true,
                itemCount: widget._recipeModel.ingredients.length,
                padding: const EdgeInsets.only(top: 20),
                itemBuilder: (context, index) {
                  final ingredient = widget._recipeModel.ingredients[index];
                  return Ingredient(ingredient: ingredient);
                },
              ),

              Padding(
                padding: const EdgeInsetsGeometry.symmetric(vertical: 15),
                child: Text(
                  "Modo de Preparo",
                  style: AppTextStyles.titleH3.copyWith(
                    color: AppColors.lightBeige,
                    fontSize: 18,
                  ),
                ),
              ),
              Text(
                _isNotNull(widget._recipeModel.preparationMethod),
                style: AppTextStyles.body.copyWith(color: AppColors.lightBeige),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(vertical: 15),
                child: Text(
                  "Descrição do Drink",
                  style: AppTextStyles.titleH3.copyWith(
                    color: AppColors.lightBeige,
                    fontSize: 18,
                  ),
                ),
              ),
              Text(
                _isNotNull(widget._recipeModel.decoration),
                style: AppTextStyles.body.copyWith(color: AppColors.lightBeige),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
