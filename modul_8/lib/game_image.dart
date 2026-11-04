import 'package:flutter/material.dart';

/// Memberi ruang gambar yang stabil sekaligus menangani gambar gagal dimuat.
class GameImage extends StatelessWidget {
  const GameImage({super.key, required this.url, required this.label});

  final String url;
  final String label;

  Widget _unavailable() {
    return const ColoredBox(
      color: Color(0xFFE4EDF3),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.broken_image_outlined, size: 40),
            SizedBox(height: 8),
            Text('Gambar tidak tersedia', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(url);
    final validUrl = uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty;

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: validUrl
          ? Image.network(
              url,
              semanticLabel: label,
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) => _unavailable(),
            )
          : _unavailable(),
    );
  }
}
