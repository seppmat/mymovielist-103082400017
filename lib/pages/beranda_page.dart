import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/statistik.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();
    const boneWhite = Color(0xFFF4F1EA);
    const warmGold = Color(0xFFE0B05C);
    const snowShadow = Color(0xFF93C5FD);
    const cardDark = Color(0xFF151922);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: 205,
                  padding: const EdgeInsets.fromLTRB(20, 52, 20, 28),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        snowShadow.withValues(alpha: 0.14),
                        const Color(0xFF121620),
                        const Color(0xFF0B0D12),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'KATALOG PRIBADI',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.4,
                                    color: boneWhite.withValues(alpha: 0.6),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  'MyMovieList',
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w800,
                                    color: boneWhite,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.local_movies_outlined,
                            color: boneWhite,
                            size: 28,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Simpan daftar tontonan, rating, dan kesanmu.',
                        style: TextStyle(
                          fontSize: 13,
                          color: boneWhite.withValues(alpha: 0.62),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: -46,
                  child: Obx(() {
                    final total = c.daftarFilm.length;
                    final rata = hitungRataRating(c.daftarFilm);
                    final topGenre = genreTerbanyak(c.daftarFilm);

                    return Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: cardDark,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: boneWhite.withValues(alpha: 0.1),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: snowShadow.withValues(alpha: 0.1),
                            blurRadius: 22,
                            offset: const Offset(0, 8),
                          ),
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.45),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _StatItem(
                              label: 'Total Film',
                              value: '$total',
                              accent: snowShadow.withValues(alpha: 0.55),
                            ),
                          ),
                          Container(
                            width: 1,
                            height: 36,
                            color: boneWhite.withValues(alpha: 0.08),
                          ),
                          Expanded(
                            child: _StatItem(
                              label: 'Rata Rating',
                              value: rata.toStringAsFixed(2),
                              accent: warmGold,
                            ),
                          ),
                          Container(
                            width: 1,
                            height: 36,
                            color: boneWhite.withValues(alpha: 0.08),
                          ),
                          Expanded(
                            child: _StatItem(
                              label: 'Genre Top',
                              value: topGenre,
                              accent: boneWhite,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
            const SizedBox(height: 68),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                '3 Film Terbaru',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: boneWhite,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 236,
              child: Obx(() {
                final terbaru = c.tigaFilmTerbaru;
                if (terbaru.isEmpty) {
                  return Center(
                    child: Text(
                      'Belum ada film ditambahkan.',
                      style: TextStyle(
                        color: boneWhite.withValues(alpha: 0.55),
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: terbaru.length,
                  itemBuilder: (context, index) {
                    final film = terbaru[index];

                    return GestureDetector(
                      onTap: () => Get.to(() => FilmDetailPage(film: film)),
                      child: Container(
                        width: 158,
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: boneWhite.withValues(alpha: 0.08),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: snowShadow.withValues(alpha: 0.06),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              PosterFilm(
                                posterPath: film.posterPath,
                                genre: film.genre,
                                iconSize: 36,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.5),
                                      const Color(0xFF0B0D12),
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    stops: const [0.4, 0.72, 1.0],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 12,
                                right: 12,
                                bottom: 12,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      film.judul,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: boneWhite,
                                        height: 1.2,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Text(
                                          film.genre,
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: boneWhite.withValues(
                                              alpha: 0.72,
                                            ),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const Spacer(),
                                        const Icon(
                                          Icons.star_rounded,
                                          size: 13,
                                          color: warmGold,
                                        ),
                                        const SizedBox(width: 2),
                                        Text(
                                          film.rating.toStringAsFixed(1),
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: boneWhite,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Pilihan Rating Tinggi',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: boneWhite,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Obx(() {
              final favorit = filterFavorit(c.daftarFilm, 8.5);
              if (favorit.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Belum ada film dengan rating >= 8.5',
                    style: TextStyle(color: boneWhite.withValues(alpha: 0.6)),
                  ),
                );
              }
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: favorit
                      .take(3)
                      .map(
                        (film) => KartuFilm(
                          film: film,
                          onTap: () => Get.to(() => FilmDetailPage(film: film)),
                        ),
                      )
                      .toList(),
                ),
              );
            }),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;

  const _StatItem({
    required this.label,
    required this.value,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    const boneWhite = Color(0xFFF4F1EA);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20,
          height: 3,
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: boneWhite,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: boneWhite.withValues(alpha: 0.56),
          ),
        ),
      ],
    );
  }
}
