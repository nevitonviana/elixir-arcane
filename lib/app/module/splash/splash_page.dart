import 'package:flutter/material.dart';

import '../../core/ui/themes/colors.dart';
import '../../core/ui/themes/images.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1)).then((value) {
      Navigator.of(context).pushNamed('/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryLightColor,
      body: Center(
        child: Hero(tag: 'logo', child: Image.asset(Images.logo)),
      ),
    );
  }
}
