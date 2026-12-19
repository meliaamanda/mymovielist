
import 'package:flutter_test/flutter_test.dart';
import 'package:my_movie_list/models/film.dart';
import 'package:my_movie_list/utils/statistik.dart';

// Membuat data film untuk kebutuhan pengujian
Film buatFilm({
  required String id,
  required String judul,
  required String genre,
  required double rating,
}) {
  return Film(
    id: id,
    judul: judul,
    genre: genre,
    rating: rating,
    tglTonton: DateTime(2026, 12, 16),
    catatan: 'Film bagus',
  );
}

void main() {
  // Pengujian fungsi hitungRataRating
  group('Testing hitungRataRating', () {
    test('Mengembalikan 0.0 jika daftar film kosong', () {
      expect(hitungRataRating([]), 0.0);
    });

    test('Menghitung rata-rata rating dengan benar', () {
      final daftarFilm = [
        buatFilm(
          id: '1',
          judul: 'Avengers',
          genre: 'Action',
          rating: 8.0,
        ),
        buatFilm(
          id: '2',
          judul: 'Frozen',
          genre: 'Comedy',
          rating: 9.0,
        ),
        buatFilm(
          id: '3',
          judul: 'Titanic',
          genre: 'Drama',
          rating: 7.5,
        ),
      ];

      expect(hitungRataRating(daftarFilm), 8.17);
    });

    test('Membulatkan rata-rata rating menjadi dua angka desimal', () {
      final daftarFilm = [
        buatFilm(
          id: '1',
          judul: 'Film A',
          genre: 'Drama',
          rating: 8.0,
        ),
        buatFilm(
          id: '2',
          judul: 'Film B',
          genre: 'Comedy',
          rating: 8.016,
        ),
      ];

      expect(hitungRataRating(daftarFilm), 8.01);
    });
  });

  // Pengujian fungsi genreTerbanyak
  group('Testing genreTerbanyak', () {
    test('Mengembalikan Belum ada jika daftar kosong', () {
      expect(genreTerbanyak([]), 'Belum ada');
    });

    test('Menampilkan genre yang paling banyak muncul', () {
      final daftarFilm = [
        buatFilm(
          id: '1',
          judul: 'Avengers',
          genre: 'Action',
          rating: 8.0,
        ),
        buatFilm(
          id: '2',
          judul: 'Spiderman',
          genre: 'Action',
          rating: 9.0,
        ),
        buatFilm(
          id: '3',
          judul: 'Frozen',
          genre: 'Comedy',
          rating: 8.5,
        ),
      ];

      expect(genreTerbanyak(daftarFilm), 'Action');
    });

    test('Mengembalikan genre pertama jika jumlahnya sama', () {
      final daftarFilm = [
        buatFilm(
          id: '1',
          judul: 'Film A',
          genre: 'Action',
          rating: 8.0,
        ),
        buatFilm(
          id: '2',
          judul: 'Film B',
          genre: 'Drama',
          rating: 9.0,
        ),
      ];

      expect(genreTerbanyak(daftarFilm), 'Action');
    });
  });

  // Pengujian fungsi filterFavorit
  group('Testing filterFavorit', () {
    test('Memfilter film berdasarkan rating minimum', () {
      final daftarFilm = [
        buatFilm(
          id: '1',
          judul: 'Avengers',
          genre: 'Action',
          rating: 8.0,
        ),
        buatFilm(
          id: '2',
          judul: 'Frozen',
          genre: 'Comedy',
          rating: 7.0,
        ),
        buatFilm(
          id: '3',
          judul: 'Titanic',
          genre: 'Drama',
          rating: 9.5,
        ),
      ];

      final hasil = filterFavorit(daftarFilm, 8.0);

      expect(hasil.length, 2);
      expect(hasil.map((film) => film.judul).toList(), [
        'Titanic',
        'Avengers',
      ]);
    });

    test('Mengembalikan daftar kosong jika tidak ada film favorit', () {
      final daftarFilm = [
        buatFilm(
          id: '1',
          judul: 'Frozen',
          genre: 'Comedy',
          rating: 6.0,
        ),
      ];

      expect(filterFavorit(daftarFilm, 8.0), isEmpty);
    });

    test('Tetap memasukkan film dengan rating tepat pada batas minimum', () {
      final daftarFilm = [
        buatFilm(
          id: '1',
          judul: 'Film A',
          genre: 'Action',
          rating: 8.0,
        ),
        buatFilm(
          id: '2',
          judul: 'Film B',
          genre: 'Drama',
          rating: 7.9,
        ),
      ];

      final hasil = filterFavorit(daftarFilm, 8.0);

      expect(hasil.length, 1);
      expect(hasil.first.judul, 'Film A');
    });
  });
}
