import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'home.dart';
import 'tujuan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    this.client,
    this.requestTimeout = const Duration(seconds: 20),
  });

  /// Dapat diinjeksi saat pengujian; aplikasi normal membuat client sendiri.
  final http.Client? client;
  final Duration requestTimeout;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 8 - Detail Game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0081C9)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => Home(client: client, requestTimeout: requestTimeout),
        Tujuan.routeName: (context) => const Tujuan(),
      },
    );
  }
}
