class Film {
  // Atribut untuk menyimpan informasi film
  String id;
  String judul;
  String genre;
  double rating;
  DateTime tglTonton;
  String catatan;
  String? posterPath;

  // Constructor untuk membuat objek Film
  Film({
    required this.id,
    required this.judul,
    required this.genre,
    required this.rating,
    required this.tglTonton,
    required this.catatan,
    this.posterPath,
  });
}
