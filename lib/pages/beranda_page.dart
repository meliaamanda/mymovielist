import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';
import '../controllers/film_controller.dart';
import '../utils/statistik.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      body: SafeArea(
        child: Obx(() {
          // Mengambil data statistik
          final jumlahFilm = controller.daftarFilm.length;
          final rataRating =
              hitungRataRating(controller.daftarFilm.toList());
          final genreFavorit =
              genreTerbanyak(controller.daftarFilm.toList());

          // Mengurutkan film berdasarkan tanggal terbaru
          final filmTerbaru =
              controller.daftarFilm.toList()
                ..sort((a, b) =>
                    b.tglTonton.compareTo(a.tglTonton));

          final tigaFilmTerbaru = filmTerbaru.take(3).toList();

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header dengan gradient
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 230,
                      padding: const EdgeInsets.all(24),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFE88BAA),
                            Color(0xFFF4B6C8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'MY MOVIE COLLECTION',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'Halo, Movie Lovers!<3',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Simpan dan kenang film favoritmu.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              const Icon(
                                Icons.movie_creation_outlined,
                                color: Colors.white,
                                size: 25,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '$jumlahFilm film tersimpan',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Kartu statistik yang bertumpuk dengan header
                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: -75,
                      child: Card(
                        elevation: 5,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 12,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: _StatistikItem(
                                  icon: Icons.movie_outlined,
                                  label: 'Total Film',
                                  value: '$jumlahFilm',
                                  color: Color(0xFFE88BAA),
                                ),
                              ),
                              Expanded(
                                child: _StatistikItem(
                                  icon: Icons.star,
                                  label: 'Rata-rata',
                                  value: rataRating.toStringAsFixed(2),
                                  color: Colors.orange,
                                ),
                              ),
                              Expanded(
                                child: _StatistikItem(
                                  icon: Icons.category_outlined,
                                  label: 'Genre Favorit',
                                  value: genreFavorit,
                                  color:	Color(0xFFD982A3),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 105),

                // Judul bagian film terbaru
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Film Terbaru',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${tigaFilmTerbaru.length} film',
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                // Daftar tiga film terbaru secara horizontal
                if (tigaFilmTerbaru.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(30),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.movie_filter_outlined,
                            size: 55,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Belum ada film.',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'Tambahkan film pertamamu!',
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SizedBox(
                    height: 190,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      itemCount: tigaFilmTerbaru.length,
                      itemBuilder: (context, index) {
                        final film = tigaFilmTerbaru[index];

                        return Container(
                          width: 145,
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: 0.05,
                                ),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFE5ED),
                                    borderRadius:
                                        BorderRadius.circular(12),
                                  ),
                                 child: film.posterPath != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.memory(
                                    base64Decode(film.posterPath!),
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(
                                        Icons.movie,
                                        size: 45,
                                        color: Color(0xFFE88BAA),
                                      );
                                    },
                                  ),
                                )
                              : const Icon(
                                  Icons.movie,
                                  size: 45,
                                  color: Color(0xFFE88BAA),
                                ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                film.judul,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                film.genre,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.orange,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    film.rating.toStringAsFixed(1),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 25),
              ],
            ),
          );
        }),
      ),
    );
  }
}

// Widget kecil untuk menampilkan statistik
class _StatistikItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatistikItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 25),
        const SizedBox(height: 8),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
