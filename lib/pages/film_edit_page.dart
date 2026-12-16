
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';

class FilmEditPage extends StatefulWidget {
  final String filmId;

  const FilmEditPage({
    super.key,
    required this.filmId,
  });

  @override
  State<FilmEditPage> createState() => _FilmEditPageState();
}

class _FilmEditPageState extends State<FilmEditPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _judulController =
      TextEditingController();

  final TextEditingController _catatanController =
      TextEditingController();

  final List<String> _daftarGenre = [
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  String _genreTerpilih = 'Action';
  double _rating = 8.0;
  DateTime _tanggalTonton = DateTime.now();

  Film? _filmAwal;

  @override
  void initState() {
    super.initState();

    final controller = Get.find<FilmController>();
    _filmAwal = controller.cariFilm(widget.filmId);

    if (_filmAwal != null) {
      _judulController.text = _filmAwal!.judul;
      _catatanController.text = _filmAwal!.catatan;
      _genreTerpilih = _filmAwal!.genre;
      _rating = _filmAwal!.rating;
      _tanggalTonton = _filmAwal!.tglTonton;
    }
  }

  @override
  void dispose() {
    _judulController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  // Memilih tanggal menonton
  Future<void> _pilihTanggal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: _tanggalTonton,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFFE88BAA),
            ),
          ),
          child: child!,
        );
      },
    );

    if (tanggal != null) {
      setState(() {
        _tanggalTonton = tanggal;
      });
    }
  }

  // Menyimpan perubahan film
  void _updateFilm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_filmAwal == null) {
      Get.snackbar(
        'Gagal',
        'Film tidak ditemukan.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    final filmBaru = Film(
      id: _filmAwal!.id,
      judul: _judulController.text.trim(),
      genre: _genreTerpilih,
      rating: _rating,
      tglTonton: _tanggalTonton,
      catatan: _catatanController.text.trim(),
      posterPath: _filmAwal!.posterPath,
    );

    final controller = Get.find<FilmController>();
    controller.updateFilm(filmBaru);

    Get.back();

    Get.snackbar(
      'Berhasil! 🎀',
      'Data film berhasil diperbarui.',
      backgroundColor: const Color(0xFFF4B6C8),
      colorText: const Color(0xFF754455),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_filmAwal == null) {
      return Scaffold(
        backgroundColor: const Color(0xFFFFF7FA),
        appBar: AppBar(title: const Text('Edit Film')),
        body: const Center(
          child: Text('Film tidak ditemukan.'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF7FA),
        title: const Text(
          'Edit Film 🎀',
          style: TextStyle(
            color: Color(0xFF754455),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF754455),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul film
              const Text(
                'Judul Film',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _judulController,
                decoration: InputDecoration(
                  hintText: 'Masukkan judul film',
                  prefixIcon: const Icon(
                    Icons.movie,
                    color: Color(0xFFE88BAA),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().length < 2) {
                    return 'Judul minimal 2 karakter';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Catatan
              const Text(
                'Catatan',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _catatanController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Tulis catatan tentang film...',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Genre
              const Text(
                'Genre',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _genreTerpilih,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: _daftarGenre.map((genre) {
                  return DropdownMenuItem(
                    value: genre,
                    child: Text(genre),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _genreTerpilih = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 18),

              // Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Rating',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    _rating.toStringAsFixed(1),
                    style: const TextStyle(
                      color: Color(0xFFE88BAA),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Slider(
                value: _rating,
                min: 0,
                max: 10,
                divisions: 20,
                activeColor: const Color(0xFFE88BAA),
                onChanged: (value) {
                  setState(() {
                    _rating = value;
                  });
                },
              ),

              const SizedBox(height: 18),

              // Tanggal menonton
              const Text(
                'Tanggal Menonton',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: _pilihTanggal,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.grey.shade400,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_month,
                        color: Color(0xFFE88BAA),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${_tanggalTonton.day}/'
                        '${_tanggalTonton.month}/'
                        '${_tanggalTonton.year}',
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Tombol simpan perubahan
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _updateFilm,
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan Perubahan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE88BAA),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Tombol batal
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFD982A3),
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                    side: const BorderSide(
                      color: Color(0xFFE88BAA),
                    ),
                  ),
                  child: const Text('Batal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

