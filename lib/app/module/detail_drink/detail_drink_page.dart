import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../core/helpers/arguments.dart';
import '../../core/helpers/constants.dart';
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
  late RecipeModel _recipeModel;

  String _isNotNull(String? decoration) {
    if (decoration != null && decoration.isNotEmpty) {
      return decoration;
    } else {
      return "Nenhuma descrição informada";
    }
  }

  @override
  void initState() {
    super.initState();
    _recipeModel = widget._recipeModel;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            print('voltar');
            if (_recipeModel == widget._recipeModel) {
              print('voltar sem mudar');
              Navigator.of(context).pop();
            } else {
              print('voltar com mudar');
              Navigator.of(context).pop(
                Arguments.updateList(recipe: _recipeModel, action: 'update'),
              );
            }
          },
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.accent),
        ),
        iconTheme: const IconThemeData(color: AppColors.accent),
        centerTitle: true,
        title: Text(
          "Detalher do drink",
          style: AppTextStyles.titleH2.copyWith(color: AppColors.accent),
        ),
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                onTap: () async {
                  RecipeModel result =
                      await Modular.to.pushNamed(
                            Constants.ADDDRINKS,
                            arguments: _recipeModel,
                          )
                          as RecipeModel;
                  _recipeModel = result;
                  setState(() {});
                },
                child: const ListTile(
                  leading: Icon(Icons.edit, color: AppColors.accent),
                  title: Text("Editar Drink"),
                ),
              ),
              PopupMenuItem(
                onTap: () {
                  LoaderAndMessage.deleteConfirm(
                    onDelete: () => _controller.deleteDrink(_recipeModel),
                    message: _recipeModel.name,
                    context: context,
                  );
                },
                child: const ListTile(
                  leading: Icon(
                    Icons.delete_rounded,
                    color: AppColors.redColor,
                    size: 30,
                  ),
                  title: Text('Deletar Drink'),
                ),
              ),
            ],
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
                child: ImageCaches(imageUrl: _recipeModel.image),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(vertical: 20),
                child: Text(
                  _recipeModel.name,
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
                itemCount: _recipeModel.ingredients.length,
                padding: const EdgeInsets.only(top: 20),
                itemBuilder: (context, index) {
                  final ingredient = _recipeModel.ingredients[index];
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
                _isNotNull(_recipeModel.preparationMethod),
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
                _isNotNull(_recipeModel.decoration),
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
