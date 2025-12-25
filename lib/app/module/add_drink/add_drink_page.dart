import 'dart:io';

import 'package:flutter/material.dart';

import '../../core/image_picker/images_get_impl.dart';
import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/text_styles.dart';
import '../../core/ui/widgets/button_custom.dart';
import '../home/widget/text_field_custom.dart';
import 'widget/add_text_field.dart';
import 'widget/good_practices.dart';

class AddDrinkPage extends StatefulWidget {
  const AddDrinkPage({super.key});

  @override
  State<AddDrinkPage> createState() => _AddDrinksState();
}

class _AddDrinksState extends State<AddDrinkPage> {
  var image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Adicionar Drink',
          style: AppTextStyles.titleH2.copyWith(color: AppColors.accent),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.secondaryAccentColor),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsGeometry.only(top: 45, bottom: 15),
              child: InkWell(
                onTap: () async {
                  image = await ImagesGet().getImage();
                  setState(() {});
                },
                child: Center(
                  child: image != null
                      ? Image.file(
                          File(image.value!.path),
                          height: 185,
                          width: 300,

                          fit: BoxFit.cover,
                        )
                      : Column(
                          children: [
                            const Icon(
                              Icons.local_bar,
                              size: 82,
                              color: Color(0xFFF2A840),
                            ),
                            Text(
                              "Adiciona Image da Galeria",
                              style: AppTextStyles.body.copyWith(
                                color: AppColors.lightBeige,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            TextFieldCustom(
              text: 'Nome do Drink',
              controller: TextEditingController(),
            ),

            const AddTextField(),
            const SizedBox(height: 10),
            TextFieldCustom(
              text: 'Modo de Preparo',
              controller: TextEditingController(),
              minLines: 3,
            ),
            const SizedBox(height: 15),
            const GoodPractices(),
            const SizedBox(height: 15),
            const ButtonCustom(
              label: "salvar",
              backgroundColor: AppColors.secondaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
