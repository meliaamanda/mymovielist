import 'package:get/get.dart';

import '../models/film.dart';

class FilmController extends GetxController {
  // Menyimpan seluruh data film secara reaktif
  final RxList<Film> daftarFilm = <Film>[].obs;

  // Menyimpan genre yang sedang dipilih
  final RxString filterGenre = ''.obs;

  // Mengambil daftar film sesuai filter genre
  List<Film> get filmTerfilter {
    if (filterGenre.value.isEmpty) {
      return daftarFilm;
    }

    return daftarFilm.where((film) => film.genre == filterGenre.value).toList();
  }

  // Menambahkan film baru
  void tambahFilm(Film film) {
    daftarFilm.add(film);
  }

  // Memperbarui data film berdasarkan ID
  void updateFilm(Film filmBaru) {
    final index = daftarFilm.indexWhere((film) => film.id == filmBaru.id);

    if (index != -1) {
      daftarFilm[index] = filmBaru;
    }
  }

  // Menghapus film berdasarkan ID
  void hapusFilm(String id) {
    daftarFilm.removeWhere((film) => film.id == id);
  }

  // Memperbarui lokasi poster film
  void setPosterPath(String id, String path) {
    final index = daftarFilm.indexWhere((film) => film.id == id);

    if (index != -1) {
      daftarFilm[index].posterPath = path;
      daftarFilm.refresh();
    }
  }

  // Mengganti filter genre
  void gantiFilter(String genre) {
    filterGenre.value = genre;
  }

  // Mengambil data film berdasarkan ID
  Film? cariFilm(String id) {
    try {
      return daftarFilm.firstWhere((film) => film.id == id);
    } catch (e) {
      return null;
    }
  }
}
