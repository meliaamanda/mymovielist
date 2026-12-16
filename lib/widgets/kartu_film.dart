import 'dart:convert';

import 'package:flutter/material.dart';

import '../models/film.dart';

class KartuFilm extends StatelessWidget {
  final Film film;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onDoubleTap;

  const KartuFilm({
    super.key,
    required this.film,
    required this.onTap,
    required this.onLongPress,
    required this.onDoubleTap,
  });

  // Menampilkan poster film
  Widget _tampilkanPoster() {
    if (film.posterPath == null || film.posterPath!.isEmpty) {
      return const Icon(Icons.movie, color: Color(0xFFE88BAA), size: 35);
    }

    // Jika poster berasal dari kamera (Base64)
    if (film.posterPath!.startsWith('data:image')) {
      try {
        final bytes = base64Decode(film.posterPath!.split(',').last);

        return Image.memory(
          bytes,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.movie, color: Color(0xFFE88BAA), size: 35);
          },
        );
      } catch (e) {
        return const Icon(Icons.movie, color: Color(0xFFE88BAA), size: 35);
      }
    }

    // Jika poster berasal dari URL biasa
    return Image.network(
      film.posterPath!,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.movie, color: Color(0xFFE88BAA), size: 35);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      onDoubleTap: onDoubleTap,
      child: Card(
        color: Colors.white,
        elevation: 2,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 75,
                height: 95,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE5ED),
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                child: _tampilkanPoster(),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      film.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF754455),
                      ),
                    ),

                    const SizedBox(height: 7),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE5ED),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        film.genre,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFFD982A3),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          film.rating.toStringAsFixed(1),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Ditonton: ${film.tglTonton.day}/${film.tglTonton.month}/${film.tglTonton.year}',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const Icon(Icons.chevron_right, color: Color(0xFFE88BAA)),
            ],
          ),
        ),
      ),
    );
  }
}
