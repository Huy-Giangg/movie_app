import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app/core/constants/app_colors.dart';
import 'package:movie_app/features/movies/controllers/movie_controller.dart';
import 'package:movie_app/features/movies/data/services/movie_service.dart';
import 'package:movie_app/features/movies/presentation/widgets/genre_horizontal_list.dart';
import 'package:movie_app/features/movies/presentation/widgets/movie_horizontal_list.dart';
import 'package:movie_app/features/movies/presentation/widgets/movie_list.dart';
import 'package:movie_app/features/movies/presentation/widgets/search_bar.dart';

class HomePage extends StatelessWidget {
  final MovieService movieService;

  const HomePage({super.key, required this.movieService});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MovieController(movieService: movieService));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage('assets/images/avt.jpg'),
          ),
          title: Text(
            'Welcome back',
            style: TextStyle(fontSize: 13, color: Colors.grey[400]),
          ),
          subtitle: Text(
            "Nguyễn Huy Giang",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          trailing: const Icon(Icons.notifications, color: Colors.white),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BuildSearchBar(),

          Obx(() {
            if (controller.isLoading.value && controller.moviestrailer.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            return MovieHorizontalList(movies: controller.moviestrailer);
          }),

          Obx(() {
            if (controller.genres.isEmpty) {
              return const SizedBox();
            }
            return GenreHorizontalList(genres: controller.genres);
          }),

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value && controller.movies.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              return MovieList(movies: controller.movies);
            }),
          ),
        ],
      ),
    );
  }
}
