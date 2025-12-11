import 'package:flutter/material.dart';

import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/text_styles.dart';
import '../../core/ui/widgets/image_cache.dart';
import '../../models/recipe_model.dart';
import 'widget/ingredient.dart';

class DetailDrinkPage extends StatefulWidget {
  final RecipeModel _recipeModel;

  const DetailDrinkPage({super.key, required RecipeModel recipeModel})
    : _recipeModel = recipeModel;

  @override
  State<DetailDrinkPage> createState() => _DetailDrinkPageState();
}

class _DetailDrinkPageState extends State<DetailDrinkPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.accent),
        centerTitle: true,
        title: Text(
          "DetailDrink",
          style: AppTextStyles.titleH2.copyWith(color: AppColors.accent),
        ),
        actions: [
          const Padding(
            padding: EdgeInsetsGeometry.only(right: 5),
            child: Icon(
              Icons.delete_rounded,
              color: AppColors.redColor,
              size: 30,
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
              const SizedBox(
                width: double.infinity,
                child: ImageCaches(
                  imageUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOlBuOZJh4p8uIjIt2VnxbD2l-XRMDOEabGw&s',
                ),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(vertical: 20),
                child: Text(
                  'Morijo',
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
                itemCount: 5,
                padding: const EdgeInsets.only(top: 20),
                itemBuilder: (context, index) {
                  return const Ingredient(name: "name", ml: "50");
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
                '''
                Lorem ipsum dolor sit amet . Os operadores gráficos e tipográficos sabem disso bem, na realidade, todas as profissões que lidam com o universo da comunicação têm um relacionamento estável com essas palavras, mas o que é? Lorem ipsum é um texto fofo sem qualquer sentido.
        
        É uma seqüência de palavras latinas que, como estão posicionadas, não formem frases com um sentido completo, mas dão vida a um texto de teste útil para preencher espaços que irão Posteriormente serão ocupados a partir de textos ad hoc compostos por profissionais de comunicação.
                ''',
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
