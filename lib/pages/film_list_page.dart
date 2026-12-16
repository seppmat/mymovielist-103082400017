import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../widgets/chip_filter.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';
import 'film_edit_page.dart';

class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  void _tampilkanDialogTambah(BuildContext context, FilmController c) {
    final judulController = TextEditingController();
    final catatanController = TextEditingController();
    String selectedGenre = FilmController.daftarGenre.first;
    double rating = 8.0;
    DateTime tglTonton = DateTime.now();
    String? judulError;

    const warmGold = Color(0xFFE0B05C);
    const boneWhite = Color(0xFFF4F1EA);

    Get.dialog(
      StatefulBuilder(
        builder: (ctx, setStateDialog) {
          return AlertDialog(
            backgroundColor: const Color(0xFF131720),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(color: boneWhite.withValues(alpha: 0.1)),
            ),
            title: const Text(
              'Tambah Film',
              style: TextStyle(fontWeight: FontWeight.w700, color: boneWhite),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: judulController,
                    onChanged: (_) {
                      if (judulError != null) {
                        setStateDialog(() => judulError = null);
                      }
                    },
                    decoration: InputDecoration(
                      labelText: 'Judul Film',
                      errorText: judulError,
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: selectedGenre,
                    dropdownColor: const Color(0xFF171C26),
                    decoration: const InputDecoration(labelText: 'Genre'),
                    items: FilmController.daftarGenre
                        .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setStateDialog(() => selectedGenre = val);
                      }
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Rating',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: boneWhite,
                        ),
                      ),
                      Text(
                        '${rating.toStringAsFixed(1)} / 10',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: warmGold,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: rating,
                    min: 0.0,
                    max: 10.0,
                    divisions: 20,
                    activeColor: warmGold,
                    inactiveColor: boneWhite.withValues(alpha: 0.15),
                    label: rating.toStringAsFixed(1),
                    onChanged: (val) => setStateDialog(() => rating = val),
                  ),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: tglTonton,
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) {
                        setStateDialog(() => tglTonton = picked);
                      }
                    },
                    borderRadius: BorderRadius.circular(18),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Tanggal Tonton',
                        prefixIcon: Icon(Icons.calendar_today_rounded),
                      ),
                      child: Text(DateFormat('dd MMM yyyy').format(tglTonton)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: catatanController,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Catatan'),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: Text(
                  'BATAL',
                  style: TextStyle(color: boneWhite.withValues(alpha: 0.7)),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  final judul = judulController.text.trim();
                  if (judul.length < 2) {
                    setStateDialog(
                      () => judulError = 'Judul wajib diisi minimal 2 karakter',
                    );
                    Get.snackbar(
                      'Validasi Gagal',
                      'Judul wajib diisi minimal 2 karakter.',
                      backgroundColor: const Color(0xFF92400E),
                      colorText: boneWhite,
                      snackPosition: SnackPosition.BOTTOM,
                      margin: const EdgeInsets.all(16),
                      borderRadius: 16,
                    );
                    return;
                  }

                  final filmBaru = Film(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    judul: judul,
                    genre: selectedGenre,
                    rating: rating,
                    tglTonton: tglTonton,
                    catatan: catatanController.text.trim(),
                  );
                  Get.back();
                  c.tambahFilm(filmBaru);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: boneWhite,
                  foregroundColor: const Color(0xFF0B0D12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'SIMPAN',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          );
        },
      ),
    ).then((_) {
      judulController.dispose();
      catatanController.dispose();
    });
  }

  void _konfirmasiHapus(FilmController c, Film film) {
    const boneWhite = Color(0xFFF4F1EA);

    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF131720),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: boneWhite.withValues(alpha: 0.1)),
        ),
        title: const Text('Konfirmasi Hapus'),
        content: Text('Hapus film ${film.judul}?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'BATAL',
              style: TextStyle(color: boneWhite.withValues(alpha: 0.7)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              c.hapusFilm(film.id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
              foregroundColor: boneWhite,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();
    const boneWhite = Color(0xFFF4F1EA);
    const warmGold = Color(0xFFE0B05C);

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Film')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Mau tambah film?'),
              backgroundColor: const Color(0xFF171C26),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              action: SnackBarAction(
                label: 'TAMBAH',
                textColor: warmGold,
                onPressed: () => _tampilkanDialogTambah(context, c),
              ),
            ),
          );
        },
        backgroundColor: boneWhite,
        foregroundColor: const Color(0xFF0B0D12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.add_rounded, size: 28),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: Obx(() {
              final activeGenre = c.filterGenre.value;
              return ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChipFilter(
                      label: 'Semua',
                      isSelected: activeGenre.isEmpty,
                      onTap: () => c.filterGenre.value = '',
                    ),
                  ),
                  ...FilmController.daftarGenre.map(
                    (genre) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChipFilter(
                        label: genre,
                        isSelected: activeGenre == genre,
                        onTap: () => c.gantiFilter(genre),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
            child: Row(
              children: [
                Text(
                  'Ketuk: Detail • Tahan: Edit • Ketuk 2x: Hapus',
                  style: TextStyle(
                    fontSize: 11,
                    color: boneWhite.withValues(alpha: 0.45),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              final list = c.filmTersaring;
              if (list.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.movie_outlined,
                        size: 48,
                        color: boneWhite.withValues(alpha: 0.25),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Belum ada film di kategori ini.',
                        style: TextStyle(
                          color: boneWhite.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final film = list[index];
                  return KartuFilm(
                    film: film,
                    onTap: () => Get.to(() => FilmDetailPage(film: film)),
                    onLongPress: () => Get.to(() => FilmEditPage(film: film)),
                    onDoubleTap: () => _konfirmasiHapus(c, film),
                    onEdit: () => Get.to(() => FilmEditPage(film: film)),
                    onDelete: () => _konfirmasiHapus(c, film),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
