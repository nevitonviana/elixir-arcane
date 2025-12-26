import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:validatorless/validatorless.dart';

import '../../../core/ui/widgets/button_custom.dart';
import '../login_controller.dart';
import 'text_form_field_custom.dart';

class FormLogin extends StatelessWidget {
  const FormLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final loginController = Modular.get<LoginController>();

    return Form(
      key: formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormFieldCustom(
            label: 'E-mail',
            keyboardType: TextInputType.emailAddress,
            controller: emailController,
            icon: Icons.email_outlined,
            validator: Validatorless.multiple([
              Validatorless.required('E-mail obrigatório'),
              Validatorless.email('E-mail inválido'),
            ]),
          ),
          const SizedBox(height: 15),
          TextFormFieldCustom(
            label: 'Senha',
            obscureText: true,
            controller: passwordController,
            keyboardType: TextInputType.number,
            icon: Icons.lock_outline,
            validator: Validatorless.multiple([
              Validatorless.required('Senha obrigatória'),
              Validatorless.min(6, 'Senha deve ter no mínimo 6 caracteres'),
            ]),
          ),
          const SizedBox(height: 35),
          ButtonCustom(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                loginController.login(
                  email: emailController.text,
                  password: passwordController.text,
                );
              }
            },
            label: 'Entrar',
            width: 110,
          ),
        ],
      ),
    );
  }
}
