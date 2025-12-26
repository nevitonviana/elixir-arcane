import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/ui/themes/colors.dart';
import '../../../core/ui/themes/images.dart';
import '../../../core/ui/themes/text_styles.dart';

class DrawerCustom extends StatelessWidget {
  const DrawerCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      child: Drawer(
        backgroundColor: AppColors.primaryLightColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ListTile(
              onTap: () {
                Modular.to.pushNamed(
                  '${Constants.HOME}${Constants.SEARCHRFORINGREDIENTS}',
                );
              },
              leading: Image.asset(
                Images.DRINK,
                width: 40,
                color: AppColors.mutedBrownColor,
              ),
              title: Text(
                "Buscar por indredientes",
                style: AppTextStyles.body.copyWith(
                  color: AppColors.secondaryAccentColor,
                ),
              ),
            ),
            const Divider(
              height: 15,
              color: AppColors.lightBeige,
              indent: 15,
              endIndent: 15,
            ),
            ListTile(
              onTap: () {
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil(Constants.LOGIN, (route) => false);
              },
              title: Text(
                "Sair",
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.secondaryAccentColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
