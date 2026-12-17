
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';
import '../controllers/film_controller.dart';
import '../models/film.dart';
import 'film_edit_page.dart';
import 'kamera_page.dart';

class FilmDetailPage extends StatelessWidget {
  final String filmId;

  const FilmDetailPage({
    super.key,
    required this.filmId,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Obx(() {
      final film = controller.cariFilm(filmId);

      if (film == null) {
        return Scaffold(
          backgroundColor: const Color(0xFFFFF7FA),
          appBar: AppBar(
            title: const Text('Detail Film'),
            backgroundColor: const Color(0xFFFFF7FA),
          ),
          body: const Center(
            child: Text('Film tidak ditemukan.'),
          ),
        );
      }

      return _buildDetail(context, film, controller);
    });
  }

  Widget _buildDetail(
    BuildContext context,
    Film film,
    FilmController controller,
  ) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF7FA),
        elevation: 0,
        title: const Text(
          'Detail Film',
          style: TextStyle(
            color: Color(0xFF754455),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF754455),
        ),
        actions: [
          IconButton(
            tooltip: 'Edit Film',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              Get.to(
                () => FilmEditPage(filmId: film.id),
              );
            },
          ),
          IconButton(
            tooltip: 'Hapus Film',
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              _konfirmasiHapus(film, controller);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Poster film
            Container(
              width: 190,
              height: 250,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE5ED),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withValues(alpha: 0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: film.posterPath != null
    ? ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: film.posterPath!.startsWith('data:image')
            ? Image.memory(
                base64Decode(film.posterPath!.split(',').last),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.movie,
                    size: 90,
                    color: Color(0xFFE88BAA),
                  );
                },
              )
            : Image.network(
                film.posterPath!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.movie,
                    size: 90,
                    color: Color(0xFFE88BAA),
                  );
                },
              ),
      )
    : const Icon(
        Icons.movie,
        size: 90,
        color: Color(0xFFE88BAA),
      ),
            ),

            const SizedBox(height: 22),

            // Judul film
            Text(
              film.judul,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF754455),
              ),
            ),

            const SizedBox(height: 12),

            // Genre film
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFF4B6C8),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                film.genre,
                style: const TextStyle(
                  color: Color(0xFF754455),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Rating film
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.star,
                    color: Colors.orange,
                    size: 30,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${film.rating.toStringAsFixed(1)} / 10',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF754455),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Tanggal menonton
            _detailCard(
              icon: Icons.calendar_month,
              title: 'Tanggal Menonton',
              content:
                  '${film.tglTonton.day}/${film.tglTonton.month}/${film.tglTonton.year}',
            ),

            const SizedBox(height: 12),

            // Catatan film
            _detailCard(
              icon: Icons.notes,
              title: 'Catatan Film',
              content: film.catatan.isEmpty
                  ? 'Tidak ada catatan.'
                  : film.catatan,
            ),

            const SizedBox(height: 24),

            // Tombol kamera
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Get.to(
                    () => KameraPage(filmId: film.id),
                  );
                },
                icon: const Icon(Icons.camera_alt),
                label: const Text('Ambil Foto Poster'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE88BAA),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailCard({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: const Color(0xFFE88BAA),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF754455),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // Konfirmasi sebelum menghapus film
  void _konfirmasiHapus(
    Film film,
    FilmController controller,
  ) {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFFFFF7FA),
        title: const Text('Hapus Film?'),
        content: Text(
          'Apakah kamu yakin ingin menghapus ${film.judul}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              controller.hapusFilm(film.id);

              Get.back();
              Get.back();

              Get.snackbar(
                'Berhasil',
                'Film berhasil dihapus.',
                backgroundColor: const Color(0xFFF4B6C8),
                colorText: const Color(0xFF754455),
              );
            },
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

