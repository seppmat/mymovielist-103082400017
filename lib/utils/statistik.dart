import '../models/film.dart';

double hitungRataRating(List<Film> daftarFilm) {
  if (daftarFilm.isEmpty) return 0.0;
  final total = daftarFilm.fold<double>(0.0, (sum, film) => sum + film.rating);
  final rata = total / daftarFilm.length;
  return double.parse(rata.toStringAsFixed(2));
}

String genreTerbanyak(List<Film> daftarFilm) {
  if (daftarFilm.isEmpty) return 'Belum ada';

  final Map<String, int> frekuensi = {};
  for (final film in daftarFilm) {
    frekuensi[film.genre] = (frekuensi[film.genre] ?? 0) + 1;
  }

  String topGenre = frekuensi.keys.first;
  int maxCount = frekuensi[topGenre]!;
  frekuensi.forEach((genre, count) {
    if (count > maxCount) {
      maxCount = count;
      topGenre = genre;
    }
  });

  return topGenre;
}

List<Film> filterFavorit(List<Film> daftarFilm, double minRating) {
  final hasil = daftarFilm.where((film) => film.rating >= minRating).toList();
  hasil.sort((a, b) => b.rating.compareTo(a.rating));
  return hasil;
}
