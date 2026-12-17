import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/statistik_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Al-Qur'an Digital",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const HomePage(),
      routes: {
        '/statistik': (context) => const StatistikPage(),
      },
    );
  }
}