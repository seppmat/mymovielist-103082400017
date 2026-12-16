import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../widgets/kartu_film.dart';
import 'film_edit_page.dart';
import 'kamera_page.dart';

class FilmDetailPage extends StatelessWidget {
  final Film film;

  const FilmDetailPage({super.key, required this.film});

  void _konfirmasiHapus(FilmController c, Film currentFilm) {
    const boneWhite = Color(0xFFF4F1EA);

    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF131720),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: boneWhite.withValues(alpha: 0.1)),
        ),
        title: const Text('Konfirmasi Hapus'),
        content: Text('Hapus film ${currentFilm.judul}?'),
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
              Get.back();
              c.hapusFilm(currentFilm.id);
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.to(() => KameraFilmPage(filmId: film.id)),
        backgroundColor: boneWhite,
        foregroundColor: const Color(0xFF0B0D12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        icon: const Icon(Icons.camera_alt_rounded),
        label: const Text(
          'Foto Poster',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Obx(() {
        final currentFilm = c.daftarFilm.firstWhere(
          (f) => f.id == film.id,
          orElse: () => film,
        );

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 96),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 360,
                    child: PosterFilm(
                      posterPath: currentFilm.posterPath,
                      genre: currentFilm.genre,
                      iconSize: 60,
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 360,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.45),
                          Colors.transparent,
                          const Color(0xFF0B0D12),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0B0D12)
                                    .withValues(alpha: 0.65),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: boneWhite.withValues(alpha: 0.14),
                                ),
                              ),
                              child: const Icon(
                                Icons.arrow_back_rounded,
                                color: boneWhite,
                              ),
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () =>
                                Get.to(() => FilmEditPage(film: currentFilm)),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0B0D12)
                                    .withValues(alpha: 0.65),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: boneWhite.withValues(alpha: 0.14),
                                ),
                              ),
                              child: const Icon(
                                Icons.edit_outlined,
                                color: boneWhite,
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () => _konfirmasiHapus(c, currentFilm),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0B0D12)
                                    .withValues(alpha: 0.65),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: const Color(0xFFF87171)
                                      .withValues(alpha: 0.35),
                                ),
                              ),
                              child: const Icon(
                                Icons.delete_outline_rounded,
                                color: Color(0xFFF87171),
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: boneWhite.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Text(
                            currentFilm.genre,
                            style: TextStyle(
                              color: boneWhite.withValues(alpha: 0.85),
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.star_rounded,
                          color: warmGold,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${currentFilm.rating.toStringAsFixed(1)} / 10',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: boneWhite,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      currentFilm.judul,
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        color: boneWhite,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_rounded,
                                  size: 16,
                                  color: boneWhite.withValues(alpha: 0.65),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  DateFormat('dd MMMM yyyy')
                                      .format(currentFilm.tglTonton),
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: boneWhite.withValues(alpha: 0.85),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Divider(
                              color: boneWhite.withValues(alpha: 0.08),
                              height: 1,
                            ),
                            const SizedBox(height: 14),
                            const Text(
                              'Catatan',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: boneWhite,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              currentFilm.catatan.isEmpty
                                  ? 'Tidak ada catatan.'
                                  : currentFilm.catatan,
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.55,
                                color: boneWhite.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
