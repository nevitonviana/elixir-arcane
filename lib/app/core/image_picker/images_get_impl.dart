import 'dart:ui';

import 'package:image_picker/image_picker.dart';

import '../exceptions/data_exceptions.dart';
import '../result.dart';

class ImagesGet {
  Future<Result<XFile>> getImage() async {
    try {
      final result = await ImagePicker().pickImage(source: ImageSource.gallery);
      return result != null
          ? Success(result)
          : Failure(DataExceptions(message: 'Nenhuma imagem selecionada'));
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao selecionar imagem'));
    }
  }
}
