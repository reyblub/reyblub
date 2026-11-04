import 'package:flutter/material.dart';

import 'home.dart';

void main() {
  runApp(const MaterialRouteApp());
}

/// Percobaan pembanding: tidak menggunakan tabel named routes.
/// Jalankan dengan flutter run -t lib/main_material.dart.
class MaterialRouteApp extends StatelessWidget {
  const MaterialRouteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 7 - MaterialPageRoute',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false),
      home: const Home(useNamedRoute: false),
    );
  }
}
