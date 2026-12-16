import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _kelasController = TextEditingController();
  final _emailController = TextEditingController();

  String _savedNama = '';
  String _savedNim = '';
  String _savedKelas = '';
  String _savedEmail = '';
  bool _sudahTersimpan = false;

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _kelasController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _simpanProfil() {
    final nama = _namaController.text.trim();
    final nim = _nimController.text.trim();
    final kelas = _kelasController.text.trim();
    final email = _emailController.text.trim();

    if (nama.isEmpty || nim.isEmpty || kelas.isEmpty || email.isEmpty) {
      Get.snackbar(
        'Data Belum Lengkap',
        'Harap lengkapi semua field biodata terlebih dahulu.',
        backgroundColor: const Color(0xFF92400E),
        colorText: const Color(0xFFF4F1EA),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 16,
      );
      return;
    }

    setState(() {
      _savedNama = nama;
      _savedNim = nim;
      _savedKelas = kelas;
      _savedEmail = email;
      _sudahTersimpan = true;
    });

    Get.snackbar(
      'Profil Disimpan',
      'Biodata atas nama $nama berhasil disimpan.',
      backgroundColor: const Color(0xFF14532D),
      colorText: const Color(0xFFF4F1EA),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
    );
  }

  void _resetProfil() {
    _namaController.clear();
    _nimController.clear();
    _kelasController.clear();
    _emailController.clear();
    setState(() {
      _savedNama = '';
      _savedNim = '';
      _savedKelas = '';
      _savedEmail = '';
      _sudahTersimpan = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    const boneWhite = Color(0xFFF4F1EA);
    const warmGold = Color(0xFFE0B05C);
    const snowShadow = Color(0xFF93C5FD);

    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_sudahTersimpan)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF151922),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: boneWhite.withValues(alpha: 0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: snowShadow.withValues(alpha: 0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: boneWhite,
                      child: Text(
                        _savedNama[0].toUpperCase(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0B0D12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _savedNama,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: boneWhite,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '$_savedNim • $_savedKelas',
                            style: const TextStyle(
                              fontSize: 13,
                              color: warmGold,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _savedEmail,
                            style: TextStyle(
                              fontSize: 12,
                              color: boneWhite.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _resetProfil,
                      tooltip: 'Reset Profil',
                      icon: Icon(
                        Icons.refresh_rounded,
                        color: boneWhite.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            Text(
              _sudahTersimpan ? 'Perbarui Biodata' : 'Biodata Pengguna',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: boneWhite,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _sudahTersimpan
                  ? 'Ubah data di bawah lalu tekan Simpan untuk memperbarui.'
                  : 'Lengkapi data diri Anda lalu tekan Simpan.',
              style: TextStyle(
                fontSize: 12,
                color: boneWhite.withValues(alpha: 0.58),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _nimController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'NIM',
                prefixIcon: Icon(Icons.badge_outlined),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _kelasController,
              decoration: const InputDecoration(
                labelText: 'Kelas',
                prefixIcon: Icon(Icons.class_outlined),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _simpanProfil,
                style: ElevatedButton.styleFrom(
                  backgroundColor: boneWhite,
                  foregroundColor: const Color(0xFF0B0D12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Text(
                  _sudahTersimpan ? 'PERBARUI' : 'SIMPAN',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
