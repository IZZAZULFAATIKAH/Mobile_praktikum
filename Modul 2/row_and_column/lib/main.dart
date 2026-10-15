import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Praktikum Modul 2',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Grid 2x2 Custom Widget'),
        ),
        body: Center(
          // Column utama untuk menyusun baris atas dan baris bawah secara vertikal
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Baris Pertama (Row 1)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakKustom(warna: Colors.blue, label: 'Suka'),
                  SizedBox(width: 20), // Jarak horizontal
                  KotakKustom(warna: Colors.green, label: 'Favorit'),
                ],
              ),
              SizedBox(height: 20), // Jarak vertikal antar baris

              // Baris Kedua (Row 2)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakKustom(warna: Colors.orange, label: 'Love'),
                  SizedBox(width: 20), // Jarak horizontal
                  KotakKustom(warna: Colors.purple, label: 'Suka Banget'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget Kustom dengan Parameter Warna dan Text
class KotakKustom extends StatelessWidget {
  final Color warna;
  final String label;

  KotakKustom({required this.warna, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        color: warna,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      // Column di dalam kotak untuk menyusun Icon dan Text secara vertikal
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite, // Icon Favorite (Hati)
            color: Colors.red, // Warna Merah
            size: 40,
          ),
          SizedBox(height: 8), // Jarak antara Icon dan Text
          Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}