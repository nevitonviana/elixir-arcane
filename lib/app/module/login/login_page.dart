import 'package:flutter/material.dart';

import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/images.dart';
import 'widget/form_login.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    var sizePage = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SingleChildScrollView(
        child: Center(
          child: Card(
            elevation: 9,
            margin: EdgeInsets.symmetric(
              horizontal: sizePage.width * 0.10,
              vertical: sizePage.height * 0.15,
            ),
            color: AppColors.primaryLightColor,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 50, bottom: 30),
                  child: Hero(tag: 'logo', child: Image.asset(Images.logo)),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: FormLogin(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
