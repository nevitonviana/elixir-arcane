import 'package:flutter/material.dart';

void main() {
  runApp(AddDrinkApp());
}

class AddDrinkApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Elixir Arcane - Criar Drink',
      theme: ThemeData(
        primaryColor: Color(0xFF3A2541),
        scaffoldBackgroundColor: Color(0xFF3A2541),
        fontFamily: 'Inter',
        colorScheme: ColorScheme.dark(
          primary: Color(0xFFF2A840),
          secondary: Color(0xFFD78247),
          error: Color(0xFFC83C40),
          background: Color(0xFF3A2541),
          surface: Color(0xFF252A40),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF252A40),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Color(0xFF7E4D4C)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Color(0xFF7E4D4C)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Color(0xFFF2A840)),
          ),
          hintStyle: TextStyle(color: Color(0xFF7E4D4C)),
          labelStyle: TextStyle(color: Color(0xFFF2A840)),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Color(0xFFC83C40)),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFF2A840),
            foregroundColor: Color(0xFF3A2541),
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
            elevation: 0,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            side: BorderSide(color: Color(0xFFD78247)),
          ),
        ),
      ),
      home: AddDrinkScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AddDrinkScreen extends StatefulWidget {
  @override
  _AddDrinkScreenState createState() => _AddDrinkScreenState();
}

class _AddDrinkScreenState extends State<AddDrinkScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers para os campos fixos
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();

  // Lista dinâmica de ingredientes
  List<TextEditingController> _ingredientControllers = [];
  List<FocusNode> _ingredientFocusNodes = [];

  // Variáveis de estado
  String? _selectedCategory;
  bool _isSubmitting = false;

  // Opções de categoria
  final List<String> _categories = [
    'Clássico',
    'Tropical',
    'Elixir',
    'Poção',
    'Encanto',
    'Shot',
    'Coquetel',
    'Sem Álcool',
  ];

  @override
  void initState() {
    super.initState();
    // Inicia com um campo de ingrediente vazio
    _addIngredientField();
  }

  @override
  void dispose() {
    // Limpa todos os controllers para evitar memory leaks
    _nameController.dispose();
    _imageController.dispose();
    _instructionsController.dispose();

    for (var controller in _ingredientControllers) {
      controller.dispose();
    }

    for (var focusNode in _ingredientFocusNodes) {
      focusNode.dispose();
    }

    super.dispose();
  }

  // Função para adicionar novo campo de ingrediente
  void _addIngredientField() {
    setState(() {
      final controller = TextEditingController();
      final focusNode = FocusNode();

      _ingredientControllers.add(controller);
      _ingredientFocusNodes.add(focusNode);
    });

    // Foca automaticamente no novo campo
    Future.delayed(Duration(milliseconds: 100), () {
      if (_ingredientFocusNodes.isNotEmpty) {
        FocusScope.of(context).requestFocus(_ingredientFocusNodes.last);
      }
    });
  }

  // Função para remover campo de ingrediente
  void _removeIngredientField(int index) {
    if (_ingredientControllers.length > 1) {
      setState(() {
        _ingredientControllers[index].dispose();
        _ingredientFocusNodes[index].dispose();

        _ingredientControllers.removeAt(index);
        _ingredientFocusNodes.removeAt(index);
      });
    }
  }

  // Função para validar ingredientes
  List<String> _getValidIngredients() {
    return _ingredientControllers
        .map((controller) => controller.text.trim())
        .where((text) => text.isNotEmpty)
        .toList();
  }

  // Função para validar e submeter o formulário
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final ingredients = _getValidIngredients();

      if (ingredients.isEmpty) {
        _showErrorSnackbar('Adicione pelo menos um ingrediente!');
        return;
      }

      if (_selectedCategory == null) {
        _showErrorSnackbar('Selecione uma categoria!');
        return;
      }

      setState(() {
        _isSubmitting = true;
      });

      // Simular processamento
      Future.delayed(Duration(seconds: 1), () {
        _createDrink(ingredients);
      });
    }
  }

  // Função para criar o drink
  void _createDrink(List<String> ingredients) {
    final newDrink = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'name': _nameController.text,
      'category': _selectedCategory!,
      'image': _imageController.text.isNotEmpty
          ? _imageController.text
          : 'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b',
      'ingredients': ingredients,
      'instructions': _instructionsController.text,
      'rating': 4.0,
      'difficulty': 'Média',
      'createdAt': DateTime.now(),
    };

    print('Nova Poção Criada:');
    print('Nome: ${newDrink['name']}');
    print('Categoria: ${newDrink['category']}');
    print('Ingredientes: ${newDrink['ingredients']}');

    _showSuccessSnackbar();
    _resetForm();
  }

  // Função para mostrar snackbar de erro
  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.error_outline, color: Colors.white),
            SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Color(0xFFC83C40),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // Função para mostrar snackbar de sucesso
  void _showSuccessSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.auto_fix_high, color: Color(0xFF3A2541)),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Poção criada com sucesso! ✨',
                style: TextStyle(color: Color(0xFF3A2541)),
              ),
            ),
          ],
        ),
        backgroundColor: Color(0xFFF2A840),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );

    setState(() {
      _isSubmitting = false;
    });
  }

  // Função para resetar o formulário
  void _resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      _selectedCategory = null;

      // Limpar todos os campos de ingredientes
      for (var controller in _ingredientControllers) {
        controller.dispose();
      }
      for (var focusNode in _ingredientFocusNodes) {
        focusNode.dispose();
      }

      _ingredientControllers.clear();
      _ingredientFocusNodes.clear();

      // Adicionar um campo vazio novamente
      _addIngredientField();
    });
  }

  // Widget para o campo de ingrediente individual
  Widget _buildIngredientField(int index) {
    final isLast = index == _ingredientControllers.length - 1;

    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Campo de texto
          Expanded(
            child: TextFormField(
              controller: _ingredientControllers[index],
              focusNode: _ingredientFocusNodes[index],
              decoration: InputDecoration(
                hintText: 'Ex: 50ml de espírito arcano',
                hintStyle: TextStyle(
                  color: Color(0xFF7E4D4C).withOpacity(0.7),
                ),
                suffixIcon: _ingredientControllers.length > 1
                    ? IconButton(
                  icon: Icon(
                    Icons.close,
                    color: Color(0xFFC83C40),
                    size: 20,
                  ),
                  onPressed: () => _removeIngredientField(index),
                )
                    : null,
              ),
              style: TextStyle(
                color: Color(0xFFF5E8CC),
                fontSize: 16,
              ),
              textInputAction: isLast ? TextInputAction.done : TextInputAction.next,
              onFieldSubmitted: (_) {
                if (isLast) {
                  _ingredientFocusNodes[index].unfocus();
                } else {
                  FocusScope.of(context).requestFocus(_ingredientFocusNodes[index + 1]);
                }
              },
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Este campo é obrigatório';
                }
                return null;
              },
            ),
          ),

          // Botão de remover (se houver mais de um campo)
          if (_ingredientControllers.length > 1)
            SizedBox(
              width: 48,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _removeIngredientField(index),
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: Color(0xFFC83C40),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Color(0xFFF2A840),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  "⚗️",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            SizedBox(width: 12),
            Text(
              'Laboratório Alquímico',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFFF5E8CC),
              ),
            ),
          ],
        ),
        backgroundColor: Color(0xFF3A2541),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Color(0xFFF5E8CC)),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Campo: Nome da Poção
              _buildFormSection(
                title: 'Nome da Poção',
                isRequired: true,
                child: TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    hintText: 'Ex: Poção do Dragão',
                    prefixIcon: Icon(
                      Icons.auto_fix_high,
                      color: Color(0xFFF2A840),
                    ),
                  ),
                  style: TextStyle(color: Color(0xFFF5E8CC), fontSize: 16),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Por favor, insira um nome para a poção';
                    }
                    return null;
                  },
                ),
              ),

              SizedBox(height: 20),

              // Campo: Categoria
              _buildFormSection(
                title: 'Categoria',
                isRequired: true,
                child: DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: InputDecoration(
                    hintText: 'Selecione uma categoria',
                    prefixIcon: Icon(
                      Icons.category,
                      color: Color(0xFFF2A840),
                    ),
                  ),
                  items: _categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(
                        category,
                        style: TextStyle(color: Color(0xFFF5E8CC)),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  },
                  dropdownColor: Color(0xFF252A40),
                  validator: (value) {
                    if (value == null) {
                      return 'Por favor, selecione uma categoria';
                    }
                    return null;
                  },
                ),
              ),

              SizedBox(height: 20),

              // Campo: URL da Imagem
              _buildFormSection(
                title: 'URL da Imagem (opcional)',
                child: TextFormField(
                  controller: _imageController,
                  decoration: InputDecoration(
                    hintText: 'https://exemplo.com/imagem.jpg',
                    prefixIcon: Icon(
                      Icons.image,
                      color: Color(0xFFF2A840),
                    ),
                  ),
                  style: TextStyle(color: Color(0xFFF5E8CC), fontSize: 16),
                  keyboardType: TextInputType.url,
                ),
              ),

              SizedBox(height: 20),

              // Seção: Ingredientes
              _buildFormSection(
                title: 'Ingredientes',
                isRequired: true,
                child: Column(
                  children: [
                    // Lista de campos de ingredientes
                    ...List.generate(_ingredientControllers.length, (index) {
                      return _buildIngredientField(index);
                    }),

                    SizedBox(height: 16),

                    // Botão para adicionar novo ingrediente
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _addIngredientField,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Color(0xFF252A40).withOpacity(0.5),
                        ),
                        icon: Icon(
                          Icons.add_circle_outline,
                          color: Color(0xFFD78247),
                        ),
                        label: Text(
                          'Adicionar Ingrediente',
                          style: TextStyle(
                            color: Color(0xFFD78247),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Campo: Instruções
              _buildFormSection(
                title: 'Instruções do Ritual',
                isRequired: true,
                child: TextFormField(
                  controller: _instructionsController,
                  maxLines: 6,
                  minLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Descreva o ritual de preparo...\n\nEx:\n1. Em um cálice de cristal...\n2. Adicione os ingredientes...\n3. Mexa suavemente...',
                    alignLabelWithHint: true,
                  ),
                  style: TextStyle(color: Color(0xFFF5E8CC), fontSize: 16),
                  textAlignVertical: TextAlignVertical.top,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Por favor, insira as instruções de preparo';
                    }
                    if (value.trim().length < 20) {
                      return 'As instruções estão muito curtas';
                    }
                    return null;
                  },
                ),
              ),

              SizedBox(height: 32),

              // Contador de ingredientes
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFF252A40),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Color(0xFF7E4D4C)),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: Color(0xFFF2A840),
                      size: 20,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${_getValidIngredients().length} ingrediente(s) adicionado(s)',
                        style: TextStyle(
                          color: Color(0xFFF5E8CC),
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getValidIngredients().isNotEmpty
                            ? Color(0xFFF2A840).withOpacity(0.2)
                            : Color(0xFFC83C40).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _getValidIngredients().isNotEmpty ? '✓' : '!',
                        style: TextStyle(
                          color: _getValidIngredients().isNotEmpty
                              ? Color(0xFFF2A840)
                              : Color(0xFFC83C40),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24),

              // Botão de submeter
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isSubmitting ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18),
                  ),
                  icon: _isSubmitting
                      ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Color(0xFF3A2541),
                      strokeWidth: 2,
                    ),
                  )
                      : Icon(Icons.auto_fix_high, size: 24),
                  label: _isSubmitting
                      ? Text(
                    'CONJURANDO...',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                      : Text(
                    'CONJURAR POÇÃO',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),

              // Botão de limpar formulário
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _isSubmitting ? null : _resetForm,
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(color: Color(0xFF7E4D4C)),
                  ),
                  child: Text(
                    'LIMPAR TUDO',
                    style: TextStyle(
                      color: Color(0xFF7E4D4C),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 32),

              // Dicas
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFF252A40),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.lightbulb_outline,
                          color: Color(0xFFF2A840),
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Dicas para uma boa poção:',
                          style: TextStyle(
                            color: Color(0xFFF2A840),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      '• Use medidas precisas (ml, unidades)\n• Liste ingredientes na ordem de uso\n• Descreva claramente cada passo\n• Adicione dicas especiais se necessário',
                      style: TextStyle(
                        color: Color(0xFF7E4D4C),
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget auxiliar para criar seções do formulário
  Widget _buildFormSection({
    required String title,
    required Widget child,
    bool isRequired = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: TextStyle(
                color: Color(0xFFF2A840),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            if (isRequired)
              Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  '*',
                  style: TextStyle(
                    color: Color(0xFFC83C40),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 8),
        child,
      ],
    );
  }
}