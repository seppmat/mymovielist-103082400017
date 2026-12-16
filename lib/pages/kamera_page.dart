import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';

class KameraFilmPage extends StatefulWidget {
  final String filmId;

  const KameraFilmPage({super.key, required this.filmId});

  @override
  State<KameraFilmPage> createState() => _KameraFilmPageState();
}

class _KameraFilmPageState extends State<KameraFilmPage> {
  final c = Get.find<FilmController>();
  List<CameraDescription> _cameras = [];
  CameraController? _cameraController;
  int _selectedCameraIndex = 0;
  XFile? _imageFile;
  bool _isCameraReady = false;
  bool _isTakingPicture = false;
  bool _isSwitchingCamera = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initCameras();
  }

  void _showNotif(String title, String message, Color bgColor) {
    Get.snackbar(
      title,
      message,
      backgroundColor: bgColor,
      colorText: const Color(0xFFF4F1EA),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 16,
    );
  }

  Widget _buildCapturedImage(String path, {BoxFit fit = BoxFit.cover}) {
    if (kIsWeb) {
      return Image.network(path, fit: fit);
    }
    return Image.file(File(path), fit: fit);
  }

  Future<void> _initCameras() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        if (!mounted) return;
        setState(() {
          _errorMessage = 'Tidak ada kamera yang tersedia pada perangkat ini.';
        });
        _showNotif(
          'Kamera Tidak Tersedia',
          'Tidak ditemukan kamera pada perangkat.',
          const Color(0xFF7F1D1D),
        );
        return;
      }

      final backIndex = _cameras.indexWhere(
        (cam) => cam.lensDirection == CameraLensDirection.back,
      );

      if (backIndex == -1) {
        _selectedCameraIndex = 0;
        _showNotif(
          'Info Kamera',
          'Kamera belakang tidak ditemukan, menggunakan kamera yang tersedia.',
          const Color(0xFF92400E),
        );
      } else {
        _selectedCameraIndex = backIndex;
      }

      await _startCamera(_cameras[_selectedCameraIndex]);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Gagal mengakses kamera: $e';
      });
    }
  }

  Future<void> _startCamera(CameraDescription camera) async {
    final newController = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false,
    );
    _cameraController = newController;

    try {
      await newController.initialize();
      if (!mounted) {
        await newController.dispose();
        return;
      }
      setState(() {
        _isCameraReady = true;
        _errorMessage = null;
      });
    } catch (e) {
      await newController.dispose();
      if (!mounted) return;
      _cameraController = null;
      setState(() {
        _isCameraReady = false;
        _errorMessage = 'Gagal memulai kamera: $e';
      });
    }
  }

  Future<void> _switchCamera() async {
    if (_isSwitchingCamera || _isTakingPicture || !_isCameraReady) return;

    if (_cameras.length < 2) {
      _showNotif(
        'Kamera Sekunder Tidak Ada',
        'Perangkat hanya memiliki 1 kamera, tidak dapat mengganti kamera.',
        const Color(0xFF92400E),
      );
      return;
    }

    final currentCamera = _cameras[_selectedCameraIndex];
    final newIndex = _cameras.indexWhere(
      (cam) => cam.lensDirection != currentCamera.lensDirection,
    );

    if (newIndex == -1) {
      _showNotif(
        'Kamera Lain Tidak Ditemukan',
        'Tidak ada kamera dengan arah lensa berbeda.',
        const Color(0xFF92400E),
      );
      return;
    }

    setState(() {
      _isSwitchingCamera = true;
      _isCameraReady = false;
    });

    final oldController = _cameraController;
    _cameraController = null;

    try {
      await oldController?.dispose();
      if (!mounted) return;
      _selectedCameraIndex = newIndex;
      await _startCamera(_cameras[_selectedCameraIndex]);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Gagal mengganti kamera: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSwitchingCamera = false;
        });
      }
    }
  }

  Future<void> _capturePhoto() async {
    final controller = _cameraController;
    if (controller == null ||
        !controller.value.isInitialized ||
        _isTakingPicture ||
        _isSwitchingCamera ||
        !_isCameraReady) {
      return;
    }

    setState(() => _isTakingPicture = true);

    try {
      final picture = await controller.takePicture();
      if (!mounted) return;
      setState(() => _imageFile = picture);
    } catch (e) {
      if (!mounted) return;
      _showNotif(
        'Gagal Mengambil Foto',
        'Terjadi kesalahan saat memotret: $e',
        const Color(0xFF7F1D1D),
      );
    } finally {
      if (mounted) {
        setState(() => _isTakingPicture = false);
      }
    }
  }

  void _showPreviewSheet() {
    if (_imageFile == null) return;
    const boneWhite = Color(0xFFF4F1EA);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          decoration: const BoxDecoration(
            color: Color(0xFF131720),
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: boneWhite.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: SizedBox(
                    height: 320,
                    width: double.infinity,
                    child: _buildCapturedImage(_imageFile!.path),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(
                            color: boneWhite.withValues(alpha: 0.2),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text('Close'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          c.setPosterPath(widget.filmId, _imageFile!.path);
                          Get.back();
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: boneWhite,
                          foregroundColor: const Color(0xFF0B0D12),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Gunakan Foto Ini',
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
      },
    );
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const boneWhite = Color(0xFFF4F1EA);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ambil Poster Film'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Get.back(),
        ),
      ),
      body: _errorMessage != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.no_photography_rounded,
                      size: 52,
                      color: boneWhite.withValues(alpha: 0.4),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: boneWhite.withValues(alpha: 0.78),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : !_isCameraReady || _cameraController == null
          ? const Center(child: CircularProgressIndicator(color: boneWhite))
          : Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: CameraPreview(_cameraController!),
                  ),
                ),
                if (_imageFile != null)
                  Positioned(
                    top: 16,
                    right: 16,
                    child: GestureDetector(
                      onTap: _showPreviewSheet,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: boneWhite, width: 2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: _buildCapturedImage(_imageFile!.path),
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 28,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      FloatingActionButton(
                        heroTag: 'switch_cam',
                        onPressed: _isSwitchingCamera || _isTakingPicture
                            ? null
                            : _switchCamera,
                        backgroundColor: const Color(0xFF171C26),
                        foregroundColor: boneWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.cameraswitch_rounded),
                      ),
                      FloatingActionButton.large(
                        heroTag: 'capture_cam',
                        onPressed: _isTakingPicture || _isSwitchingCamera
                            ? null
                            : _capturePhoto,
                        backgroundColor: boneWhite,
                        foregroundColor: const Color(0xFF0B0D12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: _isTakingPicture
                            ? const CircularProgressIndicator(
                                color: Color(0xFF0B0D12),
                              )
                            : const Icon(Icons.camera_alt_rounded),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
