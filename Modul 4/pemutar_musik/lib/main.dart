import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pemutar Musik',
      debugShowCheckedModeBanner: false,
      // Spesifikasi a: Menggunakan tema gelap
      theme: ThemeData.dark(),
      home: Scaffold(
        body: const Center(
          child: Text(
            'Pemutar Musik',
            style: TextStyle(fontSize: 24),
          ),
        ),
        // Spesifikasi b: Menempatkan Control Bar di bagian bawah
        bottomNavigationBar: Container(
          // Spesifikasi c: Padding & warna latar belakang gelap
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          color: Colors.black54,
          child: Row(
            children: [
              // Spesifikasi d & e: Tombol Shuffle memakai Expanded
              Expanded(
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.shuffle, color: Colors.white),
                ),
              ),
              // Spesifikasi d & e: Tombol Previous memakai Expanded
              Expanded(
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.skip_previous, color: Colors.white),
                ),
              ),
              // Spesifikasi d & f: Tombol Play memakai Flexible (flex: 2, tight)
              Flexible(
                flex: 2,
                fit: FlexFit.tight,
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.play_circle_fill,
                    color: Colors.white,
                    size: 48, // Ukuran dibuat lebih besar agar menonjol
                  ),
                ),
              ),
              // Spesifikasi d & e: Tombol Next memakai Expanded
              Expanded(
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.skip_next, color: Colors.white),
                ),
              ),
              // Spesifikasi d & e: Tombol Repeat memakai Expanded
              Expanded(
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.repeat, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}