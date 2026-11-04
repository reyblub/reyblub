import 'package:flutter/material.dart';

import 'home.dart';
import 'tujuan.dart';

void main() {
  runApp(const MyApp());
}

/// Tugas utama Modul VII: kedua halaman didaftarkan dengan Named Route.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 7 - Navigasi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false),
      initialRoute: Home.routeName,
      routes: {
        Home.routeName: (context) => const Home(),
        Tujuan.routeName: (context) => const Tujuan(),
      },
    );
  }
}
