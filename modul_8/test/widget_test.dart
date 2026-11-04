import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:modul_8/main.dart';
import 'package:modul_8/tujuan.dart';

Map<String, dynamic> gameFixture({String? description}) => {
      'id': 475,
      'title': 'Genshin Impact',
      'thumbnail': '',
      'short_description': 'Ringkasan data uji, bukan respons API langsung.',
      'description': description ?? 'Deskripsi lengkap game untuk pengujian.',
      'genre': 'Action RPG',
      'platform': 'Windows',
      'publisher': 'miHoYo',
      'release_date': '2020-09-28',
      'screenshots': [],
    };

http.Response success({String? description}) => http.Response(
      jsonEncode(gameFixture(description: description)),
      200,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );

void main() {
  testWidgets('Meminta ID 475 lalu mengirim data Home ke detail dan kembali', (
    tester,
  ) async {
    var requests = 0;
    final client = MockClient((request) async {
      requests++;
      expect(request.url.host, 'www.freetogame.com');
      expect(request.url.path, '/api/game');
      expect(request.url.queryParameters['id'], '475');
      return success();
    });
    addTearDown(client.close);

    await tester.pumpWidget(MyApp(client: client));
    await tester.pumpAndSettle();
    expect(find.text('Genshin Impact'), findsOneWidget);
    expect(find.text('Genre: Action RPG'), findsOneWidget);
    expect(find.text('Publisher: miHoYo'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('game-card')));
    await tester.pumpAndSettle();
    expect(find.byType(Tujuan), findsOneWidget);
    expect(
      find.text('Deskripsi lengkap game untuk pengujian.'),
      findsOneWidget,
    );

    final back = find.byKey(const ValueKey('back-to-game'));
    await tester.ensureVisible(back);
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('game-card')), findsOneWidget);
    expect(requests, 1, reason: 'Kembali ke Home tidak mengulang request.');
    expect(tester.takeException(), isNull);
  });

  testWidgets('Kegagalan server menampilkan tombol coba lagi yang berfungsi', (
    tester,
  ) async {
    var requests = 0;
    final client = MockClient((request) async {
      requests++;
      return requests == 1 ? http.Response('Unavailable', 503) : success();
    });
    addTearDown(client.close);

    await tester.pumpWidget(MyApp(client: client));
    await tester.pumpAndSettle();
    expect(find.textContaining('HTTP 503'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.tap(find.byKey(const ValueKey('retry-game')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('game-card')), findsOneWidget);
    expect(requests, 2);
  });

  testWidgets('Respons yang bukan JSON menghasilkan pesan kesalahan', (
    tester,
  ) async {
    final client = MockClient((request) async => http.Response('<html/>', 200));
    addTearDown(client.close);
    await tester.pumpWidget(MyApp(client: client));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('load-error')), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('Koneksi gagal berhenti pada pesan kesalahan', (tester) async {
    final client = MockClient((request) async {
      throw http.ClientException('Koneksi uji terputus');
    });
    addTearDown(client.close);
    await tester.pumpWidget(MyApp(client: client));
    await tester.pumpAndSettle();
    expect(find.textContaining('Tidak dapat terhubung'), findsOneWidget);
    expect(find.byKey(const ValueKey('retry-game')), findsOneWidget);
  });

  testWidgets('Timeout tidak membiarkan indikator terus berputar', (
    tester,
  ) async {
    final response = Completer<http.Response>();
    final client = MockClient((request) => response.future);
    addTearDown(client.close);
    await tester.pumpWidget(
      MyApp(client: client, requestTimeout: const Duration(seconds: 1)),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.textContaining('Waktu tunggu habis'), findsOneWidget);
    response.complete(success());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('retry-game')), findsOneWidget);
  });

  testWidgets('Respons setelah Home ditutup tidak memanggil setState', (
    tester,
  ) async {
    final response = Completer<http.Response>();
    final client = MockClient((request) => response.future);
    addTearDown(client.close);
    await tester.pumpWidget(MyApp(client: client));
    await tester.pumpWidget(const SizedBox.shrink());
    response.complete(success());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Detail panjang dapat digulir sampai tombol kembali', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final description = List.filled(
      24,
      'Paragraf contoh untuk menguji deskripsi panjang dan navigasi kembali.',
    ).join('\n\n');
    final client = MockClient(
      (request) async => success(description: description),
    );
    addTearDown(client.close);
    await tester.pumpWidget(MyApp(client: client));
    await tester.pumpAndSettle();
    final card = find.byKey(const ValueKey('game-card'));
    await tester.ensureVisible(card);
    await tester.tap(card);
    await tester.pumpAndSettle();
    final back = find.byKey(const ValueKey('back-to-game'));
    await tester.ensureVisible(back);
    await tester.pumpAndSettle();
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('game-card')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Detail tanpa argumen ditangani tanpa crash', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Tujuan()));
    await tester.pumpAndSettle();
    expect(find.text('Data game belum tersedia.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
