import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Modul 3',
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Malang',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 60),
                const Text(
                  '25°',
                  style: TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const SizedBox(height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: const [
                        Text('Minggu', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 8),
                        Icon(Icons.sunny, size: 28),
                        SizedBox(height: 8),
                        Text('20°C', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    Column(
                      children: const [
                        Text('Senin', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 8),
                        Icon(Icons.cloudy_snowing, size: 28),
                        SizedBox(height: 8),
                        Text('23°C', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    Column(
                      children: const [
                        Text('Selasa', style: TextStyle(fontSize: 14)),
                        SizedBox(height: 8),
                        Icon(Icons.cloud, size: 28),
                        SizedBox(height: 8),
                        Text('22°C', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
