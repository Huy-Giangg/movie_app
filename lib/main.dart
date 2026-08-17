import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app/core/network/dio_client.dart';
import 'package:movie_app/core/theme/app_theme.dart';
import 'package:movie_app/features/movies/data/services/movie_service.dart';
import 'package:movie_app/features/movies/presentation/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: HomePage(
        movieService: MovieService(dio: DioClient.dio),
      ),
    );
  }
}

