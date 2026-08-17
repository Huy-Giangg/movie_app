import 'package:flutter/material.dart';
import 'package:movie_app/features/movies/data/model/movie_model.dart';
import 'package:movie_app/features/movies/presentation/widgets/movie_landscape_card.dart';

class MovieHorizontalList extends StatelessWidget {
  final List<MovieModel> movies;

  const MovieHorizontalList({super.key, required this.movies});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return MovieLandscapeCard(movie: movies[index]);
        },
      ),
    );
  }
}
