# Modul 8 - Navigasi dengan Argumen Data Game

Proyek praktikum M. Rayhan Nursyamsi yang dibuat ulang berdasarkan Modul VIII
dan laporan praktikum yang diberikan.

## Tampilan dan fungsi

- Home biru menampilkan kartu putih dengan thumbnail, judul, genre, platform,
  publisher, dan tanggal rilis.
- `initState()` menjalankan `getGame('475')`, sesuai ID game pada modul.
- Data diambil dari `https://www.freetogame.com/api/game?id=475` menggunakan
  paket `http`.
- Menekan kartu membuka route `/extractArguments` melalui
  `Navigator.pushNamed()` dan objek `ScreenArguments`.
- Detail membaca argumen dari `ModalRoute`, lalu menampilkan cover, judul,
  deskripsi panjang, dan tombol Kembali ke game di halaman yang dapat digulir.
- Tersedia indikator pemuatan, pesan kesalahan, timeout, tombol coba lagi,
  penanganan screenshot kosong, dan tampilan pengganti gambar yang gagal dimuat.

## Menjalankan

Nyalakan emulator Android atau hubungkan smartphone dengan USB debugging,
lalu jalankan dari folder ini:

```bash
flutter pub get
flutter run
```

Izin INTERNET sudah ada di `android/app/src/main/AndroidManifest.xml`.
Koneksi internet diperlukan untuk JSON dan gambar. Respons mengikuti data API
yang tersedia saat aplikasi dijalankan.

Fokus proyek adalah Android. Jika dijalankan di browser setelah menambahkan
platform web, server FreeToGame dapat membatasi permintaan melalui CORS.

## Peran file

| File | Peran |
| --- | --- |
| `lib/main.dart` | MaterialApp, initialRoute, dan daftar routes. |
| `lib/home.dart` | Request HTTP, pengelolaan loading/error, kartu, dan pengiriman argumen. |
| `lib/tujuan.dart` | Membaca argumen dan menampilkan detail yang dapat digulir. |
| `lib/screen_arguments.dart` | Empat properti: cover, title, description, dan shortDesc. |
| `lib/game.dart` | Membaca respons JSON dan menangani data opsional. |
| `lib/game_image.dart` | Menampilkan gambar dan penggantinya jika gambar gagal. |

## Memeriksa kode

```bash
flutter analyze
flutter test
```

Tes menggunakan `MockClient` dari paket `http` agar deterministik dan tidak
membutuhkan koneksi langsung ke FreeToGame. Data contoh pengujian hanya berada
di folder `test`.

## Sumber data dan acuan

Data dan gambar game berasal dari [FreeToGame.com](https://www.freetogame.com).

- [Dokumentasi API FreeToGame](https://www.freetogame.com/api-doc)
- [Materi Modul 08](https://drive.google.com/file/d/1KOT5KivuMtOOfedjoNAai9A-tBpHpYDr/view?usp=sharing)
- [Laporan praktikum Modul VII-VIII](https://drive.google.com/file/d/1_CNVRQEgo9vDfZaU3vrtgr4Wd91C3U5Z/view?usp=sharing)
- [Flutter: Mengirim argumen](https://docs.flutter.dev/cookbook/navigation/navigate-with-arguments)
