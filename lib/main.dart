import 'package:educare/screens/introduction.dart';
import 'package:educare/screens/home_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    _initialization();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EduMetrix',
      home: const Introduction(),
    );
  }

  void _initialization() async {
    await Future.delayed(const Duration(seconds: 2));

    FlutterNativeSplash.remove();
  }
}
