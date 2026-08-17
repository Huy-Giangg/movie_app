import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app/features/movies/controllers/movie_controller.dart';
import 'package:movie_app/features/movies/data/model/genre_model.dart';

class GenreHorizontalList extends StatelessWidget {
  final List<GenreModel> genres;

  const GenreHorizontalList({super.key, required this.genres});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MovieController>();

    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: genres.length,
        itemBuilder: (context, index) {
          final genre = genres[index];

          return Obx(() {
            final isSelected = controller.selectedGenreId.value == genre.id;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
              child: ChoiceChip(
                label: Text(genre.name),
                backgroundColor: Colors.grey[800],
                selectedColor: Colors.blue,
                selected: isSelected,
                onSelected: (_) {
                  
                  if (isSelected) {
                    controller.resetGenreFilter();
                  } else {
                    controller.loadMoviesByGenre(genre.id);
                  }
                },
              ),
            );
          });
        },
      ),
    );
  }
}