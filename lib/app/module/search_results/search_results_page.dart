import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../core/helpers/arguments.dart';
import '../../core/helpers/constants.dart';
import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/text_styles.dart';
import '../../models/recipe_model.dart';
import '../home/widget/card_custom.dart';
import 'search_results_controller.dart';

class SearchResultsPage extends StatefulWidget {
  const SearchResultsPage({super.key, required this.search});

  final Arguments search;

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage> {
  final _controller = Modular.get<SearchResultsController>();

  Future<void> searchDrink() async {
    if (widget.search.search != null && widget.search.search!.isNotEmpty) {
      await _controller.searchDrink(query: widget.search.search!);
    } else if (widget.search.ingredientsSearch != null &&
        widget.search.ingredientsSearch!.isNotEmpty) {
      await _controller.searchForIngredientsDrink(
        ingredients: widget.search.ingredientsSearch!,
      );
    }
  }

  @override
  didChangeDependencies() {
    super.didChangeDependencies();
    searchDrink();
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
      body: Observer(
        builder: (BuildContext context) {
          return _controller.listReceipts.isNotEmpty
              ? Container(
                  margin: const EdgeInsets.only(top: 15, bottom: 35),
                  color: Colors.transparent,
                  child: GridView.builder(
                    physics: const ScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    itemCount: _controller.listReceipts.length,
                    padding: const EdgeInsets.symmetric(horizontal: 35),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          mainAxisSpacing: 25,
                          crossAxisSpacing: 25,
                          maxCrossAxisExtent: 350,
                          mainAxisExtent: 300,
                        ),
                    itemBuilder: (context, index) {
                      final drink = _controller.listReceipts[index];
                      return CardCustom(
                        onTap: () {
                          Navigator.of(
                            context,
                          ).pushNamed(Constants.DETAILDRINK, arguments: drink);
                        },
                        imageUrl: drink.image!,
                        title: drink.name,
                      );
                    },
                  ),
                )
              : const Center(
                  child: Text(
                    'Nenhuma receita encontrada',
                    style: AppTextStyles.titleH2,
                  ),
                );
        },
      ),
    );
  }
}
