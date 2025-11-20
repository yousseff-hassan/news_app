import 'dart:async';
import 'package:flutter/material.dart';
import 'package:news_app/core/routes_manager/routes_manager.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    // ⏱️ بعد ثانيتين يروح على الصفحة الرئيسية
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, RoutesManager.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Image.asset('assets/images/news_logo.png'),
              const Spacer(),
              Image.asset('assets/images/Branding (2).png'),
            ],
          ),
        ),
      ),
    );
  }
}
