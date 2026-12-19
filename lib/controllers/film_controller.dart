import 'package:get/get.dart';

import '../models/film.dart';

class FilmController extends GetxController {
  // Menyimpan seluruh data film secara reaktif
  final RxList<Film> daftarFilm = <Film>[].obs;

  // Menyimpan genre yang sedang dipilih
  final RxString filterGenre = ''.obs;
  final RxString kataKunci = ''.obs;
  // Menyimpan metode pengurutan film
  final RxString urutanFilm = 'Terbaru'.obs;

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

  void cariFilmDenganJudul(String keyword) {
     kataKunci.value = keyword;
  }

  // Mengambil data film berdasarkan ID
    Film? cariFilm(String id) {
      for (final film in daftarFilm) {
        if (film.id == id) {
          return film;
        }
      }

      return null;
    }

    // Mengganti metode pengurutan film
      void gantiUrutan(String urutan) {
        urutanFilm.value = urutan;
      }

      // Mengurutkan daftar film
      List<Film> get filmTerurut {
        final hasil = daftarFilm.toList();

        if (urutanFilm.value == 'Rating Tertinggi') {
          hasil.sort((a, b) => b.rating.compareTo(a.rating));
        } else {
          hasil.sort((a, b) => b.tglTonton.compareTo(a.tglTonton));
        }

        return hasil;
      }
}
