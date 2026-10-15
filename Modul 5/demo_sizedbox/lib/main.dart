import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // @override
  // Widget build(BuildContext context) {
  //   return MaterialApp(
  //     title: 'Contoh SizedBox',
  //     debugShowCheckedModeBanner: false,
  //     home: Scaffold(
  //       appBar: AppBar(
  //         backgroundColor: Colors.amber,
  //         title: const Text('Contoh SizedBox'),
  //       ),
  //       body: Center(
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           crossAxisAlignment: CrossAxisAlignment.center,
  //           children: [
  //             // Kotak amber ukuran normal
  //             kotakUji(Colors.amber),
  //
  //             // Jarak 25 piksel
  //             const SizedBox(
  //               width: 25,
  //               height: 25,
  //             ),
  //
  //             // Langkah k & l: Kotak hijau dibungkus SizedBox (100x100)
  //             SizedBox(
  //               width: 100,
  //               height: 100,
  //               child: kotakUji(Colors.green),
  //             ),
  //
  //             // Jarak 25 piksel
  //             const SizedBox(
  //               width: 25,
  //               height: 25,
  //             ),
  //
  //             // Kotak biru ukuran normal
  //             kotakUji(Colors.blue),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh Spacer',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text('Contoh Spacer'),
        ),
        // Langkah 2f: Menggunakan Spacer flex: 1 dan flex: 2
        body: Center(
          child: Row(
            children: [
              kotakUji(Colors.amber),
              const Spacer(flex: 1),
              SizedBox(
                width: 100,
                height: 100,
                child: kotakUji(Colors.green),
              ),
              const Spacer(flex: 2),
              kotakUji(Colors.blue),
            ],
          ),
        ),
      ),
    );
  }


  // Langkah f: Method kotakUji
  Container kotakUji(Color warna) {
    return Container(
      height: 75,
      width: 75,
      color: warna,
    );
  }
}