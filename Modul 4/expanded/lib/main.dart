import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expanded', // Langkah 2b
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Expanded'), // Langkah 2c
        ),
        // Langkah 2h: Percobaan FlexFit.loose pada Flexible dan flex: 2 pada Expanded
        body: Column(
          children: [
            _kotakUji(Colors.amber, 150, 'Normal'),
            Flexible(
              fit: FlexFit.loose,
              flex: 1,
              child: _kotakUji(Colors.green, 100, 'Flexible'),
            ),
            Expanded(
              flex: 2,
              child: _kotakUji(Colors.blue, 250, 'Expanded'),
            ),
          ],
        ),
      ),
    );
  }

  // Langkah 2d: Helper Method _kotakUji
  Widget _kotakUji(Color warna, double tinggi, String teks) {
    return Container(
      width: double.infinity,
      height: tinggi,
      color: warna,
      alignment: const Alignment(0.0, 0.0),
      child: Text(
        teks,
        style: const TextStyle(fontSize: 30, color: Colors.white),
      ),
    );
  }
}