# MyMovieList

Aplikasi katalog film pribadi berbasis Flutter untuk mencatat film yang sudah ditonton lengkap dengan statistik, filter genre reaktif, operasi CRUD via GetX, dan integrasi kamera untuk foto poster.

---

## Identitas Mahasiswa

| Item | Keterangan |
| :--- | :--- |
| **Nama** | [Isi Nama Lengkap] |
| **NIM** | `103082400017` |
| **Kelas** | [Isi Kelas] |
| **Mata Kuliah** | Pemrograman Perangkat Bergerak (UTS Take-Home 2026/2027) |
| **Repository** | `mymovielist-103082400017` |

---

## Fitur Utama

1. **Beranda & Statistik Reaktif**
   - Header bertema *Dark Snow* dengan kartu statistik tumpang tindih (`Stack`) yang menampilkan **Total Film**, **Rata-rata Rating**, dan **Genre Terbanyak** secara real-time via GetX (`Obx`).
   - Carousel horizontal **3 Film Terbaru** dan daftar **Pilihan Rating Tinggi** (`>= 8.5`).
2. **Daftar Film & Filter Genre**
   - Filter chip genre reaktif (`Semua`, `Action`, `Drama`, `Comedy`, `Horror`, `Sci-Fi`).
   - Interaksi item:
     - **Tap (`onTap`)**: Buka halaman Detail Film.
     - **Long Press (`onLongPress`)**: Buka halaman Edit Film (form ter-prefill).
     - **Double Tap (`onDoubleTap`)**: Dialog konfirmasi hapus film.
   - **FAB -> SnackBar (`TAMBAH`) -> Dialog Form**: Validasi judul minimal 2 karakter, dropdown genre, slider rating (`0.0–10.0`, step `0.5`), date picker tanggal tonton, dan catatan.
3. **Halaman Detail & Integrasi Kamera**
   - Menampilkan poster film, genre, rating, tanggal tonton, dan catatan.
   - FAB **Foto Poster** membuka `KameraFilmPage` dengan switch kamera depan/belakang (disertai notifikasi jika kamera sekunder tidak tersedia), tombol capture, thumbnail `60x60` di pojok kanan atas, dan `ModalBottomSheet` pratinjau foto untuk disimpan ke `posterPath`.
4. **Halaman Profil**
   - Form biodata 4 field (`Nama Lengkap`, `NIM`, `Kelas`, `Email`) dengan validasi dan kartu ringkasan profil tersimpan.
5. **Unit Testing**
   - 6 test case di `test/statistik_test.dart` untuk fungsi `hitungRataRating`, `genreTerbanyak`, dan `filterFavorit`.

---

## Screenshot Aplikasi

Simpan minimal 5 screenshot aplikasi yang berjalan di emulator ke folder `docs/screenshots/` dengan penamaan berikut:

- `docs/screenshots/01_beranda.png`
- `docs/screenshots/02_daftar_film.png`
- `docs/screenshots/03_tambah_film.png`
- `docs/screenshots/04_detail_film.png`
- `docs/screenshots/05_kamera_poster.png`
- `docs/screenshots/06_profil.png`

---

## Tech Stack

- **Framework**: Flutter 3.x (Dart 3.x)
- **State Management & Navigasi**: `get` (GetX)
- **Kamera**: `camera`
- **Tipografi**: `google_fonts` (`Plus Jakarta Sans`)
- **Format Tanggal**: `intl`

---

## Struktur Folder

```text
lib/
├── main.dart
├── models/
│   └── film.dart
├── controllers/
│   └── film_controller.dart
├── pages/
│   ├── home_page.dart
│   ├── beranda_page.dart
│   ├── film_list_page.dart
│   ├── profil_page.dart
│   ├── film_detail_page.dart
│   ├── film_edit_page.dart
│   └── kamera_page.dart
├── utils/
│   └── statistik.dart
└── widgets/
    ├── kartu_film.dart
    └── chip_filter.dart
test/
└── statistik_test.dart
```

---

## Cara Menjalankan

1. Pastikan Flutter SDK sudah terpasang (`flutter --version`).
2. Clone repository dan masuk ke direktori project:
   ```bash
   git clone https://github.com/<username-github>/mymovielist-103082400017.git
   cd mymovielist-103082400017
   ```
3. Unduh dependencies:
   ```bash
   flutter pub get
   ```
4. Jalankan unit test dan analisis kode:
   ```bash
   flutter analyze
   flutter test test/statistik_test.dart
   ```
5. Jalankan aplikasi di emulator atau perangkat Android:
   ```bash
   flutter run
   ```

---

## Credit & Referensi

- Dokumentasi Resmi Flutter & Dart: https://docs.flutter.dev
- Dokumentasi Package `get` (GetX): https://pub.dev/packages/get
- Dokumentasi Package `camera`: https://pub.dev/packages/camera
- Asset poster film referensi untuk katalog demo dari arsip publik Wikipedia/Wikimedia.
