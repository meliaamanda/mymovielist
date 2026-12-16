import 'package:my_movie_list/models/film.dart';
import 'package:my_movie_list/utils/statistik.dart';

// Menghitung rata-rata rating seluruh film
double hitungRataRating(List<Film> daftarFilm) {
  if (daftarFilm.isEmpty) {
    return 0.0;
  }

  double total = 0;

  for (var film in daftarFilm) {
    total += film.rating;
  }

  double rataRata = total / daftarFilm.length;

  return double.parse(rataRata.toStringAsFixed(2));
}

// Mencari genre yang paling banyak muncul
String genreTerbanyak(List<Film> daftarFilm) {
  if (daftarFilm.isEmpty) {
    return "Belum ada";
  }

  Map<String, int> jumlahGenre = {};

  for (var film in daftarFilm) {
    jumlahGenre[film.genre] = (jumlahGenre[film.genre] ?? 0) + 1;
  }

  String genreTeratas = jumlahGenre.keys.first;

  for (var genre in jumlahGenre.keys) {
    if (jumlahGenre[genre]! > jumlahGenre[genreTeratas]!) {
      genreTeratas = genre;
    }
  }

  return genreTeratas;
}

// Memfilter film berdasarkan rating minimum
List<Film> filterFavorit(List<Film> daftarFilm, double minRating) {
  List<Film> hasil = daftarFilm
      .where((film) => film.rating >= minRating)
      .toList();

  hasil.sort((a, b) => b.rating.compareTo(a.rating));

  return hasil;
}
