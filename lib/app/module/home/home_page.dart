import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../core/helpers/arguments.dart';
import '../../core/helpers/constants.dart';
import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/text_styles.dart';
import '../../models/recipe_model.dart';
import 'home_controller.dart';
import 'widget/card_custom.dart';
import 'widget/drawer_custom.dart';
import 'widget/text_field_custom.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.recipeUpdate});

  final Arguments? recipeUpdate;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _searchTextEdi = TextEditingController();
  final _homeController = Modular.get<HomeController>();

  bool isSearch = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _homeController.getReceipts();
  }

  @override
  void dispose() {
    _searchTextEdi.clear();
    _searchTextEdi.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerCustom(controller: _homeController),
      drawerDragStartBehavior: DragStartBehavior.start,
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.secondaryAccentColor,
        onPressed: () async {
          final result = await Navigator.of(
            context,
          ).pushNamed(Constants.ADDDRINKS);
          if (result != null) {
            _homeController.updateList(
              recipe: result as RecipeModel,
              action: 'add',
            );
          }
        },
        child: const Icon(Icons.add, size: 35),
      ),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.accent),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: InkWell(
              onTap: () {
                setState(() {
                  isSearch = !isSearch;
                });
                if (_searchTextEdi.text.isNotEmpty && isSearch) {
                  Modular.to.pushNamed(
                    Constants.SEARCHRESULTS,
                    arguments: Arguments.searchDrinks(
                      search: _searchTextEdi.text,
                    ),
                  );
                  _searchTextEdi.clear();
                }
              },
              child: const Icon(
                Icons.search_rounded,
                size: 35,
                color: AppColors.accent,
              ),
            ),
          ),
        ],
        centerTitle: true,
        title: Visibility(
          visible: isSearch,
          replacement: TextFieldCustom(
            autofocus: true,
            text: 'Buscar',
            controller: _searchTextEdi,
          ),
          child: Text(
            "Elixir Arcane",
            style: AppTextStyles.titleH1.copyWith(color: AppColors.accent),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      body: Container(
        color: Colors.transparent,
        padding: const EdgeInsetsGeometry.only(bottom: 40),
        child: Observer(
          builder: (BuildContext context) {
            return RefreshIndicator(
              onRefresh: () async {
                await _homeController.getReceipts();
              },
              child: _homeController.listReceipts.isNotEmpty
                  ? GridView.builder(
                      physics: const ScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      itemCount: _homeController.listReceipts.length,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            mainAxisSpacing: 25,
                            crossAxisSpacing: 25,
                            maxCrossAxisExtent: 250,
                            mainAxisExtent: 200,
                          ),
                      itemBuilder: (context, index) {
                        final drink = _homeController.listReceipts[index];
                        return CardCustom(
                          onTap: () async {
                            final result =
                                await Navigator.of(context).pushNamed(
                                      Constants.DETAILDRINK,
                                      arguments: drink,
                                    )
                                    as Arguments?;
                            if (result != null) {
                              if (result.action == 'update') {
                                _homeController.updateList(
                                  recipe: result.recipe!,
                                  action: 'update',
                                );
                              } else if (result.action == 'delete') {
                                _homeController.updateList(
                                  recipe: result.recipe!,
                                  action: 'delete',
                                );
                              }
                            }
                          },
                          imageUrl: drink.image,
                          title: drink.name,
                        );
                      },
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Center(
                          child: Text(
                            'Não ha ningum Drink cadastrado',
                            style: AppTextStyles.titleH2,
                          ),
                        ),
                        IconButton(
                          onPressed: () => _homeController.getReceipts(),
                          icon: const Icon(Icons.refresh, size: 55),
                        ),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}
