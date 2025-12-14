import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh SizedBox',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text('Contoh SizedBox'),
        ),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Kotak Amber ukuran normal
              kotakUji(Colors.amber),

              // Spacer kosong 25px
              const SizedBox(width: 25, height: 25),


              SizedBox(
                width: 100,
                height: 100,
                child: kotakUji(Colors.green),
              ),

              const SizedBox(width: 25, height: 25),

              // Kotak Biru ukuran normal
              kotakUji(Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}

// Method untuk membuat kotak berwarna
Container kotakUji(Color warna) {
  return Container(
    height: 75,
    width: 75,
    color: warna,
  );
}
