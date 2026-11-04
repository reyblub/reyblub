import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import 'game.dart';
import 'game_image.dart';
import 'screen_arguments.dart';
import 'tujuan.dart';

class Home extends StatefulWidget {
  const Home({
    super.key,
    this.client,
    this.requestTimeout = const Duration(seconds: 20),
  });

  final http.Client? client;
  final Duration requestTimeout;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late final http.Client _client;
  Game? _game;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _client = widget.client ?? http.Client();
    getGame('475');
  }

  /// ID 475 dipakai pada modul dan laporan: Genshin Impact.
  Future<void> getGame(String gameid) async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final response = await _client.get(
        Uri.https('www.freetogame.com', '/api/game', {'id': gameid}),
        headers: {'Accept': 'application/json'},
      ).timeout(widget.requestTimeout);

      if (response.statusCode != 200) {
        _showError(
          response.statusCode == 404
              ? 'Game tidak ditemukan. Coba lagi nanti.'
              : 'Server belum dapat memuat game (HTTP ${response.statusCode}).',
        );
        return;
      }

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Respons bukan objek JSON.');
      }
      final game = Game.fromJson(decoded);
      if (!mounted) return;
      setState(() {
        _game = game;
        _loading = false;
      });
    } on TimeoutException {
      _showError('Waktu tunggu habis. Periksa koneksi lalu coba lagi.');
    } on http.ClientException {
      _showError(
        'Tidak dapat terhubung ke FreeToGame. Periksa koneksi internet.',
      );
    } on FormatException {
      _showError(
        'Data game yang diterima belum dapat dibaca. Coba lagi nanti.',
      );
    } catch (_) {
      _showError('Game belum dapat dimuat. Periksa koneksi lalu coba lagi.');
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    setState(() {
      _error = message;
      _loading = false;
    });
  }

  @override
  void dispose() {
    if (widget.client == null) _client.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF0081C9),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: _content(),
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

  Widget _content() {
    if (_loading) {
      return const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            color: Colors.white,
            semanticsLabel: 'Memuat data game',
          ),
          SizedBox(height: 16),
          Text('Memuat data game...', style: TextStyle(color: Colors.white)),
        ],
      );
    }

    if (_error != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.wifi_off, size: 48, color: Colors.white),
          const SizedBox(height: 16),
          Text(
            _error!,
            key: const ValueKey('load-error'),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            key: const ValueKey('retry-game'),
            onPressed: () => getGame('475'),
            icon: const Icon(Icons.refresh),
            label: const Text('Coba lagi'),
          ),
        ],
      );
    }

    final game = _game!;
    return Semantics(
      button: true,
      label: 'Buka detail ${game.title}',
      child: GestureDetector(
        key: const ValueKey('game-card'),
        onTap: () {
          Navigator.pushNamed(
            context,
            Tujuan.routeName,
            arguments: ScreenArguments(
              game.cover,
              game.title,
              game.description,
              game.shortDescription,
            ),
          );
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GameImage(url: game.thumbnail, label: 'Thumbnail ${game.title}'),
              const SizedBox(height: 15),
              Text(
                game.title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 16,
                runSpacing: 8,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Genre: ${game.genre}'),
                      Text('Platform: ${game.platform}'),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Publisher: ${game.publisher}'),
                      Text('Release: ${game.releaseDate}'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
