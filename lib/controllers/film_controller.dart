import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';

class FilmController extends GetxController {
  var daftarFilm = <Film>[
    Film(
      id: '1',
      judul: 'Agak Laen',
      genre: 'Comedy',
      rating: 8.5,
      tglTonton: DateTime(2026, 9, 10),
      catatan: 'Komedi horor rumah hantu pasar malam yang bikin ngakak terus.',
      posterPath: 'assets/posters/agak_laen.jpg',
    ),
    Film(
      id: '2',
      judul: 'Jatuh Cinta Seperti di Film-Film',
      genre: 'Drama',
      rating: 9.0,
      tglTonton: DateTime(2026, 9, 14),
      catatan:
          'Sinematografi hitam-putih puitis dengan dialog yang sangat jujur.',
      posterPath: 'assets/posters/jatuh_cinta.jpg',
    ),
    Film(
      id: '3',
      judul: 'Siksa Kubur',
      genre: 'Horror',
      rating: 8.0,
      tglTonton: DateTime(2026, 9, 19),
      catatan:
          'Horor psikologis khas Joko Anwar dengan ketegangan yang konsisten.',
      posterPath: 'assets/posters/siksa_kubur.jpg',
    ),
    Film(
      id: '4',
      judul: 'Ipar Adalah Maut',
      genre: 'Drama',
      rating: 7.5,
      tglTonton: DateTime(2026, 9, 25),
      catatan: 'Konflik keluarga emosional dengan akting kuat para pemerannya.',
      posterPath: 'assets/posters/ipar_adalah_maut.jpg',
    ),
    Film(
      id: '5',
      judul: '172 Days',
      genre: 'Drama',
      rating: 8.0,
      tglTonton: DateTime(2026, 9, 28),
      catatan: 'Kisah romansa dan ketegaran hati yang menyentuh.',
      posterPath: 'assets/posters/172_days.jpg',
    ),
    Film(
      id: '6',
      judul: 'Jumbo',
      genre: 'Comedy',
      rating: 9.0,
      tglTonton: DateTime(2026, 10, 3),
      catatan:
          'Animasi Indonesia penuh kehangatan tentang persahabatan dan mimpi.',
      posterPath: 'assets/posters/jumbo.jpg',
    ),
    Film(
      id: '7',
      judul: 'Pabrik Gula',
      genre: 'Horror',
      rating: 7.5,
      tglTonton: DateTime(2026, 10, 7),
      catatan: 'Atmosfer pabrik tua saat musim giling yang mencekam.',
      posterPath: 'assets/posters/pabrik_gula.jpg',
    ),
    Film(
      id: '8',
      judul: 'Komang',
      genre: 'Drama',
      rating: 8.5,
      tglTonton: DateTime(2026, 10, 11),
      catatan: 'Perjalanan cinta lintas keyakinan yang hangat dan manis.',
      posterPath: 'assets/posters/komang.jpg',
    ),
    Film(
      id: '9',
      judul: 'Dune: Part Two',
      genre: 'Sci-Fi',
      rating: 9.5,
      tglTonton: DateTime(2026, 10, 15),
      catatan: 'Skala sinematik gurun Arrakis yang epik dan suara menggelegar.',
      posterPath: 'assets/posters/dune_part_two.jpg',
    ),
    Film(
      id: '10',
      judul: 'Inside Out 2',
      genre: 'Comedy',
      rating: 8.5,
      tglTonton: DateTime(2026, 10, 20),
      catatan:
          'Visualisasi emosi remaja seperti Anxiety yang sangat relatable.',
      posterPath: 'assets/posters/inside_out_2.jpg',
    ),
    Film(
      id: '11',
      judul: 'Deadpool & Wolverine',
      genre: 'Action',
      rating: 8.5,
      tglTonton: DateTime(2026, 10, 24),
      catatan: 'Aksi penuh humor liar dan duet ikonik yang menghibur.',
      posterPath: 'assets/posters/deadpool_wolverine.jpg',
    ),
    Film(
      id: '12',
      judul: 'Wicked',
      genre: 'Drama',
      rating: 8.5,
      tglTonton: DateTime(2026, 10, 29),
      catatan:
          'Musikal megah dengan vokal luar biasa dan desain dunia Oz memukau.',
      posterPath: 'assets/posters/wicked.png',
    ),
    Film(
      id: '13',
      judul: 'Oppenheimer',
      genre: 'Drama',
      rating: 9.0,
      tglTonton: DateTime(2026, 11, 2),
      catatan: 'Biopik intens dengan editing cepat dan skor musik menegangkan.',
      posterPath: 'assets/posters/oppenheimer.jpg',
    ),
    Film(
      id: '14',
      judul: 'Moana 2',
      genre: 'Comedy',
      rating: 7.5,
      tglTonton: DateTime(2026, 11, 8),
      catatan: 'Petualangan laut baru dengan visual air yang memanjakan mata.',
      posterPath: 'assets/posters/moana_2.jpg',
    ),
    Film(
      id: '15',
      judul: 'Mickey 17',
      genre: 'Sci-Fi',
      rating: 8.0,
      tglTonton: DateTime(2026, 11, 14),
      catatan:
          'Satir fiksi ilmiah unik karya Bong Joon-ho dengan akting ekspresif.',
      posterPath: 'assets/posters/mickey_17.png',
    ),
    Film(
      id: '16',
      judul: 'Sinners',
      genre: 'Horror',
      rating: 8.5,
      tglTonton: DateTime(2026, 11, 19),
      catatan: 'Horor bernuansa musik blues dengan ketegangan yang segar.',
      posterPath: 'assets/posters/sinners.jpg',
    ),
    Film(
      id: '17',
      judul: 'Interstellar',
      genre: 'Sci-Fi',
      rating: 9.5,
      tglTonton: DateTime(2026, 11, 24),
      catatan:
          'Eksplorasi ruang waktu dan ikatan keluarga yang tak lekang waktu.',
      posterPath: 'assets/posters/interstellar.jpg',
    ),
    Film(
      id: '18',
      judul: 'Spider-Man: Across the Spider-Verse',
      genre: 'Action',
      rating: 9.0,
      tglTonton: DateTime(2026, 11, 30),
      catatan: 'Animasi penuh gaya visual yang berani dan aksi cepat.',
      posterPath: 'assets/posters/spider_verse.jpg',
    ),
  ].obs;

  var filterGenre = ''.obs;

  static const List<String> daftarGenre = [
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  List<Film> get filmTersaring {
    if (filterGenre.value.isEmpty) {
      return daftarFilm;
    }
    return daftarFilm.where((film) => film.genre == filterGenre.value).toList();
  }

  List<Film> get tigaFilmTerbaru {
    final sorted = List<Film>.from(daftarFilm)
      ..sort((a, b) => b.tglTonton.compareTo(a.tglTonton));
    return sorted.take(3).toList();
  }

  void tambahFilm(Film film) {
    daftarFilm.add(film);
    Get.snackbar(
      'Berhasil Ditambahkan',
      '"${film.judul}" masuk ke katalogmu.',
      backgroundColor: const Color(0xFF14532D),
      colorText: const Color(0xFFF4F1EA),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
    );
  }

  void updateFilm(Film filmBaru) {
    final index = daftarFilm.indexWhere((f) => f.id == filmBaru.id);
    if (index != -1) {
      daftarFilm[index] = filmBaru;
      daftarFilm.refresh();
      Get.snackbar(
        'Berhasil Diperbarui',
        'Data "${filmBaru.judul}" telah diperbarui.',
        backgroundColor: const Color(0xFF1E293B),
        colorText: const Color(0xFFF4F1EA),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
      );
    }
  }

  void hapusFilm(String id) {
    final index = daftarFilm.indexWhere((f) => f.id == id);
    if (index != -1) {
      final judul = daftarFilm[index].judul;
      daftarFilm.removeAt(index);
      Get.snackbar(
        'Film Dihapus',
        '"$judul" dihapus dari katalog.',
        backgroundColor: const Color(0xFF7F1D1D),
        colorText: const Color(0xFFF4F1EA),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
      );
    }
  }

  void setPosterPath(String id, String path) {
    final index = daftarFilm.indexWhere((f) => f.id == id);
    if (index != -1) {
      daftarFilm[index].posterPath = path;
      daftarFilm.refresh();
    }
  }

  void gantiFilter(String genre) {
    if (filterGenre.value == genre) {
      filterGenre.value = '';
    } else {
      filterGenre.value = genre;
    }
  }
}
