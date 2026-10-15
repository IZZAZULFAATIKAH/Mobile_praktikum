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
      // Spesifikasi a: Menggunakan ThemeData.dark()
      theme: ThemeData.dark(),
      home: Scaffold(
        // Spesifikasi b: AppBar dengan judul di tengah
        appBar: AppBar(
          title: const Text('Sedang memutar'),
          centerTitle: true,
        ),
        // Spesifikasi c: Kartu diletakkan di tengah layar
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Card(
              // Spesifikasi d: elevation 4 & sudut membulat 12
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                // Spesifikasi d: Padding di dalam Card
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 20),

                    // Cover album (Ikon musik besar)
                    const Icon(
                      Icons.album,
                      size: 100,
                      color: Colors.blueGrey,
                    ),

                    const SizedBox(height: 20),

                    // Baris Informasi Judul, Artis, dan Tombol Like
                    Row(
                      children: [
                        // Judul lagu dan Nama artis
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Di sini ada judul lagu',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Di sini ada nama artis',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),

                        // Spacer untuk memberi jarak proporsional dan mendorong tombol ke kanan
                        const Spacer(),

                        // Tombol Like
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.favorite_border,
                            color: Colors.pink,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}