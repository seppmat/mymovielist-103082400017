import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist/models/film.dart';
import 'package:mymovielist/utils/statistik.dart';

void main() {
  final sampleFilms = [
    Film(
      id: '1',
      judul: 'Inception',
      genre: 'Sci-Fi',
      rating: 9.0,
      tglTonton: DateTime(2026, 10, 1),
      catatan: 'Mind-bending',
    ),
    Film(
      id: '2',
      judul: 'Interstellar',
      genre: 'Sci-Fi',
      rating: 9.5,
      tglTonton: DateTime(2026, 10, 5),
      catatan: 'Masterpiece',
    ),
    Film(
      id: '3',
      judul: 'Parasite',
      genre: 'Drama',
      rating: 8.6,
      tglTonton: DateTime(2026, 10, 10),
      catatan: 'Brilliant',
    ),
    Film(
      id: '4',
      judul: 'The Conjuring',
      genre: 'Horror',
      rating: 7.5,
      tglTonton: DateTime(2026, 10, 12),
      catatan: 'Seram',
    ),
  ];

  group('Statistik Film Tests', () {
    test('hitungRataRating mengembalikan 0.0 untuk list kosong', () {
      expect(hitungRataRating([]), 0.0);
    });

    test('hitungRataRating menghitung rata-rata dengan 2 desimal', () {
      expect(hitungRataRating(sampleFilms), 8.65);
    });

    test('genreTerbanyak mengembalikan "Belum ada" untuk list kosong', () {
      expect(genreTerbanyak([]), 'Belum ada');
    });

    test('genreTerbanyak mengembalikan genre dengan frekuensi tertinggi', () {
      expect(genreTerbanyak(sampleFilms), 'Sci-Fi');
    });

    test('filterFavorit menyaring rating >= minRating dan urut descending', () {
      final favorit = filterFavorit(sampleFilms, 8.5);
      expect(favorit.length, 3);
      expect(favorit[0].judul, 'Interstellar');
      expect(favorit[1].judul, 'Inception');
      expect(favorit[2].judul, 'Parasite');
    });

    test(
      'filterFavorit mengembalikan list kosong jika tidak ada yang memenuhi',
      () {
        final favorit = filterFavorit(sampleFilms, 9.8);
        expect(favorit, isEmpty);
      },
    );
  });
}
