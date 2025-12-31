import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:image_picker/image_picker.dart';
import 'package:validatorless/validatorless.dart';

import '../../core/image_picker/images_picker_custom.dart';
import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/text_styles.dart';
import '../../core/ui/widgets/button_custom.dart';
import '../../core/ui/widgets/loader_and_message.dart';
import '../home/widget/text_field_custom.dart';
import 'add_drink_controller.dart';
import 'widget/add_text_field.dart';
import 'widget/good_practices.dart';

class AddDrinkPage extends StatefulWidget {
  const AddDrinkPage({super.key});

  @override
  State<AddDrinkPage> createState() => _AddDrinksState();
}

class _AddDrinksState extends State<AddDrinkPage> {
  final _nameTextEdi = TextEditingController();
  final _preparationMethodTextEdi = TextEditingController();
  final _linkImageTextEdi = TextEditingController();
  final _decorationTextEdi = TextEditingController();
  final _addDrinkController = Modular.get<AddDrinkController>();
  final _formKey = GlobalKey<FormState>();

  List<String> ingredients = [];

  XFile? image;

  @override
  void dispose() {
    _nameTextEdi.dispose();
    _preparationMethodTextEdi.dispose();
    _linkImageTextEdi.dispose();
    _decorationTextEdi.dispose();
    super.dispose();
  }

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
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsetsGeometry.only(top: 45, bottom: 15),
                child: InkWell(
                  onTap: () async {
                    final result = await ImagePickerCustom().getImage();
                    result.when(
                      success: (file) => setState(() => image = file),
                      failure: (exception) =>
                          LoaderAndMessage.messageError(exception.toString()),
                    );
                  },
                  child: Center(
                    child: image != null
                        ? Image.file(
                            File(image!.path),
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
                text: 'Link de Imagem',
                controller: _linkImageTextEdi,
              ),

              const SizedBox(height: 10),
              TextFieldCustom(
                text: 'Nome do Drink',
                controller: _nameTextEdi,
                validator: Validatorless.required('Campo Obrigatório!'),
              ),

              AddTextField(
                onIngredientsChanged: (newIngredients) {
                  ingredients = newIngredients;
                },
              ),
              const SizedBox(height: 10),
              TextFieldCustom(
                text: 'Opcional - Descrição',
                controller: _decorationTextEdi,
              ),
              const SizedBox(height: 10),
              TextFieldCustom(
                text: 'Modo de Preparo',
                controller: _preparationMethodTextEdi,
                minLines: 3,
              ),
              const SizedBox(height: 15),
              const GoodPractices(),
              Padding(
                padding: const EdgeInsets.only(top: 15, bottom: 35),
                child: ButtonCustom(
                  label: "salvar",
                  backgroundColor: AppColors.secondaryColor,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _addDrinkController.addDrink(
                        ingredients: ingredients,
                        name: _nameTextEdi.text,
                        image: image?.path,
                        decoration: _decorationTextEdi.text,
                        preparationMethod: _preparationMethodTextEdi.text,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
