import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../explore/presentation/pages/explore_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    if (Platform.isIOS) {
      Future.delayed(const Duration(seconds: 3), () {
        context.replaceNamed(ExploreScreen.name);
      });
    } else {
      Future.delayed(const Duration(seconds: 2), () {
        context.replaceNamed(ExploreScreen.name);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;
    return Container(
      color: Theme.of(context).appBarTheme.backgroundColor,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Image.asset(
            height: 70,
            isLightMode
                ? "assets/app_icons/splash_logo_curator_light.png"
                : "assets/app_icons/splash_logo_curator_dark.png",
          ),
        ),
      ),
    );
  }
}
