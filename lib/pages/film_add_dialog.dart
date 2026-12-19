
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';

class FilmAddDialog extends StatefulWidget {
  const FilmAddDialog({super.key});

  @override
  State<FilmAddDialog> createState() => _FilmAddDialogState();
}

class _FilmAddDialogState extends State<FilmAddDialog> {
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
              surface: Colors.white,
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

  // Menyimpan film baru
  void _simpanFilm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final film = Film(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      judul: _judulController.text.trim(),
      genre: _genreTerpilih,
      rating: _rating,
      tglTonton: _tanggalTonton,
      catatan: _catatanController.text.trim(),
    );

    final controller = Get.find<FilmController>();
    controller.tambahFilm(film);

    Get.back();

    Get.snackbar(
      'Berhasil! 🎀',
      'Film berhasil ditambahkan ke koleksi.',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFFFF7FA),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      title: const Text(
        'Tambah Film 🎬',
        style: TextStyle(
          color: Color(0xFF754455),
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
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

                const SizedBox(height: 16),

                // Catatan film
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

                const SizedBox(height: 16),

                // Dropdown genre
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

                const SizedBox(height: 16),

                // Slider rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Rating',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      _rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Color(0xFFE88BAA),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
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

                const SizedBox(height: 8),

                // DatePicker
                const Text(
                  'Tanggal Menonton',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: _pilihTanggal,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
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
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text(
            'Batal',
            style: TextStyle(color: Colors.grey),
          ),
        ),
        ElevatedButton(
          onPressed: _simpanFilm,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE88BAA),
            foregroundColor: Colors.white,
          ),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
