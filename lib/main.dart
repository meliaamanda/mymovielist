import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/film_controller.dart';
import 'pages/home_page.dart';

void main() {
  // Mendaftarkan FilmController agar dapat digunakan seluruh halaman
  Get.put(FilmController());

  runApp(const MyMovieListApp());
}

class MyMovieListApp extends StatelessWidget {
  const MyMovieListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyMovieList',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE88BAA),
          primary: const Color(0xFFE88BAA),
          secondary: const Color(0xFFF4B6C8),
          surface: const Color(0xFFFFF7FA),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF7FA),
        useMaterial3: true,
      ),

      home: const HomePage(),
    );
  }
}