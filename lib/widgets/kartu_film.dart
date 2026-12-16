import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/film.dart';

class PosterFilm extends StatelessWidget {
  final String? posterPath;
  final String genre;
  final double iconSize;

  const PosterFilm({
    super.key,
    required this.posterPath,
    required this.genre,
    this.iconSize = 30,
  });

  @override
  Widget build(BuildContext context) {
    final path = posterPath;

    if (path != null && path.isNotEmpty) {
      if (path.startsWith('assets/')) {
        return Image.asset(
          path,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _FallbackPoster(iconSize: iconSize);
          },
        );
      }

      if (kIsWeb || path.startsWith('http') || path.startsWith('blob:')) {
        return Image.network(
          path,
          fit: BoxFit.cover,
          headers: path.startsWith('http')
              ? const {'User-Agent': 'MyMovieListApp/1.0'}
              : null,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Container(
              color: const Color(0xFF131720),
              child: const Center(
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFFF4F1EA),
                  ),
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return _FallbackPoster(iconSize: iconSize);
          },
        );
      }

      final file = File(path);
      if (file.existsSync()) {
        return Image.file(file, fit: BoxFit.cover);
      }
    }

    return _FallbackPoster(iconSize: iconSize);
  }
}

class _FallbackPoster extends StatelessWidget {
  final double iconSize;

  const _FallbackPoster({required this.iconSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF151922),
      child: Center(
        child: Icon(
          Icons.movie_outlined,
          color: const Color(0xFFF4F1EA).withValues(alpha: 0.35),
          size: iconSize,
        ),
      ),
    );
  }
}

class KartuFilm extends StatelessWidget {
  final Film film;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onDoubleTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const KartuFilm({
    super.key,
    required this.film,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    const boneWhite = Color(0xFFF4F1EA);
    const warmGold = Color(0xFFE0B05C);
    const snowShadow = Color(0xFF93C5FD);

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      onDoubleTap: onDoubleTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF151922),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: boneWhite.withValues(alpha: 0.08)),
          boxShadow: [
            BoxShadow(
              color: snowShadow.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 68,
                height: 96,
                child: PosterFilm(
                  posterPath: film.posterPath,
                  genre: film.genre,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        film.genre,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: boneWhite.withValues(alpha: 0.65),
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.star_rounded, color: warmGold, size: 15),
                      const SizedBox(width: 3),
                      Text(
                        film.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: boneWhite,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    film.judul,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: boneWhite,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    film.catatan.isEmpty ? '-' : film.catatan,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: boneWhite.withValues(alpha: 0.56),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        DateFormat('dd MMM yyyy').format(film.tglTonton),
                        style: TextStyle(
                          fontSize: 11,
                          color: boneWhite.withValues(alpha: 0.42),
                        ),
                      ),
                      const Spacer(),
                      if (onEdit != null)
                        GestureDetector(
                          onTap: onEdit,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Icon(
                              Icons.edit_outlined,
                              size: 17,
                              color: boneWhite.withValues(alpha: 0.58),
                            ),
                          ),
                        ),
                      if (onDelete != null)
                        GestureDetector(
                          onTap: onDelete,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Icon(
                              Icons.delete_outline_rounded,
                              size: 18,
                              color: const Color(0xFFF87171)
                                  .withValues(alpha: 0.8),
                            ),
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
    );
  }
}
