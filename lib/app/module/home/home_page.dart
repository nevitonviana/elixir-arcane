import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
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
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();
  final _homeController = Modular.get<HomeController>();

  bool isSearch = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerCustom(controller: _homeController),
      drawerDragStartBehavior: DragStartBehavior.start,
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.secondaryAccentColor,
        onPressed: () {
          Navigator.of(context).pushNamed(Constants.ADDDRINKS);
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
                if (_controller.text.isNotEmpty && isSearch) {
                  Modular.to.pushNamed(
                    Constants.SEARCHRESULTS,
                    arguments: Arguments(search: _controller.text),
                  );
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
          replacement: TextFieldCustom(text: 'Buscar', controller: _controller),
          child: Text(
            "Elixir Arcane",
            style: AppTextStyles.titleH1.copyWith(color: AppColors.accent),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      body: Container(
        color: Colors.transparent,
        child: RefreshIndicator(
          onRefresh: () async {},
          child: GridView.builder(
            physics: const ScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            itemCount: 1,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              mainAxisSpacing: 25,
              crossAxisSpacing: 25,
              maxCrossAxisExtent: 250,
              mainAxisExtent: 200,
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
      ),
    );
  }
}
