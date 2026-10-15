import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alignment',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Alignment'),
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // 1. Nama Kota
              Text(
                'Malang',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.normal),
              ),

              // 2. Suhu Utama
              Text(
                '25°',
                style: TextStyle(fontSize: 90, fontWeight: FontWeight.w300),
              ),

              // 3. Baris Perkiraan Cuaca 3 Hari
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Hari Minggu - Sunny
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Minggu', style: TextStyle(fontSize: 16)),
                      SizedBox(height: 8),
                      Icon(Icons.sunny, size: 36),
                      SizedBox(height: 8),
                      Text('20°C', style: TextStyle(fontSize: 16)),
                    ],
                  ),

                  // Hari Senin - Cloudy Snowing
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Senin', style: TextStyle(fontSize: 16)),
                      SizedBox(height: 8),
                      Icon(Icons.cloudy_snowing, size: 36),
                      SizedBox(height: 8),
                      Text('23°C', style: TextStyle(fontSize: 16)),
                    ],
                  ),

                  // Hari Selasa - Cloud
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Selasa', style: TextStyle(fontSize: 16)),
                      SizedBox(height: 8),
                      Icon(Icons.cloud, size: 36),
                      SizedBox(height: 8),
                      Text('22°C', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}