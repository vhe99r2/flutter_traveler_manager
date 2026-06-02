import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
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
  Future<void> initState() async {
    super.initState();
    final fcmToken = await FirebaseMessaging.instance.getToken();
    log("FCMToken $fcmToken");
    if (Platform.isIOS) {
      Future.delayed(Duration(seconds: 3), () {
        context.replaceNamed(ExploreScreen.name);
      });
    } else {
      Future.delayed(Duration(seconds: 1), () {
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
            isLightMode
                ? "assets/app_icons/splash_logo_traveler_light.png"
                : "assets/app_icons/splash_logo_traveler_dark.png",
          ),
        ),
      ),
    );
  }
}
