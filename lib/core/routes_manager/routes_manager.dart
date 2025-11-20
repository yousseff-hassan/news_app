import 'package:flutter/material.dart';
// import 'package:news_app/features/splash/splash.dart';
import 'package:news_app/home/home.dart';

abstract class RoutesManager {
  // static const String splash = '/splash';
  static const String home = '/home';

  static Map<String, WidgetBuilder> routes = {
    // splash: (context) => const Splash(),
    home: (context) => const Home(),
  };
}
