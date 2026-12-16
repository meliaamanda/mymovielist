
import 'dart:convert';
import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';

class KameraPage extends StatefulWidget {
  final String filmId;

  const KameraPage({
    super.key,
    required this.filmId,
  });

  @override
  State<KameraPage> createState() => _KameraPageState();
}

class _KameraPageState extends State<KameraPage> {
  CameraController? _cameraController;
  List<CameraDescription> _cameras = [];

  int _kameraAktif = 0;
  bool _isLoading = true;
  bool _isTakingPicture = false;

  // Menyimpan hasil foto dalam bentuk bytes
 Uint8List? _hasilFoto;

  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _inisialisasiKamera();
  }

  // Menginisialisasi kamera belakang
  Future<void> _inisialisasiKamera() async {
    try {
      _cameras = await availableCameras();

      if (_cameras.isEmpty) {
        throw Exception('Kamera tidak ditemukan.');
      }

      int indexBelakang = _cameras.indexWhere(
        (camera) =>
            camera.lensDirection == CameraLensDirection.back,
      );

      _kameraAktif = indexBelakang >= 0 ? indexBelakang : 0;

      await _buatController(_kameraAktif);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Tidak dapat membuka kamera: $e';
        _isLoading = false;
      });
    }
  }

  // Membuat controller kamera
  Future<void> _buatController(int index) async {
    final controller = CameraController(
      _cameras[index],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    _cameraController = controller;

    await controller.initialize();

    if (!mounted) {
      await controller.dispose();
      return;
    }

    setState(() {
      _isLoading = false;
      _errorMessage = null;
    });
  }

  // Mengganti kamera depan dan belakang
  Future<void> _gantiKamera() async {
    if (_cameras.length < 2 || _isTakingPicture) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final controllerLama = _cameraController;
    _cameraController = null;

    await controllerLama?.dispose();

    final kameraSekarang = _cameras[_kameraAktif];

    int indexBaru = _cameras.indexWhere(
      (camera) =>
          camera.lensDirection != kameraSekarang.lensDirection,
    );

    if (indexBaru == -1) {
      indexBaru = (_kameraAktif + 1) % _cameras.length;
    }

    _kameraAktif = indexBaru;

    try {
      await _buatController(_kameraAktif);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = 'Gagal mengganti kamera: $e';
      });
    }
  }

  // Mengambil foto
  Future<void> _ambilFoto() async {
    final controller = _cameraController;

    if (controller == null ||
        !controller.value.isInitialized ||
        _isTakingPicture) {
      return;
    }

    setState(() {
      _isTakingPicture = true;
    });

    try {
      final foto = await controller.takePicture();
      final bytes = await foto.readAsBytes();

      if (!mounted) return;

      setState(() {
        _hasilFoto = bytes;
        _isTakingPicture = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isTakingPicture = false;
      });

      Get.snackbar(
        'Gagal mengambil foto',
        '$e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Menampilkan foto dalam ModalBottomSheet
  void _lihatFoto() {
    if (_hasilFoto == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFFF7FA),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Preview Poster 🎀',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF754455),
                  ),
                ),
                const SizedBox(height: 16),

                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.memory(
                    _hasilFoto!,
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 20),

                // Menggunakan foto sebagai poster
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final dataFoto =
                          'data:image/jpeg;base64,'
                          '${base64Encode(_hasilFoto!)}';

                      final controller =
                          Get.find<FilmController>();

                      controller.setPosterPath(
                        widget.filmId,
                        dataFoto,
                      );

                      Navigator.pop(context);
                      Get.back();

                      Get.snackbar(
                        'Berhasil! 🎀',
                        'Foto berhasil digunakan sebagai poster.',
                        backgroundColor: const Color(0xFFF4B6C8),
                        colorText: const Color(0xFF754455),
                      );
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Gunakan Foto'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE88BAA),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Tutup',
                    style: TextStyle(
                      color: Color(0xFFD982A3),
                    ),
                  ),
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
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF7FA),
        title: const Text(
          'Kamera Poster 🎀',
          style: TextStyle(
            color: Color(0xFF754455),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF754455),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.antiAlias,
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFE88BAA),
                      ),
                    )
                  : _errorMessage != null
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Text(
                              _errorMessage!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                      : CameraPreview(_cameraController!),
            ),
          ),

          // Thumbnail foto di kanan atas area kontrol
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Hasil Foto',
                  style: TextStyle(
                    color: Color(0xFF754455),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: _lihatFoto,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE5ED),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFFE88BAA),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: _hasilFoto != null
                        ? Image.memory(
                            _hasilFoto!,
                            fit: BoxFit.cover,
                          )
                        : const Icon(
                            Icons.image_outlined,
                            color: Color(0xFFE88BAA),
                            size: 30,
                          ),
                  ),
                ),
              ],
            ),
          ),

          // Tombol kamera
          Padding(
            padding: const EdgeInsets.only(
              left: 20,
              right: 20,
              bottom: 25,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: _isLoading ? null : _gantiKamera,
                  icon: const Icon(
                    Icons.flip_camera_android,
                    size: 32,
                  ),
                  color: const Color(0xFFE88BAA),
                  tooltip: 'Ganti kamera',
                ),

                GestureDetector(
                  onTap: _ambilFoto,
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFE88BAA),
                      border: Border.all(
                        color: Colors.white,
                        width: 5,
                      ),
                    ),
                    child: _isTakingPicture
                        ? const Padding(
                            padding: EdgeInsets.all(20),
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 32,
                          ),
                  ),
                ),

                const SizedBox(width: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

