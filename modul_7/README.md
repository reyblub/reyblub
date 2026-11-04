# Modul 7 - Navigasi Antarhalaman

Proyek praktikum M. Rayhan Nursyamsi yang dibuat ulang berdasarkan Modul VII
dan laporan praktikum yang diberikan.

## Tampilan dan fungsi

- Home berlatar biru: judul, penjelasan, ikon rumah putih, dan tombol oranye.
- Tujuan berlatar merah: penjelasan, ikon pohon putih, dan tombol kembali biru.
- Tugas utama memakai `Navigator.pushNamed()` dan `Navigator.pop()`.
- Konten dapat digulir pada layar kecil.

## Menjalankan tugas Named Route

Hubungkan perangkat Android atau nyalakan emulator, lalu jalankan dari folder ini:

```bash
flutter pub get
flutter run
```

## Menjalankan percobaan MaterialPageRoute

```bash
flutter run -t lib/main_material.dart
```

Entry point ini menggunakan `Navigator.push(MaterialPageRoute(...))` untuk
membuka Tujuan. Kedua percobaan memakai `Navigator.pop()` untuk kembali.

## Peran file

| File | Peran |
| --- | --- |
| `lib/main.dart` | Entry point tugas utama, initialRoute `/`, dan tabel routes. |
| `lib/home.dart` | Halaman Home dan tombol menuju Tujuan. |
| `lib/tujuan.dart` | Halaman Tujuan dengan route `/tujuan` dan tombol kembali. |
| `lib/main_material.dart` | Entry point pembanding MaterialPageRoute. |
| `test/widget_test.dart` | Tes navigasi pergi-pulang untuk kedua pendekatan dan layar kecil. |

## Memeriksa kode

```bash
flutter analyze
flutter test
```

## Acuan

- [Materi Modul 07](https://drive.google.com/file/d/1_4D5b1wvReO7B24VczbpZLJCm5yBCAgg/view?usp=sharing)
- [Laporan praktikum Modul VII-VIII](https://drive.google.com/file/d/1_CNVRQEgo9vDfZaU3vrtgr4Wd91C3U5Z/view?usp=sharing)
- [Dokumentasi Flutter](https://docs.flutter.dev/cookbook/navigation/named-routes)
