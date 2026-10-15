import 'package:flutter/material.dart';
import 'home.dart';
import 'tujuan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/', // Halaman pertama yang dibuka saat aplikasi berjalan
      routes: {
        '/': (context) => const HomePage(), // Rute awal mengarah ke HomePage
        '/tujuan': (context) => const TujuanPage(), // Rute '/tujuan' mengarah ke TujuanPage
      },
    );
  }
}