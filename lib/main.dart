import 'package:android_pm/home_page.dart';
import 'package:flutter/material.dart';
import 'autofill_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      routes: {
        '/': (_) => const HomePage(),
        '/autofill': (_) => const AutofillPage(), // 👈 TU
      },
    );
  }
}