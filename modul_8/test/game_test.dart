import 'package:flutter_test/flutter_test.dart';
import 'package:modul_8/game.dart';

void main() {
  Map<String, dynamic> fixture() => {
        'id': 475,
        'title': 'Genshin Impact',
        'thumbnail': 'https://example.invalid/thumbnail.jpg',
        'short_description': 'Ringkasan untuk pengujian.',
        'description': 'Deskripsi lengkap untuk pengujian.',
        'genre': 'Action RPG',
        'platform': 'Windows',
        'publisher': 'miHoYo',
        'release_date': '2020-09-28',
        'screenshots': [
          {'image': 'https://example.invalid/cover.jpg'},
        ],
      };

  test(
    'Cover menggunakan screenshot, sedangkan Home menggunakan thumbnail',
    () {
      final game = Game.fromJson(fixture());
      expect(game.id, 475);
      expect(game.title, 'Genshin Impact');
      expect(game.cover, 'https://example.invalid/cover.jpg');
      expect(game.thumbnail, 'https://example.invalid/thumbnail.jpg');
      expect(game.publisher, 'miHoYo');
    },
  );

  test(
    'Daftar screenshot kosong tetap menghasilkan cover yang dapat dipakai',
    () {
      final json = fixture()..['screenshots'] = [];
      final game = Game.fromJson(json);
      expect(game.cover, game.thumbnail);
    },
  );

  test('Deskripsi kosong menggunakan ringkasan yang tersedia', () {
    final json = fixture()..['description'] = null;
    final game = Game.fromJson(json);
    expect(game.description, 'Ringkasan untuk pengujian.');
  });

  test('Respons tanpa identitas game ditolak', () {
    expect(() => Game.fromJson({'status': 0}), throwsFormatException);
    expect(() => Game.fromJson({'id': 475}), throwsFormatException);
  });
}
