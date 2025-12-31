import 'package:image_picker/image_picker.dart';

import '../result.dart';

class ImagePickerCustom {
  Future<Result<XFile>> getImage() async {
    try {
      final file = await ImagePicker().pickImage(source: ImageSource.gallery);

      if (file == null) {
        return Failure(Exception('Nenhuma imagem selecionada'));
      }

      return Success(file);
    } catch (e) {
      return Failure(Exception('Erro ao selecionar imagem'));
    }
  }
}
