import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'tujuan.dart';

class Home extends StatelessWidget {
  const Home({super.key, this.useNamedRoute = true});

  static const routeName = '/';

  /// Bernilai false hanya pada entry point pembanding MaterialPageRoute.
  final bool useNamedRoute;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.blue,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Ini Halaman Home',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 24),
                            const Text(
                              'Banyak aplikasi memiliki beberapa layar untuk '
                              'menampilkan informasi yang berbeda. Contohnya, '
                              'ada layar produk, dan ketika pengguna mengeklik '
                              'produk, akan muncul layar dengan detail produk '
                              'tersebut.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 24),
                            const Icon(
                              Icons.home,
                              size: 88,
                              color: Colors.white,
                              semanticLabel: 'Rumah',
                            ),
                            const SizedBox(height: 24),
                            const Text(
                              'Pertama, kita perlu membuat dua halaman atau '
                              "'routes' yang ingin kita tampilkan. Selanjutnya, "
                              'kita gunakan perintah Navigator.push() untuk '
                              'berpindah dari halaman pertama ke halaman kedua. '
                              'Ini seperti kita membuka halaman baru. Terakhir, '
                              'kita bisa kembali dari halaman kedua ke halaman '
                              'pertama menggunakan Navigator.pop(), seperti '
                              'menutup halaman kedua dan kembali ke halaman '
                              'pertama.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              key: const ValueKey('open-tujuan'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(0, 48),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                                shape: const StadiumBorder(),
                              ),
                              onPressed: () {
                                if (useNamedRoute) {
                                  Navigator.pushNamed(
                                    context,
                                    Tujuan.routeName,
                                  );
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute<void>(
                                      builder: (context) => const Tujuan(),
                                    ),
                                  );
                                }
                              },
                              child: const Text('Ke halaman tujuan >'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
