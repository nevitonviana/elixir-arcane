import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../core/helpers/arguments.dart';
import '../../core/helpers/constants.dart';
import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/text_styles.dart';
import '../../models/recipe_model.dart';
import '../home/widget/card_custom.dart';

class SearchResultsPage extends StatefulWidget {
  const SearchResultsPage({super.key, required this.search});

  final Arguments search;

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage> {

  @override
  void initState() {
    super.initState();
    print(widget.search.search);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.accent),
        elevation: 1,
        title: Text(
          "Resultado",
          style: AppTextStyles.titleH2.copyWith(color: AppColors.accent),
        ),
        centerTitle: true,
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 15, bottom: 35),
        color: Colors.transparent,
        child: GridView.builder(
          physics: const ScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          itemCount: 1,
          padding: const EdgeInsets.symmetric(horizontal: 35),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            mainAxisSpacing: 25,
            crossAxisSpacing: 25,
            maxCrossAxisExtent: 350,
            mainAxisExtent: 300,
          ),
          itemBuilder: (context, index) {
            final drink = const RecipeModel(
              id: 'id',
              name: 'name',
              ingredients: ["", ""],
            );
            return CardCustom(
              onTap: () {
                Navigator.of(
                  context,
                ).pushNamed(Constants.DETAILDRINK, arguments: drink);
              },
              imageUrl:
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOlBuOZJh4p8uIjIt2VnxbD2l-XRMDOEabGw&s",
              title: 'title',
            );
          },
        ),
      ),
    );
  }
}
