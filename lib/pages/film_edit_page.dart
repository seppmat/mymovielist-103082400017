import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';

class FilmEditPage extends StatefulWidget {
  final Film film;

  const FilmEditPage({super.key, required this.film});

  @override
  State<FilmEditPage> createState() => _FilmEditPageState();
}

class _FilmEditPageState extends State<FilmEditPage> {
  final c = Get.find<FilmController>();
  late final TextEditingController _judulController;
  late final TextEditingController _catatanController;
  late String _selectedGenre;
  late double _rating;
  late DateTime _tglTonton;
  String? _judulError;

  @override
  void initState() {
    super.initState();
    _judulController = TextEditingController(text: widget.film.judul);
    _catatanController = TextEditingController(text: widget.film.catatan);
    _selectedGenre = widget.film.genre;
    _rating = widget.film.rating;
    _tglTonton = widget.film.tglTonton;
  }

  @override
  void dispose() {
    _judulController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _tglTonton,
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _tglTonton = picked);
    }
  }

  void _perbarui() {
    final judul = _judulController.text.trim();
    if (judul.length < 2) {
      setState(() => _judulError = 'Judul minimal 2 karakter');
      Get.snackbar(
        'Validasi Gagal',
        'Judul film wajib diisi minimal 2 karakter.',
        backgroundColor: const Color(0xFF92400E),
        colorText: const Color(0xFFF4F1EA),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
      );
      return;
    }

    final filmBaru = Film(
      id: widget.film.id,
      judul: judul,
      genre: _selectedGenre,
      rating: _rating,
      tglTonton: _tglTonton,
      catatan: _catatanController.text.trim(),
      posterPath: widget.film.posterPath,
    );

    c.updateFilm(filmBaru);
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    const warmGold = Color(0xFFE0B05C);
    const boneWhite = Color(0xFFF4F1EA);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Film'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _judulController,
              onChanged: (_) {
                if (_judulError != null) setState(() => _judulError = null);
              },
              decoration: InputDecoration(
                labelText: 'Judul Film',
                errorText: _judulError,
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedGenre,
              dropdownColor: const Color(0xFF171C26),
              decoration: const InputDecoration(labelText: 'Genre'),
              items: FilmController.daftarGenre
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedGenre = val);
              },
            ),
            const SizedBox(height: 18),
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
                  '${_rating.toStringAsFixed(1)} / 10',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: warmGold,
                  ),
                ),
              ],
            ),
            Slider(
              value: _rating,
              min: 0.0,
              max: 10.0,
              divisions: 20,
              activeColor: warmGold,
              inactiveColor: boneWhite.withValues(alpha: 0.15),
              label: _rating.toStringAsFixed(1),
              onChanged: (val) => setState(() => _rating = val),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: _pilihTanggal,
              borderRadius: BorderRadius.circular(18),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Tanggal Tonton',
                  prefixIcon: Icon(Icons.calendar_today_rounded),
                ),
                child: Text(DateFormat('dd MMM yyyy').format(_tglTonton)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _catatanController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Catatan'),
            ),
            const SizedBox(height: 26),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: boneWhite.withValues(alpha: 0.2)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text('BATAL'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _perbarui,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: boneWhite,
                      foregroundColor: const Color(0xFF0B0D12),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      'PERBARUI',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
