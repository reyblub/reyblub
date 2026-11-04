/// Model respons detail dari API FreeToGame.
class Game {
  const Game({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.shortDescription,
    required this.description,
    required this.genre,
    required this.platform,
    required this.publisher,
    required this.releaseDate,
    required this.cover,
  });

  final int id;
  final String title;
  final String thumbnail;
  final String shortDescription;
  final String description;
  final String genre;
  final String platform;
  final String publisher;
  final String releaseDate;
  final String cover;

  factory Game.fromJson(Map<String, dynamic> json) {
    final idValue = json['id'];
    final id = idValue is int ? idValue : int.tryParse('$idValue');
    final title = _text(json['title']);
    if (id == null || id <= 0 || title.isEmpty) {
      throw const FormatException('Respons tidak memuat identitas game.');
    }

    final thumbnail = _text(json['thumbnail']);
    final shortDescription = _text(json['short_description']);
    final fullDescription = _text(json['description']);
    var cover = thumbnail;
    final screenshots = json['screenshots'];
    // API dapat mengembalikan daftar screenshots kosong.
    if (screenshots is List && screenshots.isNotEmpty) {
      final first = screenshots.first;
      if (first is Map) {
        final image = _text(first['image']);
        if (image.isNotEmpty) cover = image;
      }
    }

    return Game(
      id: id,
      title: title,
      thumbnail: thumbnail,
      shortDescription: shortDescription,
      description: fullDescription.isNotEmpty
          ? fullDescription
          : shortDescription.isNotEmpty
              ? shortDescription
              : 'Deskripsi game belum tersedia.',
      genre: _text(json['genre'], fallback: '-'),
      platform: _text(json['platform'], fallback: '-'),
      publisher: _text(json['publisher'], fallback: '-'),
      releaseDate: _text(json['release_date'], fallback: '-'),
      cover: cover,
    );
  }

  static String _text(dynamic value, {String fallback = ''}) {
    return value is String && value.trim().isNotEmpty ? value : fallback;
  }
}
