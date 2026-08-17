import 'package:flutter/material.dart';
import 'package:movie_app/features/movies/data/model/movie_model.dart';

class MovieLandscapeCard extends StatelessWidget {
  final MovieModel movie;
  const MovieLandscapeCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36.0, vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.0)),

        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16.0),
              child: Image.network(
                'https://image.tmdb.org/t/p/w500${movie.backdropPath}',
                width: 350,
                height: 180,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              bottom: 16,
              left: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              top: 10,
              right: 16,
              child: Row(
                children: [
                  Icon(Icons.star, color: Colors.yellow[700]),
                  SizedBox(width: 4),
                  Text(
                    movie.voteAverage.toString(),
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
              ],
            ),)
          ],
        ),
      ),
    );
  }
}
