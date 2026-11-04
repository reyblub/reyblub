import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Tujuan extends StatelessWidget {
  const Tujuan({super.key});

  static const routeName = '/tujuan';

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.redAccent,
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
                              'Ini Halaman Tujuan',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 24),
                            const Text(
                              'Untuk berpindah ke halaman baru, gunakan metode '
                              'Navigator.push(). Metode push() akan menambahkan '
                              'Route ke dalam tumpukan Route yang dikelola oleh '
                              'Navigator. Route ini dapat dibuat secara kustom '
                              'atau menggunakan MaterialPageRoute, yang memiliki '
                              'animasi transisi sesuai dengan platform yang '
                              'digunakan.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 24),
                            const Icon(
                              Icons.park,
                              size: 88,
                              color: Colors.white,
                              semanticLabel: 'Pohon',
                            ),
                            const SizedBox(height: 24),
                            const Text(
                              'Untuk menutup halaman kedua dan kembali ke '
                              'halaman pertama, gunakan metode Navigator.pop(). '
                              'Metode pop() akan menghapus Route saat ini dari '
                              'tumpukan Route yang dikelola oleh Navigator.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              key: const ValueKey('back-home'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.lightBlue,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(0, 48),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                                shape: const StadiumBorder(),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: const Text('< Kembali ke home'),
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
