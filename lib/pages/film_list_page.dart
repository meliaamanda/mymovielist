
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/film_controller.dart';
import '../widgets/kartu_film.dart';
import '../widgets/chip_filter.dart';
import 'film_detail_page.dart';
import 'film_add_dialog.dart';
import 'film_edit_page.dart';

class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  static const List<String> daftarGenre = [
    '',
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF7FA),
        elevation: 0,
        title: const Text(
          'Koleksi Film 🎀',
          style: TextStyle(
            color: Color(0xFF754455),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Film-film yang sudah kamu tonton',
              style: TextStyle(color: Colors.grey),
            ),
          ),

          const SizedBox(height: 16),

          // Filter genre
          SizedBox(
            height: 45,
            child: Obx(() {
              final genreAktif = controller.filterGenre.value;

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: daftarGenre.length,
                itemBuilder: (context, index) {
                  final genre = daftarGenre[index];

                  return ChipFilter(
                    genre: genre,
                    selected: genreAktif == genre,
                    onSelected: () {
                      controller.gantiFilter(genre);
                    },
                  );
                },
              );
            }),
          ),

          const SizedBox(height: 10),

          // Pilihan pengurutan film
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Obx(() {
              return Row(
                children: [
                  const Icon(
                    Icons.sort,
                    color: Color(0xFF754455),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Urutkan:',
                    style: TextStyle(
                      color: Color(0xFF754455),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButton<String>(
                      value: controller.urutanFilm.value,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(
                          value: 'Terbaru',
                          child: Text('Tanggal Terbaru'),
                        ),
                        DropdownMenuItem(
                          value: 'Rating Tertinggi',
                          child: Text('Rating Tertinggi'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          controller.gantiUrutan(value);
                        }
                      },
                    ),
                  ),
                ],
              );
            }),
          ),

          const SizedBox(height: 10),

          // Daftar film
          Expanded(
            child: Obx(() {
              final genreAktif = controller.filterGenre.value;
              final semuaFilm = controller.filmTerurut;

              final daftarFilm = genreAktif.isEmpty
                  ? semuaFilm
                  : semuaFilm
                      .where((film) => film.genre == genreAktif)
                      .toList();

              if (daftarFilm.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.movie_filter_outlined,
                        size: 75,
                        color: Color(0xFFF4B6C8),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        semuaFilm.isEmpty
                            ? 'Belum ada film'
                            : 'Tidak ada film pada genre ini',
                        style: const TextStyle(
                          color: Color(0xFF754455),
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Yuk, tambahkan film favoritmu!',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 90),
                itemCount: daftarFilm.length,
                itemBuilder: (context, index) {
                  final film = daftarFilm[index];

                  return KartuFilm(
                    film: film,

                    // Klik untuk melihat detail
                    onTap: () {
                      Get.to(
                        () => FilmDetailPage(filmId: film.id),
                      );
                    },

                    // Tekan lama untuk edit
                    onLongPress: () {
                      Get.to(
                        () => FilmEditPage(filmId: film.id),
                      );
                    },

                    // Klik dua kali untuk hapus
                    onDoubleTap: () {
                      Get.dialog(
                        AlertDialog(
                          backgroundColor: Colors.white,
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

                                Get.snackbar(
                                  'Berhasil',
                                  'Film berhasil dihapus!',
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
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),

      // Tombol tambah film
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFE88BAA),
        foregroundColor: Colors.white,
        onPressed: () {
          Get.snackbar(
            'Tambah Film 🎀',
            'Mau tambah film?',
            backgroundColor: const Color(0xFFF4B6C8),
            colorText: const Color(0xFF754455),
            snackPosition: SnackPosition.BOTTOM,
            mainButton: TextButton(
              onPressed: () {
                Get.closeCurrentSnackbar();
                Get.dialog(const FilmAddDialog());
              },
              child: const Text(
                'TAMBAH',
                style: TextStyle(
                  color: Color(0xFF754455),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}